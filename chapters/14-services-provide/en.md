---
chapter: 14
title: Services and provide
job: Declare the services a function uses with `needs`, and wire them at the root with `provide`.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review:
editorial_pass:
samples: ["samples/14-services-provide/services.blood"]
glossary_added: ["service", "needs", "provide", "layer"]
---

# Services and provide

## What this chapter is for

This chapter declares the services a function uses with `needs`, and wires them at the root with `provide`. Chapter 13 supplies failures.

## Services in signatures

A `needs { .. }` clause lists the services or bundles that a function body uses. It cannot name a layer, value, or function (`effect_kind_mismatch`). [Verified at the pin: guide effects, "Signatures"]

A function signature puts the return type first, then `needs { S }` and `fails { E }`. [Verified at the pin: guide effects, "Signatures"]

The sample function `stamp` has the signature `-> u64 needs { std.sys.Clock }` and calls `std.sys.Clock.now()`. [Verified at the pin: sample services.blood]

## Provide at the root

A root, such as `main` or a `test` block, wires a layer with `provide { L } { .. }`. `main` leaves what it provides out of its own `needs`. [Verified at the pin: guide effects, "Services and provide"]

Law 4 of the overview puts the root `provide { std.sys.Host } { .. }` at the top. `std.os.Libc` is separate. [Verified at the pin: guide overview, "5 core laws"]

The upstream file `memfs.blood` places `provide { std.sys.MemFs }` and other test layers inside `test` blocks. [Verified at the pin: skills/blood/examples/memfs.blood at 37743b7]

The sample `main` writes `provide { std.sys.Clock.Fixed } { .. }` and calls `stamp()`. It prints `now=0`. [Verified at the pin: guide effects, "Services and provide"; Verified at the pin: sample services.blood]

The upstream guide example asserts that `std.sys.Clock.now()` is 0 under `std.sys.Clock.Fixed`. [Verified at the pin: docs/guide/examples.blood at 37743b7]

## The sample

The sample is `samples/14-services-provide/services.blood`:

```blood
// Syntax source: docs/guide/effects.md and docs/guide/overview.md at commit 37743b7.
namespace services_demo

/// `stamp` declares the `std.sys.Clock` service in its signature.
pub fn stamp() -> u64 needs { std.sys.Clock } {
    std.sys.Clock.now()
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    provide { std.sys.Clock.Fixed } {
        std.sys.Stdio.write_out("now=${stamp()}\n")?
    }
}
```

The sample uses no real clock, file, or network. [Verified at the pin: sample services.blood]

Run it:

```sh
$BLOOD run samples/14-services-provide/services.blood
```

## Samples

- `samples/14-services-provide/services.blood`, stdout from `$BLOOD run`:

  ```text
  now=0
  ```

- `./task verify` prints:

  ```text
  PASS samples/14-services-provide/services.blood exit=0
  ```

The sample runs `provide { std.sys.Clock.Fixed }` from `main`. In this run, `main` accepts the call and exits 0. [Verified at the pin: sample services.blood]

## Not run by this book

`service_wiring` is the refusal for a `provide` capability that a function cannot hold, or for a missing provider. `missing_provider` is the refusal for a layer that needs an unprovided service. [Verified at the pin: guide effects, "Diagnostic codes"]

The effects card names `main` as a root. It marks `provide { std.sys.Host }` as roots-only. The pinned examples use `provide { std.sys.Clock.Fixed }` only inside a `test` block. No pinned example provides `std.sys.Clock.Fixed` from `main`. [Verified at the pin: guide effects, "Services and provide"; Verified at the pin: docs/guide/examples.blood at 37743b7; Verified at the pin: run in this batch, grep -rn "Clock.Fixed" over the upstream examples and guide at 37743b7; Verified at the pin: sample services.blood]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/14-services-provide/services.blood` and `SUMMARY 13/13 passed, 0 failed`, exit code 0.
2. Run `$BLOOD run samples/14-services-provide/services.blood`. Expected: `now=0` and exit code 0.

## Chapter checklist

draft 2026-12-24
