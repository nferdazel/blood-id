---
chapter: 08
title: Pattern Matching
job: Take values apart with exhaustive `match`, `if x is`, and `let ... else`, and know which patterns do not exist.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/08-pattern-matching/matching.blood"]
glossary_added: ["exhaustive match", "pattern guard"]
---

# Pencocokan Pola

## Untuk apa bab ini

Bab ini membongkar nilai dengan `match`, `if x is`, dan `let ... else`. Bab ini juga menyebut pola yang tidak ada di Blood. Bab 7 menyediakan enum dengan payload.

## Match yang lengkap

Sebuah ekspresi `match` menutupi setiap varian. [Verified at the pin: guide language, "Pattern matching"]

Bentuk `match x { .Some(v) if v > 0 => v, .Some(_) => 0, .None => 0 }` mengikat payload dan mengembalikan nilai. [Verified at the pin: guide language, "Pattern matching"; Verified at the pin: sample matching.blood]

Guard mengikuti pola dengan `if`. Guard hanya membaca. [Verified at the pin: guide language, "Pattern matching"]

Pola struct boleh melewati field lain dengan `..`, seperti `Row { a, .. }`. [Verified at the pin: guide language, "Pattern matching"]

Fungsi sample `positive` mengembalikan `7` untuk `.Some(7)` dan `0` untuk `.Some(0)`. [Verified at the pin: sample matching.blood]

## if x is

Bentuk `if x is .Some(v) { v } else { 0 }` menguji satu varian dan mengikat payload-nya. [Verified at the pin: guide language, "Pattern matching"; Verified at the pin: sample matching.blood]

`is` mengikat lebih kuat daripada `??`. [Verified at the pin: guide language, "Pattern matching"]

Fungsi sample `sign` mengembalikan `7` untuk `.Some(7)`. [Verified at the pin: sample matching.blood]

## let ... else

Bentuk `let .Some(v) = x else { return d }` mengikat payload atau keluar dari fungsi. [Verified at the pin: guide language, "Pattern matching"; Verified at the pin: sample matching.blood]

Fungsi sample `unwrap_or` mengembalikan `9` untuk `.None` dengan default `9`. [Verified at the pin: sample matching.blood]

## Pola yang tidak ada

Blood tidak punya range pattern dan tidak punya slice pattern. [Verified at the pin: guide language, "Pattern matching"]

## Sample

Sample ada di `samples/08-pattern-matching/matching.blood`:

```blood
// Syntax source: skills/blood/examples/tour.blood and docs/guide/language.md at commit 427981f.
namespace matching_demo

@derive(Copy, Eq)
pub enum Shape { Dot, Line { a: u64, b: u64 } }

pub fn area(s: Shape) -> u64 {
    match s {
        .Dot => 0,
        .Line { a, b } => b - a,
    }
}

pub fn unwrap_or(x: Option<u64>, d: u64) -> u64 {
    let .Some(v) = x else { return d }
    v
}

pub fn positive(x: Option<u64>) -> u64 {
    match x {
        .Some(v) if v > 0 => v,
        .Some(_) => 0,
        .None => 0,
    }
}

pub fn sign(x: Option<u64>) -> u64 {
    if x is .Some(v) { v } else { 0 }
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let x: Option<u64> = .Some(7)
    std.sys.Stdio.write_out("area=${area(.Line { a: 2, b: 5 })}\n")?
    std.sys.Stdio.write_out("u=${unwrap_or(x, 0)}\n")?
    std.sys.Stdio.write_out("miss=${unwrap_or(.None, 9)}\n")?
    std.sys.Stdio.write_out("sign=${sign(x)}\n")?
    std.sys.Stdio.write_out("pos=${positive(x)}\n")?
    std.sys.Stdio.write_out("neg=${positive(.Some(0))}\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/08-pattern-matching/matching.blood
```

## Samples

- `samples/08-pattern-matching/matching.blood`, stdout dari `$BLOOD run`:

  ```text
  area=3
  u=7
  miss=9
  sign=7
  pos=7
  neg=0
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/08-pattern-matching/matching.blood exit=0
  ```

- Scratch run untuk `match` yang melewatkan satu varian. Di package scratch, jalankan `$BLOOD check src/neg.blood`. Kode keluar: 1. [Verified at the pin: run in this batch, $BLOOD check src/neg.blood]

  ```text
  [check] rejected non_exhaustive_match: no arm matches `Line`; add an arm for each, or a `_ =>` arm (neg.area) at src/neg.blood:7:5 (expr 0)
   --> src/neg.blood:7:5
    |
  7 |     match s {
  8 |         .Dot => 0,
  9 |     }
  error: 1 definition(s) refused
  ```

## Tidak dijalankan oleh buku ini

Buku ini tidak menjalankan sample yang gagal dikompilasi. Kode penolakan untuk `match` yang melewatkan satu varian adalah `non_exhaustive_match`. [Verified at the pin: run in this batch, $BLOOD check src/neg.blood]

Pesan lengkap dari run itu ada di bagian Samples. [Verified at the pin: run in this batch, $BLOOD check src/neg.blood]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/08-pattern-matching/matching.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/08-pattern-matching/matching.blood`. Harapan: enam baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
