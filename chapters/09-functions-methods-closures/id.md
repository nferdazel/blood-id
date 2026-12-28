---
chapter: 09
title: Functions, Methods, and Closures
job: Define functions with tail returns, write `T.f` methods, pass inline closures, and state `requires`/`ensures` as runtime checks.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/09-functions-methods-closures/functions.blood"]
glossary_added: ["tail return", "method", "inline closure", "runtime contract"]
---

# Fungsi, Method, dan Closure

## Untuk apa bab ini

Bab ini mendefinisikan fungsi dengan tail return, menulis method `T.f`, mengoper inline closure, dan menyatakan `requires` serta `ensures` sebagai pemeriksaan saat program berjalan. Bab 8 menyediakan pattern matching untuk isi fungsi.

## Fungsi dan tail return

Bentuk `fn double(x: u64) -> u64 { x * 2 }` mendeklarasikan fungsi. Tipe kembalian mengikuti `->`, dan ekspresi terakhir di badan fungsi adalah nilainya. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: sample functions.blood]

Fungsi sample `double(4)` mengembalikan `8`. [Verified at the pin: sample functions.blood]

Tipe fungsi menulis satu parameter sebagai `A -> B`, dan dua parameter sebagai `(A, B) -> R`. [Verified at the pin: guide language, "Functions, failures, closures"]

Sample menulis `pub fn apply(f: u64 -> u64, x: u64) -> u64`. Panggilan `apply({ y => y + 1 }, 4)` mengembalikan `5`. [Verified at the pin: sample functions.blood; Verified at the pin: guide language, "Functions, failures, closures"]

## Method

Fungsi `T.f` yang parameter pertamanya bertipe `T` adalah method. [Verified at the pin: guide language, "Definitions & visibility"]

Sample mendefinisikan `Line.total(l: Line)`. Sample memanggil `l.total()`, yang mengembalikan `12`. [Verified at the pin: sample functions.blood; Verified at the pin: guide language, "Definitions & visibility"]

## Closure

Closure langsung masuk ke sebuah panggilan. Bentuk `xs.filter { x => x % 2 == 0 }` mengoper inline closure. Closure yang disimpan bertipe `fn(T) -> R` dan tidak menangkap apa pun. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: sample functions.blood]

Sample menyaring `[1, 2, 3, 4]` menjadi dua nilai genap dan mencetak `evens=2`. [Verified at the pin: sample functions.blood]

Closure tanpa argumen ditulis `retry() { refresh() }` atau `{ => refresh() }`. [Verified at the pin: guide language, "Functions, failures, closures"]

## Kontrak saat program berjalan

Tanda tangan fungsi boleh memuat `requires` dan `ensures`. Sample menulis `requires l.qty > 0` dan `ensures { r => r >= l.qty }`. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: sample functions.blood]

`requires` dan `ensures` diperiksa saat program berjalan. Keduanya bukan bukti. [Verified at the pin: .github/SECURITY.md at 427981f]

Di sample, `Line.total` mengembalikan `12` untuk `qty: 2` dan `price: 3`. [Verified at the pin: sample functions.blood]

## Sample

Sample ada di `samples/09-functions-methods-closures/functions.blood`:

```blood
// Syntax source: docs/guide/language.md and skills/blood/examples/tour.blood at commit 427981f.
namespace functions_demo

pub struct Line {
    qty: u64
    price: u64
}

/// A function with a tail return.
pub fn double(x: u64) -> u64 { x * 2 }

/// A parameter carries a function value.
pub fn apply(f: u64 -> u64, x: u64) -> u64 { f(x) }

/// A `T.f` method with runtime contracts.
pub fn Line.total(l: Line) -> u64 requires l.qty > 0 ensures { r => r >= l.qty } {
    double(l.qty) * l.price
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let l = Line { qty: 2, price: 3 }
    let xs: Vec<u64> = [1, 2, 3, 4]
    let evens = xs.filter { x => x % 2 == 0 }
    std.sys.Stdio.write_out("double=${double(4)}\n")?
    std.sys.Stdio.write_out("apply=${apply({ y => y + 1 }, 4)}\n")?
    std.sys.Stdio.write_out("total=${l.total()}\n")?
    std.sys.Stdio.write_out("evens=${evens.len()}\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/09-functions-methods-closures/functions.blood
```

## Samples

- `samples/09-functions-methods-closures/functions.blood`, stdout dari `$BLOOD run`:

  ```text
  double=8
  apply=5
  total=12
  evens=2
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/09-functions-methods-closures/functions.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Buku ini tidak menjalankan sample dengan second-class closure yang menyebut sebuah failure. Second-class closure tidak dapat menyebut failure. Oper closure literal secara langsung. [Verified at the pin: guide traps, "Not here yet"]

Kartu language menulis tipe fungsi sebagai `A -> B`. `skills/blood/examples/idioms.blood` menulis `T -> u64` dan `(u64, u64) -> u64` pada `fold_two`. [Verified at the pin: docs/guide/language.md at 427981f; Verified at the pin: skills/blood/examples/idioms.blood at 427981f]

Di package scratch, `$BLOOD check src/arrow.blood` menerima `f: u64 -> u64` dan keluar dengan kode 0. `$BLOOD check src/fn.blood` menerima `f: fn(u64) -> u64` dan keluar dengan kode 0. [Verified at the pin: run in this batch, $BLOOD check src/arrow.blood; Verified at the pin: run in this batch, $BLOOD check src/fn.blood]

Di package scratch, `$BLOOD check src/cap.blood` menolak `let f: fn(u64) -> u64 = { y => y + k }`, karena closure menangkap `k`. Penolakannya adalah `unsupported closure`. Kode keluar: 1. [Verified at the pin: run in this batch, $BLOOD check src/cap.blood]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/09-functions-methods-closures/functions.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/09-functions-methods-closures/functions.blood`. Harapan: empat baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
