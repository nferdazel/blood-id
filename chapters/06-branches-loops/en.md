---
chapter: 06
title: Branches and Loops as Expressions
job: Use `if` and `match` as expressions, iterate with `for` over ranges, and carry loop state through `loop (..)` with `continue(..)` and `break value`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/06-branches-loops/loops.blood"]
glossary_added: ["loop state"]
---

# Branches and Loops as Expressions

## What this chapter is for

This chapter uses `if` and `match` as expressions, iterates with `for` over a range, and carries loop state with `loop (..)`. Chapter 4 supplies numbers for conditions and counters.

## Branches as expressions

An `if` expression returns the value of the branch that runs. A `match` expression returns the value of the arm that matches. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

The sample sets `label` to `"big"` with `if`, and `matched` to `"many"` with `match`. [Verified at the pin: sample loops.blood]

## Loops over a range

The form `for i in 0..n` excludes `n`. The form `1..=n` includes `n`. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

The sample adds the values of `0..5` to `total` and prints `10`. [Verified at the pin: sample loops.blood]

The sample uses only the range loop form `for i in 0..5`. The borrow form `for x in xs`, the edit form `for x in mut xs`, and the consume form `for x in move xs` do not appear in this sample. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

## Loop state

The form `loop (i: u64 = 0, acc: u64 = 0) { ... }` declares loop state. [Verified at the pin: guide language, "Loops"]

`continue(i + 1, acc + i)` passes all state to the next iteration. `break acc` returns the value of the loop. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

A stateful loop ends every path in `continue(..)` or `break`. [Verified at the pin: guide language, "Loops"]

The sample function `sum_to(4)` returns `10`. [Verified at the pin: sample loops.blood]

## The sample

The sample is `samples/06-branches-loops/loops.blood`:

```blood
// Syntax source: docs/guide/examples.blood at commit 427981f.
namespace loops_demo

pub fn sum_to(n: u64) -> u64 {
    loop (i: u64 = 0, acc: u64 = 0) {
        if i > n { break acc }
        continue(i + 1, acc + i)
    }
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let n: u64 = 2
    let limit: u64 = 3
    let label: str = if limit > n { "big" } else { "small" }
    let matched: str = match n { 1 => "one", _ => "many" }
    let total: u64 = 0
    for i in 0..5 { total += i }
    let sum = sum_to(4)
    std.sys.Stdio.write_out("label=$label\n")?
    std.sys.Stdio.write_out("matched=$matched\n")?
    std.sys.Stdio.write_out("total=$total\n")?
    std.sys.Stdio.write_out("sum=$sum\n")?
}
```

Run it:

```sh
$BLOOD run samples/06-branches-loops/loops.blood
```

## Samples

- `samples/06-branches-loops/loops.blood`, stdout from `$BLOOD run`:

  ```text
  label=big
  matched=many
  total=10
  sum=10
  ```

- `./task verify` prints:

  ```text
  PASS samples/06-branches-loops/loops.blood exit=0
  ```

## Not run by this book

This book does not run a sample with a wrong count of `continue(..)` arguments. The refusal code is `loop_arity_mismatch`. [Verified at the pin: guide traps, "CLI and refusals"]

Blood does not guarantee tail calls. Use `loop` and `continue(..)` instead. [Verified at the pin: guide traps, "Runtime traps"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/06-branches-loops/loops.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/06-branches-loops/loops.blood`. Expected: the four lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
