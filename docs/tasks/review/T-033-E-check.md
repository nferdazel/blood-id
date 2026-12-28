# T-033-E-check: independent review of group E (chapters 14 to 17)

Reviewer checks used `~/.blood/bin/blood` 0.0.25 (guides `effects`, `overview`, `std`, `traps`, `style`, `language`, `bytes`) and `/tmp/blood-src` at `427981f`. The writer's table was not trusted.

## Edits

None. No factual error or rule violation found.

## Checks

| Item | Check | Result |
| --- | --- | --- |
| Ch 14 `needs`, `provide`, `main` leaves provided layers out, `service_wiring`, `missing_provider`, `Host` roots-only | `blood guide effects` | holds |
| Ch 14 Law 4 | `blood guide overview` line "4. Effects" | holds |
| Ch 14 `memfs.blood`, `examples.blood` `test "clock"` | `git show 427981f:` both files | holds |
| Ch 15 prelude, `Vec`/`Map`/`Set` methods, order rules, `get_view`, `lookup` | `blood guide std` | holds |
| Ch 15 clone table, `for x in vec` borrows, no `.iter()`, `SecureMap` | `blood guide traps` | holds |
| Ch 15 style card quotes | `blood guide style` lines 18, 31, 32 | holds |
| Ch 16 rewritten intro sentence | `blood guide bytes` first paragraph: "Take `[u8]`, build in `std.bytes.Bytes`, return `Vec<u8>` (`b.into_vec()`: no copy)" | matches; old quote correctly removed |
| Ch 16 other bytes claims (views, ownership, UTF-8, scan, Reader, Writer, Pack, framing, Raw I/O) | `blood guide bytes`, `blood guide traps` | holds |
| Ch 16 `ffi: Ffi {}` | `bytes.blood` line 4 at 427981f | holds |
| Ch 17 Fs, Stdio, Env, Process, `std.os` signatures | `blood guide std` (heading is "std.sys.Stdio/Env/Process") | holds; heading updated |
| Ch 17 `main` exit, `blood failure:` | `blood guide effects` | holds |
| Ch 17 `io.blood` `read_in` loop | `io.blood` line 7 | holds |
| Ch 17 verifier does not redirect stdin | `tools/verify-samples.sh` lines 49 to 57 | holds |
| Header citations | all cited files exist at 427981f; `top3`, `par_bytes_tests`, `memfs` unchanged between pins; `bytes.md` change does not touch what sample 16 does | moved to 427981f is fine |
| Em dash, leftover `0.0.21` / `37743b7` | grep over group files | no matches |
| Frontmatter | pin keys equal in en and id; status, tech_review, editorial_pass unchanged | ok |
| en/id parity | same diff lines, same code fence counts | ok |

## Samples (stdin from /dev/null)

| Sample | Exit | Stdout |
| --- | --- | --- |
| 14 services.blood | 0 | `now=0` |
| 15 collections.blood | 0 | four lines, `vec=10,20, get=10 view=20` to `comp=ann,cy,` |
| 16 bytes.blood | 0 | `fixed=3 owned=3 joined=id:42abc head=id first=one checked=malformed tag=97 rest=2 frame=9` |
| 17 files.blood | 0 | `exists=true bytes=5 text=hello args=0 mode=none` |

## Open

None.
