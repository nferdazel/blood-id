---
chapter: 01
title: What Blood Is
job: Explain what Blood is, what the pin means, and what this book does not cover.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: planned
tech_review:
editorial_pass:
samples: []
glossary_added: []
---

# What Blood Is

## What this chapter is for

This chapter explains what Blood is, what the pin means, and what this book leaves out. Later chapters rely on these facts.

## What Blood is

Blood is a systems programming language. The project's README at commit `427981f` says that Blood compiles to native code and WebAssembly (`README.md:23`). This book has not tested the WebAssembly target. Chapter 2 tests the native path. [Stated by the project: README.md at 427981f]

The README also says that Blood "is early pre-alpha and will change a lot, with no backward compatibility before 1.0" (`README.md:20`). A release after `v0.0.25` can change any fact in this book. That is why the book is pinned to one release. [Stated by the project: README.md at 427981f]

This book marks each claim in one of two ways. A claim is **verified at the pin** when we ran it with `v0.0.25`, or when the pinned source shows it. A claim is **stated by the project** when the README or the website says it, and this book has not tested it.

## The pin

This book uses one release: `v0.0.25`, from commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. In the source clone, the tag `v0.0.25` points at that commit. [Verified at the pin: git tag --points-at 427981f]

Every fact in this book holds at that pin. If a claim has not been checked at the pin, the book says so.

## An open question

The installed binary reports `blood 0.0.25 (store vintage #e480e909)`. It prints no build hash. `blood --json --version` shows the reason: its `compiler` field is an empty string. [Verified at the pin: run in this batch, $BLOOD --version and $BLOOD --json --version]

The source explains the empty field. The version command reads the embedded stage-id record. It leaves out the compiler hash when that record is absent or invalid. [Verified at the pin: compiler/drive/cli.blood, render_version, at 427981f]

The pin is the release tag and its commit, not a build hash. This book does not say why the record is absent in this binary. [Open: the build that produced the installed binary was not inspected]

## What this book leaves out

This book does not cover releases after `v0.0.25`. It does not explain the compiler's internals. It also leaves out native and terminal UI, FFI and WebAssembly, concurrency, performance tooling, and `pkg/verify`.

The README also lists incremental checks, memory safety without a garbage collector, and structured concurrency (`README.md` at commit `427981f`). This book has not tested those claims. They stay open until a sample proves them at the pin. [Stated by the project: README.md at 427981f]

## Samples

This chapter has no samples.

## Checks

1. Run `~/.blood/bin/blood --version`. The output starts with `blood 0.0.25`.
2. Run `~/.blood/bin/blood --help`. The verb list includes `new`, `check`, `build`, `run`, and `test`.

## Chapter checklist

draft 2026-12-24
