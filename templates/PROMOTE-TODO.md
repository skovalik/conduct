<!-- conduct, authored by Stefan Kovalik <stefan@aurochs.agency>. MIT License (see LICENSE). -->

# PROMOTE-TODO (future release, NOT yet implemented)

`/conduct promote` would be the reverse of `update`: it carries improvements you made in an INSTALLED `CLAUDE.md` or memory file back into this `templates/` source, so a local refinement becomes part of the canonical rules.

**Status: NOT IMPLEMENTED in the current release.** Do not claim conduct can promote. If you want a local edit to survive the next `update`, make it in `templates/` directly (the canonical source), not only in the installed copy. An installed-only edit whose value diverges from the lockfile `token_map` is surfaced by `update` for confirmation and is never silently overwritten, but it is not auto-promoted back to `templates/`.

When a future release implements `promote`, it must:
- diff the installed file against `base_template_form` re-substituted with `token_map` (the install baseline)
- abstract the user's concrete values back to `{{token}}` form using `token_map`
- present the result as a reviewable change to `templates/`, never an automatic write
- refuse to promote any secret-shaped value or unconfirmed proper noun (the same gates as install Phase 5)
