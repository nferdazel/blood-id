---
chapter: 02
title: The Pinned Toolchain
job: Install the pinned Blood toolchain, and show how ./task verify proves the samples.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/02-pinned-toolchain/hello.blood"]
glossary_added: []
---

# The Pinned Toolchain

## What this chapter is for

This chapter installs the pinned Blood toolchain and runs one sample. It also shows how `./task verify` checks every sample. Run this chapter once. Later chapters assume that `./task verify` prints `SUMMARY n/n passed, 0 failed`.

## Install the pinned toolchain

Run these commands. The installer comes from commit `427981f`, not from the `HEAD` branch, which can change. [Verified at the pin: tools/install/install.sh at 427981f]

```sh
curl -fsSL -o /tmp/blood-install.sh https://raw.githubusercontent.com/anomalyco/blood/427981f4d5a53da52eaa1f70b75170bd23c2de46/tools/install/install.sh
sh /tmp/blood-install.sh --version 0.0.25
~/.blood/bin/blood --version
```

The installer writes the toolchain under `~/.blood`. It does not edit your shell profile. It prints a `PATH` line. Add that line yourself if you want to type `blood` without the full path. [Verified at the pin: tools/install/install.sh at 427981f]

The last command prints the version line. The first part is `blood 0.0.25`. The text in parentheses is the store vintage. Chapter 1 covers the missing build hash. [Verified at the pin: run in this batch, $BLOOD --version]

```text
blood 0.0.25 (store vintage #e480e909)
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
// Syntax source: skills/blood/examples/hello.blood at commit 427981f.
namespace hello

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from Blood 0.0.25\n")?
}
```

The upstream example at commit `427981f` also defines a `greet` function and a `test` block. This sample leaves both out. It keeps the syntax of `main` and prints one fixed line. [Verified at the pin: skills/blood/examples/hello.blood at 427981f]

Run it:

```sh
~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood
```

The output is:

```text
hello from Blood 0.0.25
```

## How `./task verify` checks the samples

The script `tools/verify-samples.sh` does the checks in four steps:

1. It runs `$BLOOD_HOME/bin/blood --version`. If the binary is missing, or the version does not contain `0.0.25`, it exits with code 2.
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

1. Run `~/.blood/bin/blood --version`. The output starts with `blood 0.0.25`. A different version is not the pin.
2. From the root of this repository, run `./task verify`. Expected: `PASS` for `samples/02-pinned-toolchain/hello.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
3. Run `~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood`. Expected output: `hello from Blood 0.0.25`, and exit code 0.

## Chapter checklist

draft 2026-12-24
