# T-033 check, group C

Reviewer re-ran all four samples (exit 0, stdout identical to the chapters), re-probed `cap.blood` in `/tmp/blood-probe-Cchk` (exit 1, `unsupported closure`; a non-capturing `fn(u64) -> u64` closure passes), and read the 0.0.25 `language` and `ownership` cards and `idioms.blood` at 427981f.

## Edits

| File | Line | Before | After | Reason | Check |
| --- | --- | --- | --- | --- | --- |
| chapters/09-functions-methods-closures/en.md | 115 | `idioms.blood` also writes `T -> u64` ... | `idioms.blood` writes `T -> u64` ... | "also" implied the file writes `fn(T) -> u64` too. It has no `fn(` text. | `git show 427981f:skills/blood/examples/idioms.blood \| grep "fn("` gives no match |
| chapters/09-functions-methods-closures/id.md | 115 | `juga menulis` | `menulis` | Same, parity with en.md | same |

## Checked, no change

- Closures paragraph: language card says "Closures go straight into calls" and "A stored closure (`fn(T) -> R`) can't capture". ownership trap 13 agrees. True.
- `cap.blood` paragraph: refusal text is `unsupported closure`, exit 1. True.
- `idioms.blood`: `fold_two` uses `T -> u64` and `(u64, u64) -> u64`. True.
- Frontmatter of 8 files, em dash, and `0.0.21`/`37743b7` greps: clean (no matches).
