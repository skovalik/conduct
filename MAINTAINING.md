<!-- conduct, authored by Stefan Kovalik <stefan@aurochs.agency>. MIT License (see LICENSE). -->

# Maintaining conduct

This file is for the maintainer. Users install the plugin and run `/conduct`; the maintainer edits the rules here and ships releases.

## The model

- `templates/` is the canonical source of the universal rules. Edit rules HERE, not in an installed copy. (An installed-copy edit survives `update` via the merge, but it does not flow back; see `templates/PROMOTE-TODO.md`.)
- The installed PLUGIN under `~/.claude/plugins/cache/` is a versioned snapshot of this repo. Refreshing it requires a version bump: `claude plugin update` is version-gated and will not re-copy the same version (a same-version refresh needs uninstall + install).
- An installed PROJECT (a `CLAUDE.md` + `memory/` that `/conduct install` wrote somewhere) consumes releases via `/conduct update`, a three-way merge against the install lockfile that preserves personalization.

So a change flows: `templates/` edit -> release (bump + tag + cache refresh) -> restart Claude -> `/conduct update` in each installed scope.

## Shipping a change

1. Edit `templates/` (or `docs/`, `hooks/`, `commands/`). House style: no em-dashes, no en-dashes anywhere in the repo.
2. Add a `## <next version>` section to `CHANGELOG.md` describing the change. The release script refuses to ship a version with no changelog section.
3. Commit your edits (single-author, no AI co-author trailer).
4. Run the release helper from the repo root:

   ```
   powershell -File scripts\release.ps1
   ```

   `-Bump minor` or `-Bump major` for bigger releases; `-DryRun` to preview; `-NoRefresh` to skip touching the local install. It bumps both manifests, runs `claude plugin validate`, commits `Release vX.Y.Z`, tags `conduct--vX.Y.Z`, and refreshes the local install (update, falling back to reinstall), verifying the cache landed at the new version.

5. Restart Claude so the refreshed command and hook load.
6. In each project where the rules are installed, run `/conduct update`.

## Manual equivalent (any platform)

```
# edit the version field in .claude-plugin/plugin.json AND .claude-plugin/marketplace.json (they must agree)
claude plugin validate .
git add .claude-plugin/plugin.json .claude-plugin/marketplace.json
git commit -m "Release vX.Y.Z"
claude plugin tag .
claude plugin marketplace update conduct
claude plugin update conduct@conduct
# if the cache did not refresh (same-version edge): claude plugin uninstall conduct@conduct && claude plugin install conduct@conduct
```

## Gotchas

- **`claude plugin update` is version-gated.** Editing files without bumping the version leaves the installed cache stale; the release script exists so this cannot happen silently.
- **Block ids cannot be verified from session context.** The Claude Code harness strips HTML comments when it injects a CLAUDE.md, so the `conduct:block` fence and its id never reach the model's loaded context (observed live 2026-06-10). Verify an install by comparing the live file's block against the lockfile ON DISK; for in-context freshness checks, elicit distinctive prose from the rules instead of the fence line.
- **Hook scripts must stay LF.** `hooks/run-hook.cmd` and `hooks/session-start` are executed by bash, which breaks on CRLF; `.gitattributes` enforces LF for the whole repo.
- **Keep the dash scrub.** The templates ship free of em/en-dashes by design, and the installed `house-copy-style` rule plus the Phase-5 gate assume that baseline. Run any new prose through the same standard before committing.
- **`/plugin` is not available in the Claude Desktop Code tab.** Use the `claude plugin ...` CLI; the install state is shared through `~/.claude/`.
- **No git remote (yet).** This repo is local-only; the intended public home is `github.com/skovalik/conduct`. If a remote is added later, push commits and tags after a release (`git push --follow-tags`).
