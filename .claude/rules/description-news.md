---
paths:
  - "DESCRIPTION"
  - "NEWS.md"
  - "docs/development-history.md"
  - "cran-comments.md"
---

# DESCRIPTION, NEWS.md, development-history.md and cran-comments.md

Labels as in `r-code.md` (CRAN / house). Reasons and sources: `docs/standards.md`.

## DESCRIPTION
- **CRAN:** Title in Title Case, no final full stop, not "A package for" or "in R"; Description of two or more
  sentences that doesn't start with the package name or "This package"; package, software and API names in single
  quotes, written exactly as the package is named ('shiny', 'Quarto', 'JavaScript'; package names are case-sensitive),
  and file formats such as JSON not quoted; functions as `fn()`; URLs in `<...>`.
- **CRAN:** `Authors@R` names every copyright holder: Harsh Verma (`aut`, `cre`, `cph`), and one `cph` entry with a
  `comment` for each third party whose files ship (for example the font projects), plus `ctb` for contributors.
- **house:** `Language: en-GB` (British spelling in the docs); `License: MIT + file LICENSE` (the CRAN stub, never
  edited by hand); `Imports` minimal; the version is the package creator's to change.

## NEWS.md (tidyverse style; the source of each GitHub release)
- **house:** every user-facing change adds its bullet in the same PR; internal changes (internals, tests, CI, tooling,
  refactors and contributor documentation) are left out of `NEWS.md` unless users notice them, and go in
  `docs/development-history.md` instead.
- **house:** a PR with no user-facing change gets no `NEWS.md` bullet and keeps the `skip-release-notes` label
  (`.github/release.yml`), while still adding its bullet to `docs/development-history.md`.
- **house:** new bullets go under `# mascot (development version)` at the top. Version numbers, release headings and
  which change ships in which release are the package creator's: never change them in a feature PR. Never edit a
  released section.
- **house:** one change per bullet, written for users, present tense, starting with the function or feature,
  ending with the issue or PR number: `` `update_mascot()` gains a `message` argument for a speech bubble (#30).``
  Where one function has several changes, one bullet per function with indented sub-bullets for its arguments and
  details is allowed; mark experimental items with *Experimental*.
  Credit outside contributors (`(@user, #123)`). With more than a handful of bullets, group under
  `## Breaking changes` (first, saying what to change), `## New features`, `## Minor improvements and fixes`,
  alphabetical by function within a group.

## docs/development-history.md (build-ignored)
- **house:** every merged PR adds one bullet under `## mascot (development version)` at the top of
  `docs/development-history.md`, including internal changes (internals, tests, CI, tooling, refactors and
  documentation), ending with the issue or PR number.
- **house:** a PR with no user-facing change still adds its bullet here, gets no `NEWS.md` bullet and keeps the
  `skip-release-notes` label.
- **house:** version headings and releases are the package creator's: never change them in a feature PR, and never edit
  a closed version section or the 0.1.0 archive below. On release, the release PR renames
  `## mascot (development version)` to `## mascot X.Y.Z` (as `NEWS.md` does), leaving closed sections unchanged.

## cran-comments.md (build-ignored)
- **CRAN:** test environments, "0 errors | 0 warnings | 1 note" (the "New submission" note, explained), any
  acronym (GxP) explained, reverse dependencies (none for a first release).
