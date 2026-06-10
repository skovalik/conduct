# conduct release helper.
# Bumps the version in both manifests, validates, commits, tags, and refreshes
# the locally installed copy so the next Claude session runs the new release.
#
# Usage (from anywhere):  powershell -File scripts\release.ps1 [-Bump patch|minor|major] [-NoRefresh] [-DryRun]
# Prereqs: working tree clean (commit your rule edits first) and CHANGELOG.md
# already has a "## <new version>" section describing this release.
param(
    [ValidateSet("patch", "minor", "major")]
    [string]$Bump = "patch",
    [switch]$NoRefresh,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

function Invoke-Checked {
    param([string]$Description, [scriptblock]$Command)
    Write-Host "==> $Description"
    & $Command
    if ($LASTEXITCODE -ne 0) { throw "FAILED (exit $LASTEXITCODE): $Description" }
}

$repo = Split-Path -Parent $PSScriptRoot
$pluginJson = Join-Path $repo ".claude-plugin\plugin.json"
$marketJson = Join-Path $repo ".claude-plugin\marketplace.json"
$changelog  = Join-Path $repo "CHANGELOG.md"
if (-not (Test-Path $pluginJson)) { throw "Not a plugin repo (missing $pluginJson)" }

# 1. Preflight: the release commit must contain only the version bump.
$dirty = git -C $repo status --porcelain
if ($LASTEXITCODE -ne 0) { throw "git status failed" }
if ($dirty) {
    $dirtyText = ($dirty | Out-String).TrimEnd()
    throw "Working tree is dirty. Commit your rule edits first; release.ps1 makes its own version-bump commit.`n$dirtyText"
}

# 2. Compute the new version.
$current = (Get-Content $pluginJson -Raw | ConvertFrom-Json).version
if ($current -notmatch '^(\d+)\.(\d+)\.(\d+)$') { throw "Unparseable version in plugin.json: $current" }
$maj = [int]$Matches[1]; $min = [int]$Matches[2]; $pat = [int]$Matches[3]
switch ($Bump) {
    "major" { $maj++; $min = 0; $pat = 0 }
    "minor" { $min++; $pat = 0 }
    "patch" { $pat++ }
}
$new = "$maj.$min.$pat"
Write-Host "Version: $current -> $new"

# 3. CHANGELOG gate: refuse to ship a release nobody described.
if (-not (Select-String -Path $changelog -Pattern ("^## " + [regex]::Escape($new) + "\b") -Quiet)) {
    throw "CHANGELOG.md has no '## $new' section. Add one describing this release, commit it, then re-run."
}

if ($DryRun) {
    Write-Host "Dry run: would bump $current -> $new in both manifests, validate, commit 'Release v$new', tag, and refresh the install. Stopping."
    exit 0
}

# 4. Bump the version in both manifests (each must contain exactly one version field).
foreach ($file in @($pluginJson, $marketJson)) {
    $text = [System.IO.File]::ReadAllText($file)
    $pattern = '("version":\s*")' + [regex]::Escape($current) + '(")'
    $hits = [regex]::Matches($text, $pattern).Count
    if ($hits -ne 1) { throw "$file : expected exactly 1 version field matching $current, found $hits" }
    [System.IO.File]::WriteAllText($file, [regex]::Replace($text, $pattern, ('${1}' + $new + '${2}')))
}

# 5. Validate the manifests as Claude Code sees them.
Invoke-Checked "claude plugin validate" { claude plugin validate $repo }

# 6. Commit the bump (single-author; no AI co-author trailer).
Invoke-Checked "git add manifests" { git -C $repo add ".claude-plugin/plugin.json" ".claude-plugin/marketplace.json" }
Invoke-Checked "git commit Release v$new" { git -C $repo commit -m "Release v$new" }

# 7. Tag (claude plugin tag validates that plugin.json and the marketplace entry agree).
Invoke-Checked "claude plugin tag conduct--v$new" { claude plugin tag $repo }

if ($NoRefresh) {
    Write-Host "Released v$new (install refresh skipped via -NoRefresh)."
    exit 0
}

# 8. Refresh the local install. `claude plugin update` is version-gated, which the
# bump satisfies; if the cache still is not at the new version, fall back to a
# clean reinstall (the marketplace registration survives an uninstall).
Invoke-Checked "claude plugin marketplace update conduct" { claude plugin marketplace update conduct }
Write-Host "==> claude plugin update conduct@conduct"
claude plugin update conduct@conduct

$cacheManifest = Join-Path $env:USERPROFILE ".claude\plugins\cache\conduct\conduct\$new\.claude-plugin\plugin.json"
function Test-CacheAtVersion {
    if (-not (Test-Path $cacheManifest)) { return $false }
    return ((Get-Content $cacheManifest -Raw | ConvertFrom-Json).version -eq $new)
}
if (-not (Test-CacheAtVersion)) {
    Write-Host "update did not refresh the cache; falling back to uninstall + install"
    Invoke-Checked "claude plugin uninstall conduct@conduct" { claude plugin uninstall conduct@conduct }
    Invoke-Checked "claude plugin install conduct@conduct" { claude plugin install conduct@conduct }
}
if (-not (Test-CacheAtVersion)) { throw "Install cache is still not at $new. Inspect ~\.claude\plugins\cache\conduct." }

Write-Host ""
Write-Host "Released v$new and refreshed the local install (cache verified at $new)."
Write-Host "Next: restart Claude so the command and hook reload, then run '/conduct update' in any project where the rules are installed."
