---
chapter: 18
title: Packages and the Project Commands
job: Create a package with `blood new`, read `package.blood`, and run `blood check`, `blood build`, and `blood run` on it.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: planned
tech_review:
editorial_pass:
samples: []
glossary_added: []
---

# Packages and the Project Commands

## What this chapter is for

This chapter covers a Blood package and the project commands that operate on it. Chapter 17 runs one file. This chapter has no sample, because the verifier for this book runs single files only. Every claim about the project commands is under "Not run by this book".

## Packages and workspaces

Blood uses packages. One `package.blood` file describes one package, and a `workspace.blood` file groups members. [Verified at the pin: guide packages, "Packages and First-Party Libraries"]

A workspace member pattern such as `pkg/*` covers one level. A pattern such as `pkg/**` covers all levels below it. [Verified at the pin: guide packages, "Workspace and tests"]

## Read the manifest `package.blood`

The manifest is the file `package.blood`. The `Package` form has fields such as `name`, `entry`, `deps`, `test_deps`, and `grants`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

Only `name` is required. A name holds up to 128 ASCII letters, digits, `_`, `-`, and `.`, such as `app` or `ui.app`. Each part between dots starts with a letter or `_`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

## Project commands

The project commands are `blood new`, `blood check`, `blood build`, and `blood run`. This chapter runs none of them, and their behavior is under "Not run by this book".

## Samples

This chapter has no sample yet.

## Not run by this book

Start a project with `blood new [PATH]`. The flags are `--lib` and `--workspace`. [Verified at the pin: guide packages, "Workspace and tests"]

The `entry` field in `package.blood` names the item that `blood run` starts, for example `app.main`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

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

1. From the repository root, run `./task verify`. Expected: `SUMMARY 17/17 passed, 0 failed`, exit code 0.
2. Run `./task check`. Expected: exit code 0, and both editions render.

## Chapter checklist

draft 2026-12-24
