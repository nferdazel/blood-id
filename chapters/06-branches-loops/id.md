---
chapter: 06
title: Branches and Loops as Expressions
job: Use `if` and `match` as expressions, iterate with `for` over ranges, and carry loop state through `loop (..)` with `continue(..)` and `break value`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/06-branches-loops/loops.blood"]
glossary_added: ["loop state"]
---

# Percabangan dan Perulangan sebagai Ekspresi

## Untuk apa bab ini

Bab ini memakai `if` dan `match` sebagai ekspresi, mengulang dengan `for` atas sebuah range, dan membawa state loop dengan `loop (..)`. Bab 4 menyediakan angka untuk kondisi dan penghitung.

## Percabangan sebagai ekspresi

Ekspresi `if` mengembalikan nilai dari cabang yang dijalankan. Ekspresi `match` mengembalikan nilai dari arm yang cocok. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

Sample mengisi `label` dengan `"big"` lewat `if`, dan `matched` dengan `"many"` lewat `match`. [Verified at the pin: sample loops.blood]

## Perulangan atas range

Bentuk `for i in 0..n` tidak memasukkan `n`. Bentuk `1..=n` memasukkan `n`. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

Sample menjumlahkan nilai `0..5` ke `total` lalu mencetak `10`. [Verified at the pin: sample loops.blood]

Sample hanya memakai bentuk loop range `for i in 0..5`. Bentuk borrow `for x in xs`, bentuk edit `for x in mut xs`, dan bentuk konsumsi `for x in move xs` tidak muncul di sample ini. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

## State loop

Bentuk `loop (i: u64 = 0, acc: u64 = 0) { ... }` mendeklarasikan state loop. [Verified at the pin: guide language, "Loops"]

`continue(i + 1, acc + i)` meneruskan semua state ke iterasi berikutnya. `break acc` mengembalikan nilai loop. [Verified at the pin: sample loops.blood; Verified at the pin: guide language, "Loops"]

Loop berstate mengakhiri setiap jalur dengan `continue(..)` atau `break`. [Verified at the pin: guide language, "Loops"]

Fungsi sample `sum_to(4)` mengembalikan `10`. [Verified at the pin: sample loops.blood]

## Sample

Sample ada di `samples/06-branches-loops/loops.blood`:

```blood
// Syntax source: docs/guide/examples.blood at commit 427981f.
namespace loops_demo

pub fn sum_to(n: u64) -> u64 {
    loop (i: u64 = 0, acc: u64 = 0) {
        if i > n { break acc }
        continue(i + 1, acc + i)
    }
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let n: u64 = 2
    let limit: u64 = 3
    let label: str = if limit > n { "big" } else { "small" }
    let matched: str = match n { 1 => "one", _ => "many" }
    let total: u64 = 0
    for i in 0..5 { total += i }
    let sum = sum_to(4)
    std.sys.Stdio.write_out("label=$label\n")?
    std.sys.Stdio.write_out("matched=$matched\n")?
    std.sys.Stdio.write_out("total=$total\n")?
    std.sys.Stdio.write_out("sum=$sum\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/06-branches-loops/loops.blood
```

## Samples

- `samples/06-branches-loops/loops.blood`, stdout dari `$BLOOD run`:

  ```text
  label=big
  matched=many
  total=10
  sum=10
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/06-branches-loops/loops.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Buku ini tidak menjalankan sample dengan jumlah argumen `continue(..)` yang salah. Kode penolakannya adalah `loop_arity_mismatch`. [Verified at the pin: guide traps, "CLI and refusals"]

Blood tidak menjamin tail call. Gunakan `loop` dan `continue(..)` sebagai gantinya. [Verified at the pin: guide traps, "Runtime traps"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/06-branches-loops/loops.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/06-branches-loops/loops.blood`. Harapan: empat baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
