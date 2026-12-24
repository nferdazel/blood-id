---
chapter: 02
title: The Pinned Toolchain
job: Install the pinned Blood toolchain, and show how ./task verify proves the samples.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: ["samples/02-pinned-toolchain/hello.blood"]
glossary_added: []
---

# The Pinned Toolchain

## What this chapter is for

This chapter installs the pinned Blood toolchain and runs one sample. It also shows how `./task verify` checks every sample. Run this chapter once. Later chapters assume that `./task verify` prints `SUMMARY n/n passed, 0 failed`.

## Install the pinned toolchain

Run these commands. The installer comes from commit `37743b7`, not from the `HEAD` branch, which can change. [Verified at the pin: tools/install/install.sh at 37743b7]

```sh
curl -fsSL -o /tmp/blood-install.sh https://raw.githubusercontent.com/anomalyco/blood/37743b769c9addf5c6ed0357caede6d6e8979992/tools/install/install.sh
sh /tmp/blood-install.sh --version 0.0.21
~/.blood/bin/blood --version
```

The installer writes the toolchain under `~/.blood`. It does not edit your shell profile. It prints a `PATH` line. Add that line yourself if you want to type `blood` without the full path. [Verified at the pin: tools/install/install.sh at 37743b7]

The last command prints the version line. The first part is `blood 0.0.21`. The hash in parentheses is an open question, explained in chapter 1. [Verified at the pin: run in this batch, $BLOOD --version]

```text
blood 0.0.21 (#6a1e4800, store vintage #84dcf744)
```

## Set the toolchain path

Set `BLOOD_HOME` when the toolchain is not in `~/.blood`. `./task verify` reads `$BLOOD_HOME/bin/blood`. When `BLOOD_HOME` is unset, it uses `~/.blood`.

## The commands this book uses

`blood --help` lists the verbs. This book uses five of them: [Verified at the pin: run in this batch, $BLOOD --help]

| Action | Command |
| --- | --- |
| Create a package | `blood new [PATH]` |
| Check a package or path | `blood check [PATH\|SYM...]` |
| Build an entry | `blood build [ENTRY]` |
| Run an entry or a script | `blood run [ENTRY \| FILE.blood]` |
| Run the tests | `blood test [TARGET...]` |

The package command is `blood new`. The help output has no `create` command. [Verified at the pin: run in this batch, $BLOOD --help]

`blood guide language` says that each `.blood` file belongs to one package. This book uses the `.blood` extension for every sample. [Verified at the pin: guide language, "Blood Language"]

## The sample

The sample is `samples/02-pinned-toolchain/hello.blood`:

```blood
// Syntax source: skills/blood/examples/hello.blood at commit 37743b7.
namespace hello

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from Blood 0.0.21\n")?
}
```

The upstream example at commit `37743b7` also defines a `greet` function and a `test` block. This sample leaves both out. It keeps the syntax of `main` and prints one fixed line. [Verified at the pin: skills/blood/examples/hello.blood at 37743b7]

Run it:

```sh
~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood
```

The output is:

```text
hello from Blood 0.0.21
```

## How `./task verify` checks the samples

The script `tools/verify-samples.sh` does the checks in four steps:

1. It runs `$BLOOD_HOME/bin/blood --version`. If the binary is missing, or the version does not contain `0.0.21`, it exits with code 2.
2. It finds every file under `samples/*/`. If no sample file exists, it exits with code 1, so an empty run never passes.
3. It runs each file with `blood run`. It prints `PASS <path> exit=0` or `FAIL <path> exit=<n>`.
4. It prints `SUMMARY <passed>/<total> passed, <failed> failed`.

For each `package.blood` at depth 3, the script runs `blood check`, `blood test`, and `blood run` in the package root. Each step is one line in the summary.

The script checks the exit code only. It does not compare the printed text. A sample that must print exact output needs a separate check.

On a correct setup, the output is an excerpt of the full output:

```text
PASS samples/02-pinned-toolchain/hello.blood exit=0
SUMMARY 23/23 passed, 0 failed
```

## Samples

- `samples/02-pinned-toolchain/hello.blood`, verified by `tools/verify-samples.sh`:

  ```text
  PASS samples/02-pinned-toolchain/hello.blood exit=0
  ```

## Checks

1. Run `~/.blood/bin/blood --version`. The output starts with `blood 0.0.21`. A different version is not the pin.
2. From the root of this repository, run `./task verify`. Expected: `PASS` for `samples/02-pinned-toolchain/hello.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
3. Run `~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood`. Expected output: `hello from Blood 0.0.21`, and exit code 0.

## Chapter checklist

draft 2026-12-24
