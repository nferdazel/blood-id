---
chapter: 03
title: Files, Namespaces, and Names
job: Place code in a `namespace`, reach other items by dot path without imports, and declare mutable `let` bindings.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: ["samples/03-files-namespaces-names/names.blood"]
glossary_added: ["namespace", "dot path", "binding"]
---

# Files, Namespaces, and Names

## What this chapter is for

This chapter shows how a Blood file declares a namespace, reaches another item by dot path, and binds a mutable value with `let`. It also gives the casing rules for names. Chapter 2 supplies the toolchain and the sample runner.

## Files and namespaces

A `.blood` file belongs to one package. A `namespace a.b` line starts a namespace. The namespace runs to the next `namespace` line or to the end of the file. [Verified at the pin: guide language, "Blood Language"]

A dot path names an item in a namespace or package, for example `shop.cart.total`. Blood has no import statements, and it writes paths with dots, never `::`. [Verified at the pin: guide language, "Blood Language"; Verified at the pin: guide traps, "Not here yet"]

In the sample, `school.roll.label(name)` reaches `label` in the same file. [Verified at the pin: sample names.blood]

Use two forward slashes to write a comment. The language card allows `//` and `///` only. [Verified at the pin: guide language, "Blood Language"]

The guide language card says to omit `;` after a `namespace` line. The sample does not use a semicolon. [Verified at the pin: guide language, "Blood Language"]

A scratch package with a file that contains `namespace school.roll;` passes `blood check`. [Verified at the pin: run in this batch, $BLOOD check]

## Casing rules

Use snake_case for file names, function names, and field names. Use UpperCamel for type names and variant names. Use kebab-case for app folder names and app package names. Test files use the `*_tests.blood` suffix. [Verified at the pin: guide naming, "Core laws and casing"]

Name an item with its path first, for example `csv.parse_row` or `sql.Error`. [Verified at the pin: guide naming, "Core laws and casing"]

## Bindings with let

Use `let` to declare a local binding. `let` is mutable, and a binding has no `mut` keyword. [Verified at the pin: guide language, "Types & ownership"]

In the sample, `count = count + 1` changes a `let` binding from 1 to 2. [Verified at the pin: sample names.blood]

## Visibility

Mark exports and exported fields with `pub`. Mark hidden items and fields with `priv`. [Verified at the pin: guide style, "Visibility"]

The sample marks both functions with `pub`. [Verified at the pin: sample names.blood]

## The sample

The sample is `samples/03-files-namespaces-names/names.blood`:

```blood
// Syntax source: skills/blood/examples/hello.blood at commit 37743b7.
namespace school.roll

pub fn label(name: str) -> str {
    "student: $name"
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let name = "ada"
    let count: u64 = 1
    count = count + 1
    let line = school.roll.label(name)
    std.sys.Stdio.write_out("$line count=$count\n")?
}
```

Run it:

```sh
$BLOOD run samples/03-files-namespaces-names/names.blood
```

## Samples

- `samples/03-files-namespaces-names/names.blood`, stdout from `$BLOOD run`:

  ```text
  student: ada count=2
  ```

- `./task verify` prints:

  ```text
  PASS samples/03-files-namespaces-names/names.blood exit=0
  ```

## Not run by this book

The two guide cards disagree about the default visibility of a bare item. `blood guide language` says that `pub` exports an item. `blood guide style` says that bare items are public today. No sample in this batch settles the question, so this book states `pub` as a style rule only. [Verified at the pin: guide language, "Definitions & visibility"; Verified at the pin: guide style, "Visibility"; Open: what a bare item exports or hides]

A block comment with `/* */` produces the refusal `syntax_error`. [Verified at the pin: guide traps, "CLI and refusals"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/03-files-namespaces-names/names.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/03-files-namespaces-names/names.blood`. Expected: `student: ada count=2` and exit code 0.

## Chapter checklist

draft 2026-12-24
