---
chapter: 13
title: Failures as Values
job: Declare failures with `fails`, raise them with `fail`, and handle them with `?`, `??`, and `try`/`catch`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/13-failures-as-values/failures.blood"]
glossary_added: ["failure", "fails", "try/catch"]
---

# Failures as Values

## What this chapter is for

This chapter declares failures with `fails`, raises them with `fail`, and handles them with `?`, `??`, and `try`/`catch`. Chapter 9 supplies functions.

## Declaring and raising failures

A function lists its failure types in a `fails { .. }` clause. [Verified at the pin: guide effects, "Signatures"]

An error type must be a struct or enum that satisfies `Discard`. A different type is refused with `invalid_error_type`. [Verified at the pin: guide effects, "Signatures"]

The sample struct `TooBig` derives `Copy` and `Show`. The function `checked` returns `n` at or below 100, and raises `TooBig { n }` above 100. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

The sample prints `ok=50` for `checked(50) ?? 0`. [Verified at the pin: sample failures.blood]

## Propagating, defaults, and handling

`?` propagates a failure to the caller, and `??` supplies a default value. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

The sample function `propagate` uses `checked(x)?`. The call `propagate(30) ?? 0` prints `kept=30`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

`try { .. } catch { .. }` handles a failure. Name the variant of an enum error in the catch arm. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

The sample function `defaulted` catches `TooBig { .. }` with value 100 and adds `checked(x) ?? 100`. The call `defaulted(200)` prints `handled=200`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

The form `try f()` turns one failure type into a `Result<T, E>`. The sample function `as_result` returns `try checked(x)`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

## Option and Result

`Option<T>` has `.Some(v)` and `.None`, with `.is_some()` and `.is_none()`. `Result<T, E>` has `.is_ok()` and `.is_err()`. [Verified at the pin: guide std, "Option<T> & Result<T,E>"]

The sample function `maybe` returns `.Some(n)` for a positive `n` and `.None` otherwise. [Verified at the pin: sample failures.blood]

The sample prints `is_err=true is_some=true` for `as_result(200)` and `maybe(7)`. [Verified at the pin: sample failures.blood]

`.unwrap_or(fb)` supplies a default value, and `??` defaults a failure or `.None`. [Verified at the pin: guide std, "Option<T> & Result<T,E>"; Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

The sample prints `maybe=7 default=9` for `o.unwrap_or(0)` and `none ?? 9`. [Verified at the pin: sample failures.blood]

## The sample

The sample is `samples/13-failures-as-values/failures.blood`:

```blood
// Syntax source: docs/guide/effects.md namespace docs.guide.effects at commit 427981f, and blood guide std (served by the pinned binary).
namespace failures_demo

@derive(Copy, Show) struct TooBig { n: u64 }

pub fn checked(n: u64) -> u64 fails { TooBig } {
    if n > 100 { fail TooBig { n } } else { n }
}

pub fn defaulted(x: u64) -> u64 {
    let a = try { checked(x)? } catch { TooBig { .. } => 100 }
    a + (checked(x) ?? 100)
}

pub fn propagate(x: u64) -> u64 fails { TooBig } {
    let v = checked(x)?
    v
}

pub fn as_result(x: u64) -> Result<u64, TooBig> {
    try checked(x)
}

pub fn maybe(n: u64) -> Option<u64> {
    if n > 0 { .Some(n) } else { .None }
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let ok = checked(50) ?? 0
    let handled = defaulted(200)
    let kept = propagate(30) ?? 0
    let r = as_result(200)
    let o = maybe(7)
    let none: Option<u64> = .None
    std.sys.Stdio.write_out("ok=$ok\n")?
    std.sys.Stdio.write_out("handled=$handled kept=$kept\n")?
    std.sys.Stdio.write_out("is_err=${r.is_err()} is_some=${o.is_some()}\n")?
    std.sys.Stdio.write_out("maybe=${o.unwrap_or(0)} default=${none ?? 9}\n")?
}
```

The sample catches every failure it raises, so `main` exits 0. [Verified at the pin: sample failures.blood]

Run it:

```sh
$BLOOD run samples/13-failures-as-values/failures.blood
```

## Samples

- `samples/13-failures-as-values/failures.blood`, stdout from `$BLOOD run`:

  ```text
  ok=50
  handled=200 kept=30
  is_err=true is_some=true
  maybe=7 default=9
  ```

- `./task verify` prints:

  ```text
  PASS samples/13-failures-as-values/failures.blood exit=0
  ```

## Not run by this book

An uncaught failure prints `blood failure:` and exits 1. The sample catches every failure, so this book does not show that run. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/13-failures-as-values/failures.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/13-failures-as-values/failures.blood`. Expected: the four lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
