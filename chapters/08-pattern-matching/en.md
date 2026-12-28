---
chapter: 08
title: Pattern Matching
job: Take values apart with exhaustive `match`, `if x is`, and `let ... else`, and know which patterns do not exist.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/08-pattern-matching/matching.blood"]
glossary_added: ["exhaustive match", "pattern guard"]
---

# Pattern Matching

## What this chapter is for

This chapter takes values apart with `match`, `if x is`, and `let ... else`. It names the patterns that Blood does not have. Chapter 7 supplies enums with payloads.

## Exhaustive match

A `match` expression covers every variant. [Verified at the pin: guide language, "Pattern matching"]

The form `match x { .Some(v) if v > 0 => v, .Some(_) => 0, .None => 0 }` binds a payload and returns a value. [Verified at the pin: guide language, "Pattern matching"; Verified at the pin: sample matching.blood]

A guard follows a pattern with `if`. A guard only reads. [Verified at the pin: guide language, "Pattern matching"]

A struct pattern may skip the other fields with `..`, as in `Row { a, .. }`. [Verified at the pin: guide language, "Pattern matching"]

The sample function `positive` returns `7` for `.Some(7)` and `0` for `.Some(0)`. [Verified at the pin: sample matching.blood]

## if x is

The form `if x is .Some(v) { v } else { 0 }` tests one variant and binds its payload. [Verified at the pin: guide language, "Pattern matching"; Verified at the pin: sample matching.blood]

`is` binds tighter than `??`. [Verified at the pin: guide language, "Pattern matching"]

The sample function `sign` returns `7` for `.Some(7)`. [Verified at the pin: sample matching.blood]

## let ... else

The form `let .Some(v) = x else { return d }` binds a payload or leaves the function. [Verified at the pin: guide language, "Pattern matching"; Verified at the pin: sample matching.blood]

The sample function `unwrap_or` returns `9` for `.None` with default `9`. [Verified at the pin: sample matching.blood]

## Patterns that do not exist

Blood has no range patterns and no slice patterns. [Verified at the pin: guide language, "Pattern matching"]

## The sample

The sample is `samples/08-pattern-matching/matching.blood`:

```blood
// Syntax source: skills/blood/examples/tour.blood and docs/guide/language.md at commit 427981f.
namespace matching_demo

@derive(Copy, Eq)
pub enum Shape { Dot, Line { a: u64, b: u64 } }

pub fn area(s: Shape) -> u64 {
    match s {
        .Dot => 0,
        .Line { a, b } => b - a,
    }
}

pub fn unwrap_or(x: Option<u64>, d: u64) -> u64 {
    let .Some(v) = x else { return d }
    v
}

pub fn positive(x: Option<u64>) -> u64 {
    match x {
        .Some(v) if v > 0 => v,
        .Some(_) => 0,
        .None => 0,
    }
}

pub fn sign(x: Option<u64>) -> u64 {
    if x is .Some(v) { v } else { 0 }
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let x: Option<u64> = .Some(7)
    std.sys.Stdio.write_out("area=${area(.Line { a: 2, b: 5 })}\n")?
    std.sys.Stdio.write_out("u=${unwrap_or(x, 0)}\n")?
    std.sys.Stdio.write_out("miss=${unwrap_or(.None, 9)}\n")?
    std.sys.Stdio.write_out("sign=${sign(x)}\n")?
    std.sys.Stdio.write_out("pos=${positive(x)}\n")?
    std.sys.Stdio.write_out("neg=${positive(.Some(0))}\n")?
}
```

Run it:

```sh
$BLOOD run samples/08-pattern-matching/matching.blood
```

## Samples

- `samples/08-pattern-matching/matching.blood`, stdout from `$BLOOD run`:

  ```text
  area=3
  u=7
  miss=9
  sign=7
  pos=7
  neg=0
  ```

- `./task verify` prints:

  ```text
  PASS samples/08-pattern-matching/matching.blood exit=0
  ```

- The scratch run for a `match` that omits one variant. In the scratch package, run `$BLOOD check src/neg.blood`. Exit code: 1. [Verified at the pin: run in this batch, $BLOOD check src/neg.blood]

  ```text
  [check] rejected non_exhaustive_match: no arm matches `Line`; add an arm for each, or a `_ =>` arm (neg.area) at src/neg.blood:7:5 (expr 0)
   --> src/neg.blood:7:5
    |
  7 |     match s {
  8 |         .Dot => 0,
  9 |     }
  error: 1 definition(s) refused
  ```

## Not run by this book

This book does not run a sample that fails to compile. The refusal code for a `match` that omits a variant is `non_exhaustive_match`. [Verified at the pin: run in this batch, $BLOOD check src/neg.blood]

The full message from that run is under Samples. [Verified at the pin: run in this batch, $BLOOD check src/neg.blood]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/08-pattern-matching/matching.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/08-pattern-matching/matching.blood`. Expected: the six lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
