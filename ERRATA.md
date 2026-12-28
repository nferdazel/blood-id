# Errata: Blood: A Pinned Guide

Rule: errata applies to **frozen** chapters and appendices. A frozen text is never rewritten to a newer pin. Each break gets one row, and the text stays as it shipped.

Format: one row per break:

| Chapter | Section | What broke | Broke on (version / commit) | Date | Status |
| --- | --- | --- | --- | --- | --- |

## Open errata

These rows describe the edition 0.1.0 text (pin `v0.0.21`, commit `37743b7`, tag `v0.1.0`). The edition 0.2.0 text (pin `v0.0.25`, commit `427981f`) is corrected in its own chapters (ADR-014).

| Chapter | Section | What broke | Broke on (version / commit) | Date | Status |
| --- | --- | --- | --- | --- | --- |
| 01 | An open question | `blood --version` prints no build hash. The value `#6a1e4800` is absent from the output at v0.0.25. | v0.0.25 (427981f) | 2026-12-28 | open |
| 02 | Install the pinned toolchain | The version output block `blood 0.0.21 (#6a1e4800, store vintage #84dcf744)` does not match the binary. At v0.0.25 the output is `blood 0.0.25 (store vintage #e480e909)`. | v0.0.25 (427981f) | 2026-12-28 | open |
| 09 | Closures | The text says closures are "second-class and inline only". At v0.0.25 a closure that captures nothing can be stored as `fn(T) -> R`. | v0.0.25 (427981f) | 2026-12-28 | open |
| 09 | Not run by this book | `skills/blood/examples/idioms.blood` writes `fn(T) -> u64` at 37743b7. At v0.0.25 the same file writes `T -> u64`. | v0.0.25 (427981f) | 2026-12-28 | open |
| 18 | Not run by this book | The refusal `--frozen needs an accepted head` is quoted from the guide. At v0.0.25 the guide quotes `--read-only-store needs an accepted head`. | v0.0.25 (427981f) | 2026-12-28 | open |
| 18 | Not run by this book | The text says `blood` downloads a missing toolchain version. At v0.0.25 it asks first, and fails without a terminal unless `BLOOD_TOOLCHAIN_AUTO=1` is set. | v0.0.25 (427981f) | 2026-12-28 | open |
| 20 | Not run by this book | The refusal `--frozen needs an accepted head` is quoted from the guide. At v0.0.25 the guide quotes `--read-only-store needs an accepted head`. | v0.0.25 (427981f) | 2026-12-28 | open |
