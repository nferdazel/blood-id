---
chapter: 09
title: Functions, Methods, and Closures
job: Define functions with tail returns, write `T.f` methods, pass inline closures, and state `requires`/`ensures` as runtime checks.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/09-functions-methods-closures/functions.blood"]
glossary_added: ["tail return", "method", "inline closure", "runtime contract"]
---

# Functions, Methods, and Closures

## What this chapter is for

This chapter defines functions with tail returns, writes `T.f` methods, passes inline closures, and states `requires` and `ensures` as runtime checks. Chapter 8 supplies pattern matching for function bodies.

## Functions and tail returns

The form `fn double(x: u64) -> u64 { x * 2 }` declares a function. The return type follows `->`, and the last expression of the body is its value. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: sample functions.blood]

The sample function `double(4)` returns `8`. [Verified at the pin: sample functions.blood]

A function type spells one parameter as `A -> B`, and two parameters as `(A, B) -> R`. [Verified at the pin: guide language, "Functions, failures, closures"]

The sample writes `pub fn apply(f: u64 -> u64, x: u64) -> u64`. The call `apply({ y => y + 1 }, 4)` returns `5`. [Verified at the pin: sample functions.blood; Verified at the pin: guide language, "Functions, failures, closures"]

## Methods

A `T.f` function whose first parameter has type `T` is a method. [Verified at the pin: guide language, "Definitions & visibility"]

The sample defines `Line.total(l: Line)`. It calls `l.total()`, which returns `12`. [Verified at the pin: sample functions.blood; Verified at the pin: guide language, "Definitions & visibility"]

## Closures

A closure goes straight into a call. The form `xs.filter { x => x % 2 == 0 }` passes an inline closure. A stored closure has the type `fn(T) -> R` and captures nothing. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: sample functions.blood]

The sample filters `[1, 2, 3, 4]` to two even values and prints `evens=2`. [Verified at the pin: sample functions.blood]

A closure with no arguments writes `retry() { refresh() }` or `{ => refresh() }`. [Verified at the pin: guide language, "Functions, failures, closures"]

## Runtime contracts

A function signature may carry `requires` and `ensures`. The sample writes `requires l.qty > 0` and `ensures { r => r >= l.qty }`. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: sample functions.blood]

`requires` and `ensures` are checked while the program runs. They are not proofs. [Verified at the pin: .github/SECURITY.md at 427981f]

In the sample, `Line.total` returns `12` for `qty: 2` and `price: 3`. [Verified at the pin: sample functions.blood]

## The sample

The sample is `samples/09-functions-methods-closures/functions.blood`:

```blood
// Syntax source: docs/guide/language.md and skills/blood/examples/tour.blood at commit 427981f.
namespace functions_demo

pub struct Line {
    qty: u64
    price: u64
}

/// A function with a tail return.
pub fn double(x: u64) -> u64 { x * 2 }

/// A parameter carries a function value.
pub fn apply(f: u64 -> u64, x: u64) -> u64 { f(x) }

/// A `T.f` method with runtime contracts.
pub fn Line.total(l: Line) -> u64 requires l.qty > 0 ensures { r => r >= l.qty } {
    double(l.qty) * l.price
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let l = Line { qty: 2, price: 3 }
    let xs: Vec<u64> = [1, 2, 3, 4]
    let evens = xs.filter { x => x % 2 == 0 }
    std.sys.Stdio.write_out("double=${double(4)}\n")?
    std.sys.Stdio.write_out("apply=${apply({ y => y + 1 }, 4)}\n")?
    std.sys.Stdio.write_out("total=${l.total()}\n")?
    std.sys.Stdio.write_out("evens=${evens.len()}\n")?
}
```

Run it:

```sh
$BLOOD run samples/09-functions-methods-closures/functions.blood
```

## Samples

- `samples/09-functions-methods-closures/functions.blood`, stdout from `$BLOOD run`:

  ```text
  double=8
  apply=5
  total=12
  evens=2
  ```

- `./task verify` prints:

  ```text
  PASS samples/09-functions-methods-closures/functions.blood exit=0
  ```

## Not run by this book

This book does not run a sample with a second-class closure that names a failure. Second-class closures cannot name failures. Pass closure literals directly. [Verified at the pin: guide traps, "Not here yet"]

The language card writes a function type as `A -> B`. `skills/blood/examples/idioms.blood` writes `T -> u64` and `(u64, u64) -> u64` in `fold_two`. [Verified at the pin: docs/guide/language.md at 427981f; Verified at the pin: skills/blood/examples/idioms.blood at 427981f]

In the scratch package, `$BLOOD check src/arrow.blood` accepts `f: u64 -> u64` and exits 0. `$BLOOD check src/fn.blood` accepts `f: fn(u64) -> u64` and exits 0. [Verified at the pin: run in this batch, $BLOOD check src/arrow.blood; Verified at the pin: run in this batch, $BLOOD check src/fn.blood]

In the scratch package, `$BLOOD check src/cap.blood` rejects `let f: fn(u64) -> u64 = { y => y + k }`, where the closure captures `k`. The refusal is `unsupported closure`. Exit code: 1. [Verified at the pin: run in this batch, $BLOOD check src/cap.blood]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/09-functions-methods-closures/functions.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/09-functions-methods-closures/functions.blood`. Expected: the four lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
