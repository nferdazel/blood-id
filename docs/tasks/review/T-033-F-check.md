# T-033 review check, group F (chapters 18, 19, 20)

Reviewer re-checked claims with `~/.blood/bin/blood` 0.0.25, the guides, and `/tmp/blood-src` at 427981f. The writer's table was not trusted.

## Edits

| File | Line | Before | After | Reason | Check |
| --- | --- | --- | --- | --- | --- |
| chapters/18-packages-project-commands/en.md | 97 | The 0.1.0 text called the flag `--frozen`. | `--frozen` is a separate flag at the pin. The 0.1.0 text used it for this refusal. | The old wording suggested `--frozen` is gone. At 0.0.25 both flags exist. | `blood check --frozen` in a fresh copy of hello_pkg exits 0; `blood check --read-only-store` exits 2 with `no workspace store found`. Source: `compiler/drive/cli_parse.blood` lines 42, 43, 1845, 1846. |
| chapters/18-packages-project-commands/id.md | 97 | Teks 0.1.0 menyebut flag ini `--frozen`. | `--frozen` adalah flag terpisah di pin. Teks 0.1.0 memakainya untuk penolakan ini. | Parity with en.md. | Same. |
| chapters/20-traps-current-gaps/en.md | 123 | same as 18 en | same as 18 en | Same. | Same. |
| chapters/20-traps-current-gaps/id.md | 123 | same as 18 id | same as 18 id | Same. | Same. |

## Checks

- Refusal text: `FROZEN_MISSING_HEAD_MESSAGE` in `compiler/drive/admit/pipeline.blood` line 8 reads `--read-only-store needs an accepted head; run \`blood check\` first`. Guide traps matches. A live refusal with a store but no head was not reproduced: a fresh store gives `no workspace store found` instead (source `compiler/drive/cli/resolve.blood` line 716). The chapters cite guide and source, which holds.
- Toolchain download (ch. 18): guide packages says `blood` "asks before downloading a missing one". `BLOOD_TOOLCHAIN_AUTO=1` skips asking, even with no terminal. Otherwise it fails without a terminal. `=0`, `BLOOD_OFFLINE=1`, `--offline`, and `--frozen` always refuse (source `compiler/drive_core/toolchain/dispatch.blood` lines 17 to 20). The chapter sentence "asks before it downloads" is true. It omits the `BLOOD_TOOLCHAIN_AUTO` rule. Not an error, not added.
- TempDir (ch. 19): the 0.0.25 testing card lists methods only. `std/test/temp_dir.blood` at 427981f: `new()` and `with_prefix` have `needs { std.sys.Env, std.sys.Fs } fails { std.sys.IoError }` (lines 164, 171). `new_in` has `needs { std.sys.Fs } fails { std.sys.IoError }` (line 178). The chapter claim and its added source label are correct.
- Other changed claims (entry default, assert, dbg, test flags, syntax_error, loop, FIFO, `to_u8`, `String`) match the 0.0.25 guides line by line. `blood test -k nomatchzzz` exits 2.
- Parity of en.md and id.md: same facts and labels in every changed line.
- Frontmatter: `blood_version` and `blood_commit` updated in all six files. Status fields untouched.
- Sample headers `427981f`: the samples use the same syntax. Accepted.
- No em dash found. No `0.0.21` or `37743b7` remains in group files.

## Samples (cwd inside the package folder)

| Sample | Exit | Stdout |
| --- | --- | --- |
| hello_pkg check / test / run | 0 / 0 / 0 | `ok: check`; `ok listed=0 picked=1 executed=1 passed=1 failed=0 skipped=0 refused=0`; `hello from hello_pkg` |
| memfs_pkg check / test / run | 0 / 0 / 0 | same shape; `hello from memfs_pkg` |
| gaps.blood | 0 | four lines (`text=blood-id`, `clamped=0`, `first=1 got=1 tail=-id`, `items=4 sum=10 pairs=a=1,`) |

## Open

- The live `--read-only-store needs an accepted head` refusal is not reproduced (source and guide only).
