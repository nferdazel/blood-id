---
chapter: 12
title: Linear Values and defer
job: Consume a `linear` value exactly once, and release resources on every exit with `defer` and on failure with `errdefer`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/12-linear-defer/cleanup.blood"]
glossary_added: ["linear", "defer", "errdefer"]
---

# Linear Values and defer

## What this chapter is for

This chapter consumes a `linear` value exactly once. It also releases resources with `defer` on every exit, and with `errdefer` only on failure. Chapter 11 supplies views and slices.

## Linear values

A `linear` value is consumed once. A missing consumption is refused with `linear_not_consumed`. [Verified at the pin: guide ownership, "Linear types"]

The ownership card lists `std.os.Fd` as a linear type, with `DirFd`, `Task<T, E>`, and `kv.KvDb`. [Verified at the pin: guide ownership, "Linear types"]

The sample function `write_note` opens a `std.os.Fd` under `std.sys.MemFs`. It consumes the descriptor once with `defer std.sys.Fs.close_quiet(move fd)`. [Verified at the pin: sample cleanup.blood]

The sample reads `/note.txt` under `std.sys.MemFs` and prints `note=cleanup`. [Verified at the pin: sample cleanup.blood]

## defer and errdefer

A `defer action` runs in reverse order on fallthrough, `return`, `?`, `fail`, `break`, and `continue`. Traps skip `defer` actions. [Verified at the pin: guide effects, "defer and errdefer"]

The sample function `logged` registers two `defer` actions, `log.push(1)` and `log.push(2)`. The `main` function prints their order as `log=2 1`. [Verified at the pin: guide effects, "defer and errdefer"; Verified at the pin: sample cleanup.blood]

An `errdefer action` runs only on failure, and it cannot fail. [Verified at the pin: guide effects, "defer and errdefer"]

The sample function `logged` also declares `errdefer log.push(3)`. The sample calls `logged(mut log, false)`, so the failure path does not run. [Verified at the pin: sample cleanup.blood]

## The sample

The sample is `samples/12-linear-defer/cleanup.blood`:

```blood
// Syntax source: docs/guide/ownership.md, docs/guide/effects.md, and skills/blood/examples/defer.blood at commit 427981f.
namespace linear_defer_demo

/// `defer` actions run in reverse order on a normal exit.
pub fn logged(mut log: Vec<u64>, should_fail: bool) fails { std.NotFound } {
    defer log.push(1)
    defer log.push(2)
    errdefer log.push(3)
    if should_fail { fail std.NotFound {} }
}

/// A `std.os.Fd` is `linear`. `close_quiet` consumes it once.
fn write_note(path: str, text: str) needs { std.sys.Fs } fails { std.sys.IoError } {
    let fd: std.os.Fd = std.sys.Fs.open(path, std.sys.OpenHow.Truncate)?
    defer std.sys.Fs.close_quiet(move fd)
    std.sys.Fs.write_all(fd, text)?
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError, std.Malformed, std.NotFound } {
    let log: Vec<u64> = []
    logged(mut log, false)?
    provide { std.sys.MemFs } {
        write_note("/note.txt", "cleanup")?
        std.sys.Stdio.write_out("note=${std.sys.Fs.read_text("/note.txt")?}\n")?
    }
    std.sys.Stdio.write_out("log=${log[0]} ${log[1]}\n")?
}
```

The sample uses no `test` block. [Verified at the pin: sample cleanup.blood]

Run it:

```sh
$BLOOD run samples/12-linear-defer/cleanup.blood
```

## Samples

- `samples/12-linear-defer/cleanup.blood`, stdout from `$BLOOD run`:

  ```text
  note=cleanup
  log=2 1
  ```

- `./task verify` prints:

  ```text
  PASS samples/12-linear-defer/cleanup.blood exit=0
  ```

The sample calls `logged` with `should_fail` false. The `errdefer` action does not run in this sample run. [Verified at the pin: sample cleanup.blood]

## Not run by this book

`linear_not_consumed` is the refusal for a `linear` value that is not consumed. [Verified at the pin: guide ownership, "Linear types"]

`jump_out_of_defer` is the refusal for a jump out of a `defer` action, including a `?` early return. [Verified at the pin: guide effects, "defer and errdefer"]

`errdefer` runs on failure. The sample does not take a failure path, so this book does not show that run. [Verified at the pin: guide effects, "defer and errdefer"]

The upstream file `defer.blood` proves its claims in `test` blocks. The book verifier runs `blood run` and does not run `test` blocks. [Verified at the pin: skills/blood/examples/defer.blood at 427981f]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/12-linear-defer/cleanup.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/12-linear-defer/cleanup.blood`. Expected: the two lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
