---
chapter: 04
title: Numbers and Checked Arithmetic
job: Use the integer and float types, give literals a type, and know that `+ - *` trap on overflow while conversions wrap.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/04-numbers-checked-arithmetic/numbers.blood"]
glossary_added: ["checked arithmetic", "overflow wrap"]
---

# Angka dan Aritmetika Terperiksa

## Untuk apa bab ini

Bab ini memperkenalkan tipe integer dan float, literal bertipe, dan konversi. Bab ini juga menunjukkan `@overflow(wrap)` pada satu fungsi. Bab 3 menyediakan namespace.

## Tipe integer dan float

Blood punya tipe integer bertanda `i8`, `i16`, `i32`, dan `i64`, dan tipe integer tanpa tanda `u8`, `u16`, `u32`, dan `u64`. Blood punya tipe float `f32` dan `f64`. [Verified at the pin: guide language, "Types & ownership"]

Beri tipe pada literal dengan akhiran, misalnya `250u8` atau `1.5f64`, atau dengan anotasi seperti `let n: i64 = -4`. Literal mengambil tipe dari slot-nya. [Verified at the pin: skills/blood/examples/ints.blood at 427981f; Verified at the pin: guide traps, "CLI and refusals"]

## Konversi

Blood tidak punya operator `as`. Konversi integer dengan method seperti `x.to_u64()`. [Verified at the pin: guide language, "Generics & traits"]

Konversi integer tidak pernah trap. Bila nilainya tidak muat, konversi membungkus. [Verified at the pin: sample numbers.blood; Verified at the pin: guide traps, "Runtime traps"]

Di sample, `n.to_u64()` dengan `n: i64 = -4` menghasilkan `18446744073709551612`. [Verified at the pin: sample numbers.blood]

## Aritmetika yang membungkus

`@overflow(wrap)` pada sebuah fungsi membuat `+`, `-`, `*`, dan unary `-` membungkus. Atribut itu juga memask jumlah shift. [Verified at the pin: guide perf, "Budgets and overflow"]

Sample menandai `wrap_add` dengan `@overflow(wrap)`. Panggilan `wrap_add(250u8, 10u8)` menghasilkan `4`. [Verified at the pin: sample numbers.blood]

## Sample

Sample ada di `samples/04-numbers-checked-arithmetic/numbers.blood`:

```blood
// Syntax source: skills/blood/examples/ints.blood at commit 427981f.
namespace numbers_demo

@overflow(wrap)
pub fn wrap_add(a: u8, b: u8) -> u8 {
    a + b
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let base: u8 = 250u8
    let wrapped: u8 = wrap_add(base, 10u8)
    let n: i64 = -4
    let converted: u64 = n.to_u64()
    let ratio: f64 = 1.5f64
    let product: f64 = ratio * 2.0
    std.sys.Stdio.write_out("wrapped=$wrapped\n")?
    std.sys.Stdio.write_out("converted=$converted\n")?
    std.sys.Stdio.write_out("product=$product\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/04-numbers-checked-arithmetic/numbers.blood
```

## Samples

- `samples/04-numbers-checked-arithmetic/numbers.blood`, stdout dari `$BLOOD run`:

  ```text
  wrapped=4
  converted=18446744073709551612
  product=3.0
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/04-numbers-checked-arithmetic/numbers.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Buku ini tidak menjalankan sample yang trap. Operator aritmetika `+`, `-`, `*` dan unary `-` trap saat overflow dengan `integer_overflow`. Jumlah shift trap dengan `shift_out_of_bounds`. Pembagian trap dengan `division_by_zero`. [Verified at the pin: guide traps, "Runtime traps"]

Mode default adalah `@overflow(trap)`. [Verified at the pin: guide perf, "Budgets and overflow"]

Program hasil build keluar dengan kode 101 saat trap. [Verified at the pin: guide traps, "Runtime traps"]

Literal tanpa slot menghasilkan refusal `untyped_literal`. Tambahkan anotasi atau akhiran. [Verified at the pin: guide traps, "CLI and refusals"]

Konversi float berhenti di batas tipe, dan NaN menghasilkan 0. [Verified at the pin: guide traps, "Runtime traps"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/04-numbers-checked-arithmetic/numbers.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/04-numbers-checked-arithmetic/numbers.blood`. Harapan: tiga baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
