---
chapter: 17
title: Files, Standard Input, and Exit Codes
job: Read and write files through `std.sys.Fs`, read arguments and environment, and return an exit status from `main`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/17-files-stdin-exit/files.blood"]
glossary_added: ["file system", "memory filesystem", "exit code", "standard input"]
---

# Files, Standard Input, and Exit Codes

## What this chapter is for

This chapter reads and writes files through `std.sys.Fs`, reads arguments and environment, and returns an exit status from `main`. Chapter 14 supplies `provide`, and chapter 16 supplies bytes.

## Files through std.sys.Fs

`std.sys.Fs` needs `{ std.sys.Fs }` and is in `Host`. `read_text(str)` returns `str` and fails `std.sys.IoError` and `Malformed`. `read(str)` returns `Vec<u8>`. `write(str, Vec<u8>)` writes bytes. [Verified at the pin: guide std, "std.sys.Fs"]

`std.sys.Fs` also has `exists(str)`, `list(str)`, `make_dir_all(str)`, `open(str, OpenHow)`, and `close(move fd)`. All of them fail `std.sys.IoError`. [Verified at the pin: guide std, "std.sys.Fs"]

`std.sys.write_text(path, text)` writes `str` text. [Verified at the pin: guide std, "std.sys.Fs"]

`std.sys.MemFs` is a test layer for `std.sys.Fs`. `provide { std.sys.MemFs }` gives in-memory files with no real file writes. [Verified at the pin: guide std, "std.sys.Fs"; Verified at the pin: skills/blood/examples/memfs.blood at 427981f]

The sample `main` uses `provide { std.sys.MemFs, std.sys.Env.Test }`. It writes `/note.txt`, reads bytes and text, and checks `exists`. The output is `exists=true bytes=5 text=hello args=0 mode=none`. [Verified at the pin: sample files.blood]

`main` leaves the provided layers out of its `needs`. The sample `main` declares only `needs { std.sys.Stdio }`. [Verified at the pin: guide effects, "Services and provide"; Verified at the pin: sample files.blood]

## Arguments and environment

`std.sys.Env` is in `Host`. `Env.var(str)` returns `Option<str>`, and `Env.arg(u64)` returns `Option<str>`. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

`std.os.args()` returns `Vec<str>` and needs `{ std.sys.Env }`. `std.os.env(str)` returns `str`, needs `{ std.sys.Env }`, and fails `NotFound`. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

The sample provides `std.sys.Env.Test`. `std.os.args()` returns an empty vector, and `Env.var("MODE") ?? "none"` returns `none`. The output includes `args=0 mode=none`. [Verified at the pin: sample files.blood]

## main and exit codes

`main` returns `()` or its `u8` exit status. An uncaught failure prints `blood failure:` and exits with code 1. Catch a failure to choose another exit code. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

The guide effects example declares `pub fn main() -> u8 needs { std.sys.Stdio }` and returns `0` or `1` from a `try` block. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

The sample follows that form. It returns `0` after the file reads. It catches `std.sys.IoError` with `1` and `std.Malformed` with `2`. [Verified at the pin: sample files.blood]

The sample returns `0`, and the verifier records exit code 0. [Verified at the pin: sample files.blood]

## Standard input left out

This chapter does not read standard input. `std.sys.Stdio.read_in(mut b)` returns 0 at end of input and fails `std.sys.IoError`. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

The upstream example `io.blood` reads all of standard input into a `std.bytes.Bytes` with repeated `read_in` calls. [Verified at the pin: skills/blood/examples/io.blood at 427981f]

The sample reads no standard input. [Verified at the pin: sample files.blood]

## The sample

The sample is `samples/17-files-stdin-exit/files.blood`:

```blood
// Syntax source: docs/guide/effects.md and skills/blood/examples/memfs.blood at commit 427981f, and blood guide std (served by the pinned binary).
namespace files_demo

pub fn main() -> u8 needs { std.sys.Stdio } {
    provide { std.sys.MemFs, std.sys.Env.Test } {
        try {
            std.sys.Fs.write("/note.txt", b"hello")?
            let bytes = std.sys.Fs.read("/note.txt")?
            let text = std.sys.Fs.read_text("/note.txt")?
            let exists = std.sys.Fs.exists("/note.txt")?
            let args = std.os.args()
            let mode = std.sys.Env.var("MODE") ?? "none"
            let line = "exists=$exists bytes=${bytes.len()} text=$text args=${args.len()} mode=$mode\n"
            std.sys.Stdio.write_out(line)?
            0
        } catch {
            std.sys.IoError { .. } => 1,
            std.Malformed { .. } => 2,
        }
    }
}
```

Run it:

```sh
$BLOOD run samples/17-files-stdin-exit/files.blood
```

The sample uses no stdin, no network, and no real file. [Verified at the pin: sample files.blood]

## Samples

- `samples/17-files-stdin-exit/files.blood`, stdout from `$BLOOD run`:

  ```text
  exists=true bytes=5 text=hello args=0 mode=none
  ```

- `./task verify` prints:

  ```text
  PASS samples/17-files-stdin-exit/files.blood exit=0
  ```

The verifier script `tools/verify-samples.sh` has two limits for this chapter. A non-zero exit from `main` makes `tools/verify-samples.sh` report `FAIL`. A standard input read can block, because `tools/verify-samples.sh` does not redirect standard input.

The sample uses `provide { std.sys.MemFs }`, reads no standard input, and returns 0. [Verified at the pin: sample files.blood]

## Not run by this book

A non-zero exit from `main` is taught from the effects card only. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

This book does not run a sample that returns a non-zero exit status, because `tools/verify-samples.sh` treats a non-zero exit as `FAIL`.

`Env.arg(u64)` and `std.os.env(str)` are not in the sample. This book does not run a sample with them. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/17-files-stdin-exit/files.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/17-files-stdin-exit/files.blood`. Expected stdout: `exists=true bytes=5 text=hello args=0 mode=none`, and exit code 0.

## Chapter checklist

draft 2026-12-24
