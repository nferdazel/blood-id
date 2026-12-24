---
chapter: 01
title: What Blood Is
job: Explain what Blood is, what the pin means, and what this book does not cover.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review:
editorial_pass:
samples: []
glossary_added: []
---

# What Blood Is

## What this chapter is for

This chapter explains what Blood is, what the pin means, and what this book leaves out. Later chapters rely on these facts.

## What Blood is

Blood is a systems programming language. The project's README at commit `37743b7` says that Blood compiles to native code and WebAssembly (`README.md:17`). This book has not tested the WebAssembly target. Chapter 2 tests the native path. [Stated by the project: README.md at 37743b7]

The README also says that Blood "is early pre-alpha and will change a lot, with no backward compatibility before 1.0" (`README.md:14`). A release after `v0.0.21` can change any fact in this book. That is why the book is pinned to one release. [Stated by the project: README.md at 37743b7]

This book marks each claim in one of two ways. A claim is **verified at the pin** when we ran it with `v0.0.21`, or when the pinned source shows it. A claim is **stated by the project** when the README or the website says it, and this book has not tested it.

## The pin

This book uses one release: `v0.0.21`, from commit `37743b769c9addf5c6ed0357caede6d6e8979992`. The GitHub release record names that commit as its target. This fact is verified at the pin. [Verified at the pin: release record v0.0.21]

Every fact in this book holds at that pin. If a claim has not been checked at the pin, the book says so.

## An open question

The installed binary reports `blood 0.0.21 (#6a1e4800, store vintage #84dcf744)`. We could not match the hash `6a1e4800` to a commit in `anomalyco/blood`. GitHub returns no commit for that prefix. Until this is resolved, the book does not treat the hash as part of the pin. The version number `0.0.21` is the value the book relies on. [Open: hash not matched to a commit at the pin]

## What this book leaves out

This book does not cover releases after `v0.0.21`. It does not explain the compiler's internals. It also leaves out native and terminal UI, FFI and WebAssembly, concurrency, performance tooling, and `pkg/verify`.

The README also lists incremental checks, memory safety without a garbage collector, and structured concurrency (`README.md` at commit `37743b7`). This book has not tested those claims. They stay open until a sample proves them at the pin. [Stated by the project: README.md at 37743b7]

## Samples

This chapter has no samples.

## Checks

1. Run `~/.blood/bin/blood --version`. The output starts with `blood 0.0.21`.
2. Run `~/.blood/bin/blood --help`. The verb list includes `new`, `check`, `build`, `run`, and `test`.

## Chapter checklist

draft 2026-12-24
