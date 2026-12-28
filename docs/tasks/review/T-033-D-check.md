# T-033 check, group D (chapters 10 to 13)

Reviewer: independent. Binary `blood 0.0.25`, source `/tmp/blood-src` at `427981f`.

## Edits

None. No chapter or sample file was changed by the reviewer.

## Checks

- Diff: only frontmatter pin, the label commit ids, and sample header commit ids changed. No prose or logic change.
- Ch 13: `fails`, `invalid_error_type`, `?`, `??`, `try`/`catch`, `try f()` to `Result`, Option/Result methods match `blood guide effects` and `blood guide std`.
- Ch 13: an uncaught failure printed `blood failure: u.TooBig` with exit 1 in a probe (`/tmp/blood-probe-D/u.blood`). The writer table cites `guide language` line 49 for this. The text is in `guide effects`, which the chapter cites. Chapter text is correct.
- Ch 12: defer order, traps skip defers, `errdefer` only on failure and cannot fail, `jump_out_of_defer`, `linear_not_consumed`, linear type list match `guide effects` and `guide ownership`. `defer.blood` at 427981f has 2 `test` blocks.
- Ch 10, 11: rules 1 to 14, codes, Clone ladder, Words, bytes "Views and slices", `utf8_boundary` match the guides. README and SECURITY.md quotes exist at 427981f.
- Header citations: `tour.blood` and `defer.blood` unchanged between 37743b7 and 427981f.
- Parity: code blocks and label counts equal in en.md and id.md. Frontmatter pin correct in both.
- Samples 10 to 13: exit 0, output equals the chapters' expected output.
- No em dash. No `0.0.21` or `37743b7` left in group D.

## Open

None. The `docs.guide.effects` header string in `failures.blood` is cosmetic and was kept.
