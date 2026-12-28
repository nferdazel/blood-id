---
chapter: 04
title: Numbers and Checked Arithmetic
job: Use the integer and float types, give literals a type, and know that `+ - *` trap on overflow while conversions wrap.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/04-numbers-checked-arithmetic/numbers.blood"]
glossary_added: ["checked arithmetic", "overflow wrap"]
---

# Numbers and Checked Arithmetic

## What this chapter is for

This chapter introduces the integer and float types, typed literals, and conversions. It also shows `@overflow(wrap)` on one function. Chapter 3 supplies namespaces.

## Integer and float types

Blood has the signed integer types `i8`, `i16`, `i32`, and `i64`, and the unsigned integer types `u8`, `u16`, `u32`, and `u64`. It has the float types `f32` and `f64`. [Verified at the pin: guide language, "Types & ownership"]

Give a literal a type with a suffix, such as `250u8` or `1.5f64`, or with an annotation such as `let n: i64 = -4`. A literal takes the type of its slot. [Verified at the pin: skills/blood/examples/ints.blood at 427981f; Verified at the pin: guide traps, "CLI and refusals"]

## Conversion

Blood has no `as` operator. Convert an integer with a method such as `x.to_u64()`. [Verified at the pin: guide language, "Generics & traits"]

An integer conversion never traps. When the value does not fit, the conversion wraps. [Verified at the pin: sample numbers.blood; Verified at the pin: guide traps, "Runtime traps"]

In the sample, `n.to_u64()` with `n: i64 = -4` returns `18446744073709551612`. [Verified at the pin: sample numbers.blood]

## Wrapping arithmetic

`@overflow(wrap)` on a function makes `+`, `-`, `*`, and unary `-` wrap. It also masks shift counts. [Verified at the pin: guide perf, "Budgets and overflow"]

The sample marks `wrap_add` with `@overflow(wrap)`. The call `wrap_add(250u8, 10u8)` returns `4`. [Verified at the pin: sample numbers.blood]

## The sample

The sample is `samples/04-numbers-checked-arithmetic/numbers.blood`:

```blood
// Syntax source: skills/blood/examples/ints.blood at commit 427981f.
namespace numbers_demo

@overflow(wrap)
pub fn wrap_add(a: u8, b: u8) -> u8 {
    a + b
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let base: u8 = 250u8
    let wrapped: u8 = wrap_add(base, 10u8)
    let n: i64 = -4
    let converted: u64 = n.to_u64()
    let ratio: f64 = 1.5f64
    let product: f64 = ratio * 2.0
    std.sys.Stdio.write_out("wrapped=$wrapped\n")?
    std.sys.Stdio.write_out("converted=$converted\n")?
    std.sys.Stdio.write_out("product=$product\n")?
}
```

Run it:

```sh
$BLOOD run samples/04-numbers-checked-arithmetic/numbers.blood
```

## Samples

- `samples/04-numbers-checked-arithmetic/numbers.blood`, stdout from `$BLOOD run`:

  ```text
  wrapped=4
  converted=18446744073709551612
  product=3.0
  ```

- `./task verify` prints:

  ```text
  PASS samples/04-numbers-checked-arithmetic/numbers.blood exit=0
  ```

## Not run by this book

This book does not run a sample that traps. The arithmetic operators `+`, `-`, `*` and unary `-` trap on overflow with `integer_overflow`. Shift counts trap with `shift_out_of_bounds`. Division traps with `division_by_zero`. [Verified at the pin: guide traps, "Runtime traps"]

The default mode is `@overflow(trap)`. [Verified at the pin: guide perf, "Budgets and overflow"]

A built program exits 101 on a trap. [Verified at the pin: guide traps, "Runtime traps"]

A literal with no slot produces the refusal `untyped_literal`. Add an annotation or a suffix. [Verified at the pin: guide traps, "CLI and refusals"]

A float conversion stops at the type's limits, and NaN gives 0. [Verified at the pin: guide traps, "Runtime traps"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/04-numbers-checked-arithmetic/numbers.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/04-numbers-checked-arithmetic/numbers.blood`. Expected: the three lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
