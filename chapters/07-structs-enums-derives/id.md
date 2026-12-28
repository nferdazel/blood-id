---
chapter: 07
title: Structs, Enums, and Derives
job: Model data with structs that carry field defaults and enums that carry payloads, and get `Copy` and `Eq` from `@derive`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/07-structs-enums-derives/shapes.blood"]
glossary_added: ["derive", "refined type"]
---

# Struct, Enum, dan Derive

## Untuk apa bab ini

Bab ini memodelkan data dengan struct dan enum. Bab ini memperoleh `Copy` dan `Eq` dari `@derive` dan memeriksa sebuah refined type. Bab 6 menyediakan ekspresi `match`.

## Struct dengan nilai default

Sebuah field struct boleh punya nilai default. Bentuk `Point { x: 3 }` membiarkan `y` pada default `0`. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Types & ownership"]

Singkatan `Row { next, n: 0 }` mengambil `next` dari binding lokal. Bentuk `Row { n: 6, ..old }` mengambil field lain dari `old`. [Verified at the pin: guide language, "Types & ownership"]

## Enum dengan payload

Sebuah varian enum boleh membawa field. Tulis `.Line { a: 2, b: 5 }` saat tipenya diketahui, atau `Shape.Line { a: 2, b: 5 }`. [Verified at the pin: guide language, "Types & ownership"]

Varian tanpa payload adalah unit variant, misalnya `.Dot`. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Types & ownership"]

## Derive

`@derive(Copy, Eq)` memberi struct atau enum sifat `Copy` dan `Eq`. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Definitions & visibility"]

Operator `==` dan `!=` memakai `Eq`. Di sample, `same` bernilai `true` untuk dua `Point` yang sama. [Verified at the pin: sample shapes.blood; Verified at the pin: guide language, "Generics & traits"]

Sample membandingkan `shape != Shape.Dot` dan mendapat `true`. [Verified at the pin: sample shapes.blood]

## Refined type

Refined type menyatakan sebuah kondisi dengan `where`. `type Percent = u64 where self <= 100` trap saat kondisinya dilanggar. [Verified at the pin: guide language, "Types & ownership"]

`Percent.check(n)` mengembalikan sebuah `Option`. [Verified at the pin: guide language, "Types & ownership"; Verified at the pin: sample shapes.blood]

Di sample, `Percent.check(42)` memberi `.Some(42)`, dan `value` bernilai `42`. [Verified at the pin: sample shapes.blood]

## State mana yang mungkin?

Kartu style bertanya "Which states are possible?". [Verified at the pin: guide style, "Which states are possible?"]

Struct dengan `pub open: bool` dan `pub locked: bool` bisa terbuka dan terkunci sekaligus. Enum dengan varian `Open`, `Closed`, dan `Locked` tidak bisa. [Verified at the pin: guide style, "Which states are possible?"]

## Sample

Sample ada di `samples/07-structs-enums-derives/shapes.blood`.

```blood
// Syntax source: docs/guide/language.md and skills/blood/examples/tour.blood at commit 427981f.
namespace shapes_demo

@derive(Copy, Eq)
pub struct Point { x: i64, y: i64 = 0 }

@derive(Copy, Eq)
pub enum Shape {
    Dot,
    Line { a: u64, b: u64 },
}

type Percent = u64 where self <= 100

pub fn to_u64(p: Percent) -> u64 { p }

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let p = Point { x: 3 }
    let q = Point { x: 3, y: 0 }
    let same = p == q
    let shape: Shape = .Line { a: 2, b: 5 }
    let is_line = shape != Shape.Dot
    let raw: u64 = 42
    let checked = Percent.check(raw)
    let value = match checked { .Some(v) => to_u64(v), .None => 0 }
    std.sys.Stdio.write_out("same=$same\n")?
    std.sys.Stdio.write_out("is_line=$is_line\n")?
    std.sys.Stdio.write_out("value=$value\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/07-structs-enums-derives/shapes.blood
```

## Samples

- `samples/07-structs-enums-derives/shapes.blood`, stdout dari `$BLOOD run`:

  ```text
  same=true
  is_line=true
  value=42
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/07-structs-enums-derives/shapes.blood exit=0
  ```

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/07-structs-enums-derives/shapes.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/07-structs-enums-derives/shapes.blood`. Harapan: tiga baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
