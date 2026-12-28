---
chapter: 05
title: Strings and Interpolation
job: Build `str` values with `"$name"` and `"${expr}"`, append with `push`, and call the everyday `str` methods.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/05-strings-interpolation/strings.blood"]
glossary_added: ["string interpolation", "raw string"]
---

# Strings and Interpolation

## What this chapter is for

This chapter builds `str` values with interpolation and `push`, and calls everyday `str` methods. Chapter 4 supplies numbers for interpolation.

## Interpolation and escapes

A `str` holds text. Write `"$name"` to insert a binding. Write `"${expr}"` for a longer expression; for example, `"len ${name.len()}"` inserts the length. [Verified at the pin: sample strings.blood; Verified at the pin: guide language, "Types & ownership"]

A type used in interpolation must implement `Show`. [Verified at the pin: guide language, "Types & ownership"]

Write `$$` for a literal dollar sign. The raw string form is `r#"..."#`. In the sample, `r#"a\nb"#` prints the two characters `\` and `n`. [Verified at the pin: sample strings.blood; Verified at the pin: guide language, "Types & ownership"]

## Push and string methods

`s.push(t)` appends text `t` to `s`. [Verified at the pin: sample strings.blood; Verified at the pin: guide language, "Types & ownership"]

The `+` operator does not join strings. [Verified at the pin: guide language, "Types & ownership"]

The sample calls `len()`, `starts_with()`, and `replace()` on a `str`. [Verified at the pin: sample strings.blood]

Everyday methods include `.len()`, `.starts_with(str)`, and `.replace(str, str)`. [Verified at the pin: guide std, "str/std.text"]

## The sample

The sample is `samples/05-strings-interpolation/strings.blood`:

```blood
// Syntax source: skills/blood/examples/hello.blood at commit 427981f.
namespace strings_demo

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let name = "ada"
    let plain = "$name"
    let long = "len ${name.len()}"
    let money = "$$5"
    let raw = r#"a\nb"#
    let text = "blood"
    text.push("!")
    let length = text.len()
    let starts = text.starts_with("blood")
    let replaced = text.replace("blood", "red")
    std.sys.Stdio.write_out("plain=$plain\n")?
    std.sys.Stdio.write_out("long=$long\n")?
    std.sys.Stdio.write_out("money=$money\n")?
    std.sys.Stdio.write_out("raw=$raw\n")?
    std.sys.Stdio.write_out("text=$text\n")?
    std.sys.Stdio.write_out("length=$length\n")?
    std.sys.Stdio.write_out("starts=$starts\n")?
    std.sys.Stdio.write_out("replaced=$replaced\n")?
}
```

Run it:

```sh
$BLOOD run samples/05-strings-interpolation/strings.blood
```

## Samples

- `samples/05-strings-interpolation/strings.blood`, stdout from `$BLOOD run`:

  ```text
  plain=ada
  long=len 3
  money=$5
  raw=a\nb
  text=blood!
  length=6
  starts=true
  replaced=red!
  ```

- `./task verify` prints:

  ```text
  PASS samples/05-strings-interpolation/strings.blood exit=0
  ```

## Not run by this book

Blood has no `String` type and no `Substring` type. Use `str` or `std.bytes.Bytes`. [Verified at the pin: guide traps, "Not here yet"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/05-strings-interpolation/strings.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/05-strings-interpolation/strings.blood`. Expected: the eight lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
