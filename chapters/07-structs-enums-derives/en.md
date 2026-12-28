---
chapter: 07
title: Structs, Enums, and Derives
job: Model data with structs that carry field defaults and enums that carry payloads, and get `Copy` and `Eq` from `@derive`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/07-structs-enums-derives/shapes.blood"]
glossary_added: ["derive", "refined type"]
---

# Structs, Enums, and Derives

## What this chapter is for

This chapter models data with structs and enums. It gets `Copy` and `Eq` from `@derive` and checks a refined type. Chapter 6 supplies `match` expressions.

## Structs with defaults

A struct field may have a default value. The form `Point { x: 3 }` leaves `y` at its default `0`. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Types & ownership"]

The shorthand `Row { next, n: 0 }` takes `next` from a local binding. The form `Row { n: 6, ..old }` takes the other fields from `old`. [Verified at the pin: guide language, "Types & ownership"]

## Enums with payloads

An enum variant may carry fields. Write `.Line { a: 2, b: 5 }` where the type is known, or `Shape.Line { a: 2, b: 5 }`. [Verified at the pin: guide language, "Types & ownership"]

A variant with no payload is a unit variant, such as `.Dot`. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Types & ownership"]

## Derives

`@derive(Copy, Eq)` gives a struct or enum the `Copy` and `Eq` traits. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Definitions & visibility"]

The `==` and `!=` operators use `Eq`. In the sample, `same` is `true` for two equal `Point` values. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Generics & traits"]

The sample compares `shape != Shape.Dot` and gets `true`. [Verified at the pin: sample shapes.blood]

## Refined types

A refined type states a condition with `where`. `type Percent = u64 where self <= 100` traps on violation. [Verified at the pin: guide language, "Types & ownership"]

`Percent.check(n)` returns an `Option`. [Verified at the pin: guide language, "Types & ownership"; Verified at the pin: sample shapes.blood]

In the sample, `Percent.check(42)` gives `.Some(42)`, and `value` is `42`. [Verified at the pin: sample shapes.blood]

## Which states are possible?

The style card asks "Which states are possible?". [Verified at the pin: guide style, "Which states are possible?"]

A struct with `pub open: bool` and `pub locked: bool` can be open and locked at once. An enum with `Open`, `Closed`, and `Locked` variants cannot. [Verified at the pin: guide style, "Which states are possible?"]

## The sample

The sample is `samples/07-structs-enums-derives/shapes.blood`.

```blood
// Syntax source: docs/guide/language.md and skills/blood/examples/tour.blood at commit 427981f.
namespace shapes_demo

@derive(Copy, Eq)
pub struct Point { x: i64, y: i64 = 0 }

@derive(Copy, Eq)
pub enum Shape {
    Dot,
    Line { a: u64, b: u64 },
}

type Percent = u64 where self <= 100

pub fn to_u64(p: Percent) -> u64 { p }

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let p = Point { x: 3 }
    let q = Point { x: 3, y: 0 }
    let same = p == q
    let shape: Shape = .Line { a: 2, b: 5 }
    let is_line = shape != Shape.Dot
    let raw: u64 = 42
    let checked = Percent.check(raw)
    let value = match checked { .Some(v) => to_u64(v), .None => 0 }
    std.sys.Stdio.write_out("same=$same\n")?
    std.sys.Stdio.write_out("is_line=$is_line\n")?
    std.sys.Stdio.write_out("value=$value\n")?
}
```

Run it:

```sh
$BLOOD run samples/07-structs-enums-derives/shapes.blood
```

## Samples

- `samples/07-structs-enums-derives/shapes.blood`, stdout from `$BLOOD run`:

  ```text
  same=true
  is_line=true
  value=42
  ```

- `./task verify` prints:

  ```text
  PASS samples/07-structs-enums-derives/shapes.blood exit=0
  ```

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/07-structs-enums-derives/shapes.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/07-structs-enums-derives/shapes.blood`. Expected: the three lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
