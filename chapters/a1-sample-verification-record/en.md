---
chapter: A
title: Sample Verification Record
job: Record the command, the pin, and the verify output that prove the samples.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: []
glossary_added: []
---

# Sample Verification Record

## What this appendix records

This appendix lists the one sample per chapter that `./task verify` runs. It does not list every program in the book.

## Command and pin

The command is `./task verify`, run from the repository root. The pin is `blood` 0.0.21 at commit `37743b769c9addf5c6ed0357caede6d6e8979992`.

## Verify output

This is the full output of `./task verify`:

```text
PASS samples/02-pinned-toolchain/hello.blood exit=0
PASS samples/03-files-namespaces-names/names.blood exit=0
PASS samples/04-numbers-checked-arithmetic/numbers.blood exit=0
PASS samples/05-strings-interpolation/strings.blood exit=0
PASS samples/06-branches-loops/loops.blood exit=0
PASS samples/07-structs-enums-derives/shapes.blood exit=0
PASS samples/08-pattern-matching/matching.blood exit=0
PASS samples/09-functions-methods-closures/functions.blood exit=0
PASS samples/10-borrow-mut-move/ownership.blood exit=0
PASS samples/11-views-slices/views.blood exit=0
PASS samples/12-linear-defer/cleanup.blood exit=0
PASS samples/13-failures-as-values/failures.blood exit=0
PASS samples/14-services-provide/services.blood exit=0
PASS samples/15-collections/collections.blood exit=0
PASS samples/16-bytes-utf8/bytes.blood exit=0
PASS samples/17-files-stdin-exit/files.blood exit=0
PASS samples/20-traps-current-gaps/gaps.blood exit=0
PASS samples/18-packages-project-commands/hello_pkg check exit=0
PASS samples/18-packages-project-commands/hello_pkg test exit=0
PASS samples/18-packages-project-commands/hello_pkg run exit=0
PASS samples/19-tests-test-layers/memfs_pkg check exit=0
PASS samples/19-tests-test-layers/memfs_pkg test exit=0
PASS samples/19-tests-test-layers/memfs_pkg run exit=0
SUMMARY 23/23 passed, 0 failed
```
[Verified at the pin: run in this batch, ./task verify]

## Chapter to sample map

| Chapter | Title | Sample | Status |
| --- | --- | --- | --- |
| 1 | What Blood Is | none | planned |
| 2 | The Pinned Toolchain | `samples/02-pinned-toolchain/hello.blood` | drafting |
| 3 | Files, Namespaces, and Names | `samples/03-files-namespaces-names/names.blood` | drafting |
| 4 | Numbers and Checked Arithmetic | `samples/04-numbers-checked-arithmetic/numbers.blood` | drafting |
| 5 | Strings and Interpolation | `samples/05-strings-interpolation/strings.blood` | drafting |
| 6 | Branches and Loops as Expressions | `samples/06-branches-loops/loops.blood` | drafting |
| 7 | Structs, Enums, and Derives | `samples/07-structs-enums-derives/shapes.blood` | drafting |
| 8 | Pattern Matching | `samples/08-pattern-matching/matching.blood` | drafting |
| 9 | Functions, Methods, and Closures | `samples/09-functions-methods-closures/functions.blood` | drafting |
| 10 | Borrow, mut, and move | `samples/10-borrow-mut-move/ownership.blood` | drafting |
| 11 | Views and Slices | `samples/11-views-slices/views.blood` | drafting |
| 12 | Linear Values and defer | `samples/12-linear-defer/cleanup.blood` | drafting |
| 13 | Failures as Values | `samples/13-failures-as-values/failures.blood` | drafting |
| 14 | Services and provide | `samples/14-services-provide/services.blood` | drafting |
| 15 | Collections: Vec, Map, and Set | `samples/15-collections/collections.blood` | drafting |
| 16 | Bytes and UTF-8 | `samples/16-bytes-utf8/bytes.blood` | drafting |
| 17 | Files, Standard Input, and Exit Codes | `samples/17-files-stdin-exit/files.blood` | drafting |
| 18 | Packages and the Project Commands | `samples/18-packages-project-commands/hello_pkg` | drafting |
| 19 | Tests and Test Layers | `samples/19-tests-test-layers/memfs_pkg` | drafting |
| 20 | Traps and Current Gaps | `samples/20-traps-current-gaps/gaps.blood` | drafting |

The verifier runs single files at depth 2 and package directories at depth 3. Each package runs `check`, `test`, and `run`.

## What the verifier does not prove

- `./task verify` checks exit code 0 only. It does not check printed text.
- `./task verify` does not run a sample for a refusal, a trap, or a non-zero exit.
- Package samples check only exit code 0 for each of the three steps.

## Checks

1. From the repository root, run `./task verify`. Expected: every sample prints `PASS` and the `SUMMARY` line reports 0 failed, with exit code 0.
2. Run `./task gate`. Expected: exit code 0.
3. Run `./task check`. Expected: exit code 0 and both editions render.
4. Run `grep -RIl "$HOME" --exclude-dir=.git --exclude-dir=public --exclude-dir=.build .`. Expected: no output.
5. Run `LC_ALL=C grep -RIl $'\xe2\x80\x94' chapters samples docs OUTLINE.md DESIGN.md README.md CONTRIBUTING.md SECURITY.md index.en.qmd index.id.qmd`. Expected: no output.

## Chapter checklist

draft 2026-12-24
