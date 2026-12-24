---
chapter: 18
title: Packages and the Project Commands
job: Create a package with `blood new`, read `package.blood`, and run `blood check`, `blood build`, and `blood run` on it.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: ["samples/18-packages-project-commands/hello_pkg"]
glossary_added: []
---

# Packages and the Project Commands

## What this chapter is for

This chapter covers a Blood package and the project commands that operate on it. Chapter 17 runs one file. The chapter sample is a package with `package.blood` and `src/hello_pkg.blood`.

## Packages and workspaces

Blood uses packages. One `package.blood` file describes one package, and a `workspace.blood` file groups members. [Verified at the pin: guide packages, "Packages and First-Party Libraries"]

A workspace member pattern such as `pkg/*` covers one level. A pattern such as `pkg/**` covers all levels below it. [Verified at the pin: guide packages, "Workspace and tests"]

## Read the manifest `package.blood`

The manifest is the file `package.blood`. The `Package` form has fields such as `name`, `entry`, `deps`, `test_deps`, and `grants`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

Only `name` is required. A name holds up to 128 ASCII letters, digits, `_`, `-`, and `.`, such as `app` or `ui.app`. Each part between dots starts with a letter or `_`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

The sample `package.blood` sets `name: "hello_pkg"` and `entry: "hello_pkg.main"`. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

The `entry` field in `package.blood` names the item that `blood run` starts, for example `app.main`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

In the sample run, `entry: "hello_pkg.main"` starts `pub fn main()`. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

## Project commands

On the sample package, `blood check` exits 0. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

On the sample package, `blood test` exits 0 and runs one test block. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

On the sample package, `blood run` starts the entry and exits 0. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

The sample runs `blood check`, `blood test`, and `blood run` only. `blood new` and `blood build` stay under "Not run by this book".

## Samples

The sample is the package `samples/18-packages-project-commands/hello_pkg`:

```blood
// package.blood
Package {
    name: "hello_pkg"
    entry: "hello_pkg.main"
}
```

```blood
// src/hello_pkg.blood
// Syntax source: docs/guide/packages.md, docs/guide/testing.md, and skills/blood/examples/hello.blood at commit 37743b7.
namespace hello_pkg

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from hello_pkg\n")?
}

test "adds" { assert 1u64 + 1u64 == 2u64 }
```

From the package root, `$BLOOD check`, `$BLOOD test`, and `$BLOOD run` each exit 0. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

- `$BLOOD run`, stdout:

  ```text
  hello from hello_pkg
  ```

- `./task verify` prints:

  ```text
  PASS samples/18-packages-project-commands/hello_pkg check exit=0
  PASS samples/18-packages-project-commands/hello_pkg test exit=0
  PASS samples/18-packages-project-commands/hello_pkg run exit=0
  ```

## Not run by this book

Start a project with `blood new [PATH]`. The flags are `--lib` and `--workspace`. [Verified at the pin: guide packages, "Workspace and tests"]

A project runs `blood check`, then `blood test`, then `blood build app.main -o ./demo`. `blood build` needs Clang 16 or newer. [Verified at the pin: guide packages, "Workspace and tests"]

`blood --json check` prints `{ ok, diagnostics }`. Outside a `package.blood` or `workspace.blood` tree, `check`, `test`, and `build` exit 2 with `no_project`. [Verified at the pin: guide traps, "CLI and refusals"]

`--frozen` needs an accepted head. Run `blood check` first. [Verified at the pin: guide traps, "CLI and refusals"]

A dependency source is `.Blood`, `.Path { path: "../shared" }`, or `.Git`. Without a source, a workspace member is found by name. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`caps` limits the capabilities a package uses, such as `.Fs`, `.Net`, or `.Clock`. An empty list allows none. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`workspace.blood` has a required `members` list. The optional fields are `grants`, `toolchain`, and `default`. [Verified at the pin: guide packages, "Workspace and tests"]

`toolchain: "X.Y.Z"` pins the compiler. It goes in `workspace.blood`, or in `package.blood` when there is no workspace. [Verified at the pin: guide packages, "Compiler version"]

`blood` looks in the current folder and the folders above for a toolchain pin. It switches to that version before it loads the project, and downloads the version if it is missing. [Verified at the pin: guide packages, "Compiler version"]

Test files use a sibling name such as `foo_tests.blood`, `*_spec.blood`, or `tests.blood`. Inline `test` blocks also work. Without `batches`, test files go in their own batch that builds skip. [Verified at the pin: guide packages, "Workspace and tests"]

## Checks

1. From the repository root, run `./task verify`. Expected: a final `SUMMARY` line that ends in `0 failed`, exit code 0.
2. Run `./task check`. Expected: exit code 0, and both editions render.

## Chapter checklist

draft 2026-12-24
