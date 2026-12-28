---
chapter: 11
title: Views and Slices
job: Borrow part of a value with `s[a..b]` and `view T`, keep the lender alive, and turn a view into an owner with `.to_owned()` or `.clone()`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/11-views-slices/views.blood"]
glossary_added: ["view", "slice", "lender", "owner"]
---

# Views and Slices

## What this chapter is for

This chapter borrows part of a value with `s[a..b]` and `view T`, and turns a view into an owner with `.to_owned()` or `.clone()`. Chapter 10 supplies borrows, `mut`, and `move`.

## Views and slices

A slice `s[a..b]` is a view into its lender. On a `str` it has type `view str`. [Verified at the pin: guide bytes, "Views and slices"; Verified at the pin: guide ownership, "Words"; Verified at the pin: guide std, "str/std.text"]

The sample writes `let w: view str = s[0..2]`. [Verified at the pin: sample views.blood]

A `view T` parameter borrows a value without taking ownership. The sample writes `pub fn width(w: view str)` and `pub fn qty_of(l: view Line)`. [Verified at the pin: guide ownership, "Words"; Verified at the pin: sample views.blood]

A function with `-> view str` returns a borrow of its parameter's storage. The sample `head(s: str) -> view str` returns `s[0..2]`, and `head("blood-id")` prints `bl`. [Verified at the pin: guide ownership, "Words"; Verified at the pin: sample views.blood]

The sample prints `width=3` for `width(text[0..3])` and `qty=5` for `qty_of(l)`. [Verified at the pin: sample views.blood]

## Turning a view into an owner

`.to_owned()` turns a `view str` or `view T` into an owner. A slice uses `.to_vec()`. [Verified at the pin: guide ownership, "Words"]

The sample function `owned_head` takes a `str`, creates a `view str` slice with `s[0..2]`, and returns an owned `str` with `.to_owned()`. The line `tail=bl` shows the result. [Verified at the pin: sample views.blood; Verified at the pin: guide ownership, "Clone ladder"]

## The sample

The sample is `samples/11-views-slices/views.blood`:

```blood
// Syntax source: docs/guide/ownership.md and docs/guide/bytes.md at commit 427981f, and blood guide std (served by the pinned binary).
namespace views_demo

pub struct Line {
    qty: u64
}

/// A `view str` parameter borrows its caller's text.
pub fn width(w: view str) -> u64 { w.len() }

/// A `view T` parameter borrows its caller's value.
pub fn qty_of(l: view Line) -> u64 { l.qty }

/// A slice is a view into the lender.
pub fn head(s: str) -> view str { s[0..2] }

/// `.to_owned()` turns a view into an owned value.
pub fn owned_head(s: str) -> str {
    let w: view str = s[0..2]
    w.to_owned()
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let text = "blood-id"
    let l = Line { qty: 5 }
    let tail = owned_head(text)
    std.sys.Stdio.write_out("head=${head(text)} width=${width(text[0..3])}\n")?
    std.sys.Stdio.write_out("qty=${qty_of(l)}\n")?
    std.sys.Stdio.write_out("tail=$tail\n")?
}
```

Run it:

```sh
$BLOOD run samples/11-views-slices/views.blood
```

## Samples

- `samples/11-views-slices/views.blood`, stdout from `$BLOOD run`:

  ```text
  head=bl width=3
  qty=5
  tail=bl
  ```

- `./task verify` prints:

  ```text
  PASS samples/11-views-slices/views.blood exit=0
  ```

## Not run by this book

The lender must stay alive while the view lives. Rules 9, 11, 12, and 14 in the ownership card cover views and their lender. [Verified at the pin: guide ownership, "Rules (refusal)"]

9. A returned view carries its sources' origins. Locals cannot escape (`view_escapes`). [Verified at the pin: guide ownership, "Rules (refusal)"]
11. A `view T` field keeps its lender live through the holder's move or clone. [Verified at the pin: guide ownership, "Rules (refusal)"]
12. `Vec<view str>` is accepted (`std.text.split_views`). `Vec<str>` never views. [Verified at the pin: guide ownership, "Rules (refusal)"]
14. A view cannot outlive its lender's block. [Verified at the pin: guide ownership, "Rules (refusal)"]

`view_escapes` is a refusal for a view that escapes its lender. [Verified at the pin: guide ownership, "Rules (refusal)"]

A slice `s[a..b]` on a `str` traps with `utf8_boundary` when a boundary is not a character boundary. [Verified at the pin: guide std, "str/std.text"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/11-views-slices/views.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/11-views-slices/views.blood`. Expected: the three lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
