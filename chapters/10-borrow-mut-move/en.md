---
chapter: 10
title: Borrow, mut, and move
job: Read a parameter as a borrow, mark `mut` and `move` at the definition and the call site, and copy only with `.clone()`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/10-borrow-mut-move/ownership.blood"]
glossary_added: ["read borrow", "exclusive borrow", "move", "clone"]
---

# Borrow, mut, and move

## What this chapter is for

This chapter reads a parameter as a borrow, marks `mut` and `move` at the definition and the call site, and copies a value with `.clone()`. Chapter 9 supplies functions and methods.

## Call sites

A parameter with plain `x: T` is a read borrow. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: sample ownership.blood]

The sample function `size(v: Vec<u64>)` reads `xs` without taking ownership. `size(xs)` prints `3`. [Verified at the pin: sample ownership.blood]

A parameter with `mut x: T` is an exclusive borrow, and the function may write to it. Write `mut` at the definition and at the call site. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: guide language, "Types & ownership"]

In the sample, `bump(mut n)` changes `n` from `4` to `5`. [Verified at the pin: sample ownership.blood]

A parameter with `move x: T` takes ownership. Write `move` at the definition and at the call site. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: guide language, "Types & ownership"]

The sample calls `take(move xs)`, and the result prints `3`. [Verified at the pin: sample ownership.blood]

## Clones and copies

A value with `@derive(Copy)` copies on assignment. A value without `Copy` moves by default, and `.clone()` duplicates an owner. [Verified at the pin: guide language, "Types & ownership"; Verified at the pin: guide ownership, "Words"]

The sample struct `Label` has no `Copy` derive. `a.clone()` creates `b`, and both `a.text` and `b.text` print `blood`. [Verified at the pin: sample ownership.blood; Verified at the pin: guide ownership, "Clone ladder"]

The clone ladder starts with a borrow: `view`, `get_view`, `get_view_str`, and `view_of`. Next it uses `move` into a single-caller sink. Then it uses `.to_owned()` or `.to_vec()` for a view, and `.clone()` for an owner. [Verified at the pin: guide ownership, "Clone ladder"]

## Memory safety statements

The README lists memory safety as a feature: "Blood checks ownership at compile time, with no garbage collector and no lifetime parameters." [Stated by the project: README.md at 427981f]

The `.github/SECURITY.md` at the pin says the ownership checker is early pre-alpha and "still accepts some unsafe programs". [Verified at the pin: .github/SECURITY.md at 427981f]

This chapter cites both statements and makes no stronger claim. [Verified at the pin: .github/SECURITY.md at 427981f; Verified at the pin: sample ownership.blood]

## The sample

The sample is `samples/10-borrow-mut-move/ownership.blood`:

```blood
// Syntax source: docs/guide/ownership.md and skills/blood/examples/tour.blood at commit 427981f.
namespace ownership_demo

pub struct Label {
    text: str
}

/// A read parameter borrows the caller's value.
pub fn size(v: Vec<u64>) -> u64 { v.len() }

/// `mut` at the definition takes an exclusive borrow.
pub fn bump(mut n: u64) { n += 1 }

/// `move` at the definition takes ownership.
pub fn take(move v: Vec<u64>) -> u64 { v.len() }

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let xs: Vec<u64> = [1, 2, 3]
    let n = 4
    bump(mut n)
    let a = Label { text: "blood" }
    let b = a.clone()
    std.sys.Stdio.write_out("size=${size(xs)}\n")?
    std.sys.Stdio.write_out("n=$n\n")?
    std.sys.Stdio.write_out("a=${a.text}\n")?
    std.sys.Stdio.write_out("b=${b.text}\n")?
    std.sys.Stdio.write_out("taken=${take(move xs)}\n")?
}
```

Run it:

```sh
$BLOOD run samples/10-borrow-mut-move/ownership.blood
```

## Samples

- `samples/10-borrow-mut-move/ownership.blood`, stdout from `$BLOOD run`:

  ```text
  size=3
  n=5
  a=blood
  b=blood
  taken=3
  ```

- `./task verify` prints:

  ```text
  PASS samples/10-borrow-mut-move/ownership.blood exit=0
  ```

## Not run by this book

The ownership card lists rules 1 to 14 under "Rules (refusal)", and this chapter teaches only rules 1 to 8. This book does not run a sample that violates them. [Verified at the pin: guide ownership, "Rules (refusal)"]

1. Call states access. Direct `mut` arguments at position 0 evaluate first, such as `v.push(v.len())`; the rest reserve (`call_aliases`, `aliased_call_arguments`). [Verified at the pin: guide ownership, "Rules (refusal)"]
2. `move s` is gone until reassigned (`use_after_move`). A field can move out alone; refill it before using the whole struct. [Verified at the pin: guide ownership, "Rules (refusal)"]
3. Loan ends at the holder's last use. [Verified at the pin: guide ownership, "Rules (refusal)"]
4. A live view blocks writes to its place; sibling fields are writable (`live_view`). [Verified at the pin: guide ownership, "Rules (refusal)"]
5. A `mut` call conflicts only with places the callee changes. [Verified at the pin: guide ownership, "Rules (refusal)"]
6. `rows[i].n = ..` writes in place; `let r = rows[i]` views (`live_view`). [Verified at the pin: guide ownership, "Rules (refusal)"]
7. A `mut` place is empty between statements and full at exit (`mut_place_empty`). [Verified at the pin: guide ownership, "Rules (refusal)"]
8. Copy out of an element, never move (`move_from_index`); plain bits move. [Verified at the pin: guide ownership, "Rules (refusal)"]

These refusal codes include `use_after_move`, `live_view`, `moved_read_param`, and `cannot_mutate_immutable_borrow`. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: guide ownership, "Rules (refusal)"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/10-borrow-mut-move/ownership.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/10-borrow-mut-move/ownership.blood`. Expected: the five lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
