# T-033 review check, group B (chapters 03, 04, 05)

Reviewer re-checked every changed claim with `blood 0.0.25`, the guides, and `/tmp/blood-src`. Probes: `/tmp/blood-probe-Bcheck/`.

## Edits

None. No chapter or sample file was edited by the reviewer.

## Checks

- Frontmatter: `blood_version: 0.0.25` and `blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46` in all six files. Other keys unchanged.
- Guide headings exist: language ("Blood Language", "Definitions & visibility", "Types & ownership", "Generics & traits"), traps ("CLI and refusals", "Runtime traps", "Not here yet"), perf ("Budgets and overflow"), style ("Visibility"), naming ("What goes in a name").
- Visibility: language card says "With neither, it's public for now". Style card says "Bare items are public today". The removed `[Open]` is correct.
- Naming: "Callers write `csv.parse_row`, so name it `parse_row`, not `parse_csv_row`". Matches the chapter.
- Probes: `namespace x;` runs and `blood check` gives `ok: check`. `/* */` gives `syntax_error`. Bare `let x = 5` gives `untyped_literal`. `str + str` gives `invalid_operator`. u8 overflow gives `blood trap: integer_overflow`.
- `skills/blood/examples/hello.blood` and `ints.blood`: no diff between 37743b7 and 427981f, so the header change is supported.
- Samples 03, 04, 05 run with exit 0 and the stdout shown in the chapters.
- `en.md` and `id.md` code blocks are identical in each chapter. Facts match in both languages.
- No em dash. No `0.0.21` or `37743b7` left in the group files.
