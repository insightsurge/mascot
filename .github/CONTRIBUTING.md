# Contributing to mascot

Thank you for helping with mascot. It is an R package for live, mood-driven mascots in Shiny apps and Quarto sites:
a character drawn in code shows a mood and animates when the mood changes. What is in scope, and what is not, is in
[`docs/scope.md`](https://github.com/insightsurge/mascot/blob/main/docs/scope.md). To report a bug or suggest an idea, open an issue with one of the issue forms.

## Setup

- **R**: the current release is recommended. The package needs R 4.1 or later.
- **Dev packages**: from the package root, run `pak::local_install_dev_deps()` (or `devtools::install_dev_deps()`).
- **Air**, the formatter for R code: <https://posit-dev.github.io/air/>. Use version 0.11.0, the one CI uses.
- **Biome**, the formatter and linter for JavaScript and CSS in `inst/`: <https://biomejs.dev>. Use version 2.5.14.
- **The gate's packages**: checkmate, cli, devtools, roxygen2, lintr, spelling and jsonlite; also covr, callr, withr
  and testthat for the `tests` mode, and rcmdcheck, pkgbuild, processx and pkgdown for `full`. If one is missing, the
  gate stops and names it.
- **Google Chrome or Chromium**, for the shinytest2 tests.

## Workflow

1. **Start with an issue.** State the goal and a "done when" checklist. Ask first if the change is large.
2. **Make a branch** from `main` for that issue.
3. **Commit with Conventional Commits**, short: `feat:`, `fix:`, `docs:`, `chore:`, `test:`, `ci:`, `refactor:`.
   Commits carry your own name and email; no AI attribution in commits, PR descriptions or comments (no
   `Co-authored-by` line naming an AI tool, no "Generated with" lines). The full rules for people and coding
   assistants are in [`AGENTS.md`](https://github.com/insightsurge/mascot/blob/main/AGENTS.md).
4. **Open a pull request** that starts with an "In brief" section (one plain sentence and a few bullets, for a reader
   with no context), says `Closes #n` (`n` is the issue number), and fills in the template: what is new and what is
   fixed (plain words first, then function and file names), before and after, scenarios to try, and the checklist.
   Delete the sections that do not apply.
5. **Suggest labels** in the pull request: one type (`enhancement`, `bug`, `documentation`, `chore`) and one or more
   `area: *`. The package creator applies them; the release notes are built from them.
6. **The package creator merges** once CI is green. Pull requests are squash-merged, so the pull request title
   becomes the commit message on `main`: keep it a Conventional Commit.

Changes reach `main` through pull requests, and a ruleset stops anyone from force-pushing to `main` or deleting it.
CI on a pull request from a fork waits for a maintainer to approve the run; this is expected, so there is no need to
ask. Please leave "Allow edits by maintainers" on, so a maintainer can fix a small thing
(a typo, a failing format check) on your branch instead of asking you to.

Stacked pull requests are fine. Base the second one on the branch below it, and say so in its description.

## Before you open a pull request

Update every text that describes what you changed, in the same pull request. That means:

- help pages (written as roxygen2 comments in the R code), articles and vignettes, the README, `NEWS.md` and
  `docs/development-history.md`;
- the apps, themes and examples users reach through exported functions: the studio (`mascot_studio()`), the example
  apps (`mascot_examples()`, `mascot_example()`), themes and palettes (`mascot_theme()`, `mascot_palettes()`);
- `docs/consumers.md`, comments in the workflow files, `tools/README.md`, `.github/workflows/README.md`,
  `tests/README.md` and the contributor rules (`AGENTS.md` and the files in `.claude/rules/` it points to);
- any other page, app, function or file that describes the behaviour, including ones added later.

It works both ways: if you edit an article, guide or example, check that the help page still agrees. Search the
repository for the old wording and list the search terms in the pull request.

Run the gate from the package root. The gate is [launchR](https://github.com/insightsurge/launchR)'s quality gate,
the same one CI runs; [`tools/README.md`](https://github.com/insightsurge/mascot/blob/main/tools/README.md) says how to
start it (written `<gate>` below), which mode to run when, every option and the exit codes. It needs the packages
listed under Setup.

```sh
<gate> fast     # before every commit
<gate> tests    # tests and coverage: before a pull request that touches R/ or tests/
<gate> full     # everything, including the built tarball: before a release
```

- `fast` checks formatting (Air and Biome), that `man/` and `NAMESPACE` match the roxygen2 comments, lint, that every
  export has `@returns`, spelling, and `R CMD check --as-cran` without the tests.
- `tests` runs the tests with `NOT_CRAN=true`, so the Chrome tests run, and then measures coverage. Coverage must be
  at least 70%. CI's coverage job runs without Chrome, so its figure is a little lower than the local one.
- The gate prints one `PASS`, `FAIL` or `SKIP` line for each step, then a summary, and keeps a run folder with one
  log per step (its path is printed). Open a log only for a failing step.
- **Spelling**: unknown words fail the gate. If a word is correct (a name or a technical term), list it in your pull
  request; it goes into `inst/WORDLIST` (the gate's `--update-wordlist`) once the package creator agrees. Do not add a
  misspelling.
- The docs step runs `devtools::document()`, so it may rewrite `man/`, `NAMESPACE` or `DESCRIPTION`. If it fails,
  review the regenerated files and commit them; the next run passes.
- If you edit a built-in character (a file in `inst/format/characters/`) or the character checker, run
  `Rscript tools/build-sysdata.R` and commit the new `R/sysdata.rda` with your change: the package ships the
  built-in characters already checked, and `test-character-catalogue-extended.R` fails until the file matches.
- The gate and the CI checks live in launchR, not here: to change a check, open an issue in launchR. mascot's own
  settings for them are `Config/quality-gate/*` in `DESCRIPTION`, `.lintr`, `air.toml` and `biome.json`.

CI must be green on every pull request, and `R CMD check` must give 0 errors, 0 warnings and 0 notes. The workflows,
and the gate mode that reproduces each one locally, are listed in
[`.github/workflows/README.md`](https://github.com/insightsurge/mascot/blob/main/.github/workflows/README.md). Passing the gate locally does
not replace CI.

## Code in short

The full list, with reasons, is in [`docs/standards.md`](https://github.com/insightsurge/mascot/blob/main/docs/standards.md).

- Every function starts by checking its arguments with checkmate, one check per argument.
- Messages, warnings and errors use cli.
- Call functions as `pkg::fn()`. Do not use `library()`, `print()` or `cat()` in package code.
- Document with roxygen2 (markdown). Every export has `@returns` and `@examples` that run offline.
- Never edit `man/` or `NAMESPACE` by hand. Change the roxygen2 comments and run `devtools::document()`.
- Keep JavaScript and CSS in `inst/` plain and readable. Bundle what the package needs; do not load anything from a
  CDN.
- Accessibility: a mood never carries meaning alone, so status text sits beside the mascot. Honour
  `prefers-reduced-motion`.

## Tests

- Use testthat 3rd edition in BDD style: `describe()` names the function or behaviour, and `it()` states the expected
  behaviour in plain words.
- One test file per R file: `R/moods.R` is tested in `tests/testthat/test-moods.R`. Its browser tests go in
  `test-moods-browser.R`, which CRAN skips whole, and its snapshot tests in `test-moods-snap.R`, whose
  `expect_snapshot()` calls skip on CRAN; a test fails when one is in the wrong file. The detailed tests of an example app (the studio and its views) go in a
  `-extended.R` file, which CRAN skips too; the app's plain file keeps a short smoke test (for the studio's main
  view, only its argument checks: its page takes seconds to draw). Checks too slow for CRAN go in an `-extended.R` file
  as well.
- Cover the happy path, every argument check, edge cases and every bug fix.
- Use shinytest2 for anything a user can see in a Shiny app. These tests need Chrome and are skipped on CRAN, so they
  go in the `-browser.R` file. Each action in an example app (Copy, Download, Build, Check) also gets a test that
  makes a change and fires the action at once, without waiting for the server in between (`tests/README.md`).
- Use `shiny::testServer()` for server logic.
- Coverage must be at least 70%, and a pull request must not lower it.

## NEWS.md and docs/development-history.md

Every pull request records its change in the same pull request, in one or both files:

- **`NEWS.md` (user-facing changes only).** Add one bullet for each change users notice. Write it for users, in the
  present tense, start with the function or feature, and end with the issue or pull request number:

  ```md
  * `update_mascot()` gains a `message` argument for a speech bubble (#30).
  ```

  Bullets go under `# mascot (development version)` at the top of `NEWS.md`; the release PR renames that heading to the
  release's version and never edits a released section. Leave out internal changes such as internals, CI, refactors,
  tests and tooling unless users notice them.
- **`docs/development-history.md` (every merged change).** Add one bullet under `## mascot (development version)` at
  the top for every merged change, internal ones included (internals, tests, CI, tooling, refactors and documentation),
  ending with the issue or pull request number. On release, the release PR renames `## mascot (development version)` to
  `## mascot X.Y.Z` (as `NEWS.md` does), leaving closed sections and the 0.1.0 archive below unchanged.
- **No user-facing change.** A pull request with no user-facing change gets no `NEWS.md` bullet and keeps the
  `skip-release-notes` label, and still adds its bullet to `docs/development-history.md`.

## Known users

Known users of mascot, current and planned, are listed in [`docs/consumers.md`](https://github.com/insightsurge/mascot/blob/main/docs/consumers.md), with a way to
check that each still works. Read it before you change anything that is exported or that a user can see: moods,
arguments, defaults, colours, sizes. If a change may affect a known user, add the `consumer-impact` label and say in
the pull request how you checked.

## Licence of contributions

Contributions are made under the package's MIT licence. Do not add third-party code, fonts or images without recording
their licence. See the section on bundled files in [`docs/standards.md`](https://github.com/insightsurge/mascot/blob/main/docs/standards.md).

## Conduct and data

Everyone taking part follows the [code of conduct](CODE_OF_CONDUCT.md). Be kind and patient, and give feedback on
the work, not the person. To report a security problem, do not open an issue: follow the
[security policy](SECURITY.md). For questions, use [Discussions](https://github.com/insightsurge/mascot/discussions)
rather than an issue.

Never put real personal, patient or client data in code, tests, issues, examples or screenshots. Use synthetic data.
