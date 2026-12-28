# T-033 reviewer check, group A

Reviewer re-checked every claim in chapters 01 and 02 (en, id) and the sample. Pin: v0.0.25, 427981f.

## Re-checked claims

| Claim | Check | Result |
| --- | --- | --- |
| README native + WebAssembly at line 23 | `git show 427981f:README.md \| grep -n` | true |
| README pre-alpha quote at line 20 | same | true |
| README incremental, memory safety, concurrency | lines 25, 29, 30 | true |
| Tag v0.0.25 points at 427981f | `git tag --points-at 427981f` prints `v0.0.25` | true |
| Version line, empty `compiler` field | `blood --version`, `blood --json --version` | true |
| render_version omits hash when record absent or invalid | `compiler/drive/cli.blood` lines 730-757 | true |
| Installer prints PATH line, takes `--version` | `tools/install/install.sh` lines 36, 399, 776-777; no profile edit found | true |
| Five verbs, `new` not `create`, usage strings | `blood --help`, `blood <verb> -h` | true |
| Guide first line | `blood guide language` | true |
| Upstream hello has greet and test | `git show 427981f:skills/blood/examples/hello.blood` | true |
| SUMMARY 23/23 | 17 sample files + 2 packages x 3 steps = 23 | true |
| hello.blood prints `hello from Blood 0.0.25`, exit 0 | `blood run` | true |

## Edits

| File | Line | Before | After | Reason | Proof |
| --- | --- | --- | --- | --- | --- |
| chapters/02-pinned-toolchain/en.md | 33 | Chapter 1 explains why no build hash appears. | Chapter 1 covers the missing build hash. | Chapter 1 leaves the cause open, so "explains why" overclaims. | chapter 01 en.md has an [Open: ...] on the cause |
| chapters/02-pinned-toolchain/id.md | 33 | Bab 1 menjelaskan mengapa tidak ada hash build. | Bab 1 membahas hash build yang tidak muncul. | Same, parity with en.md. | same |
