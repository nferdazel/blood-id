---
chapter: D
title: Glossary
job: Define the words this book uses with a fixed meaning, and name the chapter where each term first appears.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: []
glossary_added: []
---

# Glossary

## What this appendix lists

This appendix defines eight terms that the chapters use with a fixed meaning. Each entry gives one definition, the chapter where the term first appears, and the guide card that confirms the definition.

## Terms

- **view**: A read-only borrow. `view str` and `[T]` borrow storage; a plain `str` owns, and `-> view str` lends. First appears in chapter 10. [Verified at the pin: guide ownership, "Words"]
- **holder**: A value that holds a view, such as a local, a `view T` field, or a `Vec<view T>`. The loan ends at the holder's last use. First appears in chapter 10. [Verified at the pin: guide ownership, "Words"]
- **linear**: A value that must be released once, such as `std.os.Fd`, `DirFd`, `Task<T, E>`, `kv.KvDb`, or `Shared<T>`. First appears in chapter 12. [Verified at the pin: guide ownership, "Linear types"]
- **service**: A capability that a function body uses, named in `needs { S }`. A `needs` clause cannot name a layer, value, or function. First appears in chapter 14. [Verified at the pin: guide effects, "Signatures"]
- **layer**: An implementation of a service that a root wires with `provide { L }`. A layer takes `view` or `move` state. First appears in chapter 14. [Verified at the pin: guide effects, "Services and provide"]
- **provide**: A root block that wires layers, written `provide { L } { .. }`. A root leaves what it provides out of its own `needs`. First appears in chapter 12. [Verified at the pin: guide effects, "Services and provide"]
- **trap**: A runtime failure of a built program. A built program exits 101 on a trap. First appears in chapter 4. [Verified at the pin: guide traps, "Runtime traps"]
- **refusal**: A compile-time rejection that reports a code. `blood --json check` prints `{ ok, diagnostics }`. First appears in chapter 3. [Verified at the pin: guide traps, "CLI and refusals"]

## Samples

This appendix has no sample.

## Checks

1. From the repository root, run `./task gate`. Expected: exit code 0.
2. Run `$BLOOD guide ownership`. Expected: the output includes the `Words` section.

## Chapter checklist

draft 2026-12-24
