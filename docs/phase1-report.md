# Phase 1 report: blood-id

Date: 2026-12-24.
Pin: Blood `v0.0.21`, commit `37743b769c9addf5c6ed0357caede6d6e8979992`.

## 1. Files changed or created

- `.gitignore`
- `.github/dependabot.yml` (copied from `nimony-id`; required by the contract check)
- `.github/workflows/ci.yml`
- `CONTRIBUTING.md`
- `DESIGN.md`
- `LICENSE` (copied from `nimony-id`)
- `LICENSE-CODE` (copied from `nimony-id`)
- `OUTLINE.md`
- `README.md`
- `SECURITY.md`
- `VERSION`
- `_quarto.yml`
- `chapters/.gitkeep`
- `chapters/01-what-blood-is/en.md`
- `chapters/01-what-blood-is/id.md`
- `chapters/02-pinned-toolchain/en.md`
- `chapters/02-pinned-toolchain/id.md`
- `docs/phase1-report.md`
- `docs/toolchain-notes.md`
- `index.en.qmd`
- `index.id.qmd`
- `ops/scripts/contract-check.sh` (copied from `nimony-id`, not edited)
- `samples/.gitkeep`
- `samples/02-pinned-toolchain/hello.blood`
- `task`
- `task.d/gate.sh` (copied from `nimony-id`, not edited)
- `tools/build-site.sh`
- `tools/verify-samples.sh`

The executor created no commit. `git init` created the local repository. The owner approved one local commit afterwards (see `git log`).

## 2. Command outputs and exit codes

### T-001

```text
$ curl -fsSL -o /tmp/blood-install.sh https://raw.githubusercontent.com/anomalyco/blood/37743b769c9addf5c6ed0357caede6d6e8979992/tools/install/install.sh
exit 0
```

Installer inspection before run: it downloads from `github.com` only, does not edit a shell
profile, does not use `sudo`, and installs under `~/.blood`. The installer output below
abbreviates the home path to `~`.

```text
$ sh /tmp/blood-install.sh --version 0.0.21
Downloading blood 0.0.21 (macos-arm64) from anomalyco/blood...
Installed blood 0.0.21 to ~/.blood/toolchains/v0.0.21
Set default toolchain to 0.0.21 (~/.blood/bin/blood)

Add Blood to your PATH:
  export PATH="~/.blood/bin:$PATH"
exit 0

$ ~/.blood/bin/blood --version
blood 0.0.21 (#6a1e4800, store vintage #84dcf744)
exit 0
```

### T-002

`git status` lists the new files as untracked. `git log` reports no commits:

```text
$ git log --oneline
fatal: your current branch 'main' does not have any commits yet
exit 128
```

The first grep for the home-directory prefix found matches in `AGENTS.md`, `docs/tasks/T-002.md`,
and `docs/tasks/T-003.md`. Those three files were planning files, written before the run, and they
were corrected after it. They now use relative paths and `$HOME`. The same grep now returns nothing:

```text
$ grep -RIl "$HOME" --exclude-dir=.git --exclude-dir=.build --exclude-dir=public .
exit 1
```

### T-003

```text
$ ./task gate
```

The last line of `/tmp/blood-gate-2.txt` is:

```text
   gate ok
```

Exit code: 0.

### T-004

```text
$ ~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood
hello from Blood 0.0.21
exit 0

$ ./task verify
PASS samples/02-pinned-toolchain/hello.blood exit=0
SUMMARY 1/1 passed, 0 failed
exit 0
```

### T-005

```text
$ ./task build
[1/3] index.qmd
[2/3] chapters/01-what-blood-is/en.md
[3/3] chapters/02-pinned-toolchain/en.md

Output created: _book/index.html

[1/3] index.qmd
[2/3] chapters/01-what-blood-is/id.md
[3/3] chapters/02-pinned-toolchain/id.md

Output created: _book/index.html

public/: 42 berkas
exit 0
```

Quarto version: `1.10.19`.

Final checks:

```text
$ ./task verify
PASS samples/02-pinned-toolchain/hello.blood exit=0
SUMMARY 1/1 passed, 0 failed
exit 0

$ ./task gate
...
1 repos, 0 violasi, 1 warning

== gate: shell syntax
   5 script(s) parsed

== gate: secret scan
   gitleaks clean (-1 HEAD)
   no task.d/gate.local.sh: this repo declares no extra static checks

   gate ok
exit 0
```

## 3. What is still open

- The CI `verify` job has not run in CI. The workflow marks it as untested.
- The Blood binary reports build hash `#6a1e4800`. GitHub has no commit with that prefix (HTTP 422).
  The pin is commit `37743b7`. The installer checked the archive against the release SHA-256 list.
  That proves the archive matches the release. It does not prove which source commit the binary was
  built from. This is open.
- `samples/02-pinned-toolchain/hello.blood` is a reduced version of upstream
  `skills/blood/examples/hello.blood` at commit `37743b7`. It keeps the same syntax and prints a fixed
  string. It does not call `greet` and does not run the upstream `test` block.
- The contract check reports one warning: no guard for Dependabot PRs (W10). The warning does
  not fail the gate.
- The book build renders HTML for both editions. PDF output is outside phase 1.
- `_quarto.yml` lists chapter paths with `en.md`. `tools/build-site.sh` stages each edition and
  replaces the language suffix for the Indonesian render. The build output shows both editions
  render chapters 1 and 2.

## 4. Decisions that the owner must make

- Confirm the Indonesian subtitle and the Indonesian edition title (ADR-004 leaves them open).
- Confirm the Indonesian chapter titles: "Apa Itu Blood" and "Toolchain yang Disematkan".
- Push and GitHub remote: not decided. The local commit is approved (see section 5).
- Decide whether to add `task.d/gate.local.sh` and `task.d/gate-full.local.sh` hooks.
- Decide whether phase 1 needs a deploy script or a GitHub remote. Both are outside the current
  scope.

## 5. Corrections after the executor run

The owner asked for a quality pass. The planning agent made these changes on 2026-12-24:

- Chapters 1 and 2 were rewritten in both languages. Changes:
  - Em dashes removed from all authored text (rule R-02 of the antislop skill).
  - Provenance labels now match `AGENTS.md`: "verified at the pin" and "stated by the project".
  - The hash `#6a1e4800` is no longer taught as expected output. It is an open question in chapter 1.
  - Chapter 2 no longer cites repository files as "shipped at the pin".
  - Chapter 2 says that the sample is a reduced version of the upstream example.
  - Phase wording removed from book text.
- `README.md:14` and `README.md:17` were checked against commit `37743b7`. Both quotes match.
- `tools/build-site.sh`: Indonesian identifiers and messages renamed to English.
- `tools/verify-samples.sh`: the missing-toolchain message now expands the path.
- `task`: em dash removed from the header comment.
- `SECURITY.md`: the claim that `./task gate` runs the samples was wrong. It now says that only
  `./task verify` runs them.
- `CONTRIBUTING.md`: provenance rule updated to the same two labels.
- `DESIGN.md`: each decision now has a reason. The dial is set. The cover device is open.
- Verified again after the changes: `./task gate` exit 0 (`gate ok`), `./task verify` exit 0
  (`SUMMARY 1/1 passed, 0 failed`), and `./task check` exit 0 (both editions rendered, `public/` has 42 files).

Still open after the corrections:

- The build hash `#6a1e4800` does not match a commit in `anomalyco/blood`.
- `task.d/gate.sh` and `ops/scripts/contract-check.sh` contain em dashes. They are vendored copies
  from `nimony-id`, so this repository does not edit them (AGENTS rule 5).
- The CI `verify` job has not run.
