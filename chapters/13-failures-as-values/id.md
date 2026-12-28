---
chapter: 13
title: Failures as Values
job: Declare failures with `fails`, raise them with `fail`, and handle them with `?`, `??`, and `try`/`catch`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/13-failures-as-values/failures.blood"]
glossary_added: ["failure", "fails", "try/catch"]
---

# Kegagalan sebagai Nilai

## Untuk apa bab ini

Bab ini mendeklarasikan kegagalan dengan `fails`, menaikkannya dengan `fail`, dan menanganinya dengan `?`, `??`, dan `try`/`catch`. Bab 9 menyediakan fungsi.

## Mendeklarasikan dan menaikkan kegagalan

Fungsi mencantumkan tipe kegagalannya di klausa `fails { .. }`. [Verified at the pin: guide effects, "Signatures"]

Tipe error harus berupa struct atau enum yang memenuhi `Discard`. Tipe lain ditolak dengan `invalid_error_type`. [Verified at the pin: guide effects, "Signatures"]

Struct sample `TooBig` memakai derive `Copy` dan `Show`. Fungsi `checked` mengembalikan `n` pada nilai sampai 100, dan menaikkan `TooBig { n }` di atas 100. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

Sample mencetak `ok=50` untuk `checked(50) ?? 0`. [Verified at the pin: sample failures.blood]

## Meneruskan, nilai bawaan, dan penanganan

`?` meneruskan kegagalan ke pemanggil, dan `??` memberi nilai bawaan. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

Fungsi sample `propagate` memakai `checked(x)?`. Panggilan `propagate(30) ?? 0` mencetak `kept=30`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

`try { .. } catch { .. }` menangani kegagalan. Sebut varian tipe error enum di lengan catch. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

Fungsi sample `defaulted` menangkap `TooBig { .. }` dengan nilai 100 lalu menambah `checked(x) ?? 100`. Panggilan `defaulted(200)` mencetak `handled=200`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

Bentuk `try f()` mengubah satu tipe kegagalan menjadi `Result<T, E>`. Fungsi sample `as_result` mengembalikan `try checked(x)`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"; Verified at the pin: sample failures.blood]

## Option dan Result

`Option<T>` punya `.Some(v)` dan `.None`, dengan `.is_some()` dan `.is_none()`. `Result<T, E>` punya `.is_ok()` dan `.is_err()`. [Verified at the pin: guide std, "Option<T> & Result<T,E>"]

Fungsi sample `maybe` mengembalikan `.Some(n)` untuk `n` positif dan `.None` untuk lainnya. [Verified at the pin: sample failures.blood]

Sample mencetak `is_err=true is_some=true` untuk `as_result(200)` dan `maybe(7)`. [Verified at the pin: sample failures.blood]

`.unwrap_or(fb)` memberi nilai bawaan, dan `??` memberi nilai bawaan untuk kegagalan atau `.None`. [Verified at the pin: guide std, "Option<T> & Result<T,E>"; Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

Sample mencetak `maybe=7 default=9` untuk `o.unwrap_or(0)` dan `none ?? 9`. [Verified at the pin: sample failures.blood]

## Sample

Sample ada di `samples/13-failures-as-values/failures.blood`:

```blood
// Syntax source: docs/guide/effects.md namespace docs.guide.effects at commit 427981f, and blood guide std (served by the pinned binary).
namespace failures_demo

@derive(Copy, Show) struct TooBig { n: u64 }

pub fn checked(n: u64) -> u64 fails { TooBig } {
    if n > 100 { fail TooBig { n } } else { n }
}

pub fn defaulted(x: u64) -> u64 {
    let a = try { checked(x)? } catch { TooBig { .. } => 100 }
    a + (checked(x) ?? 100)
}

pub fn propagate(x: u64) -> u64 fails { TooBig } {
    let v = checked(x)?
    v
}

pub fn as_result(x: u64) -> Result<u64, TooBig> {
    try checked(x)
}

pub fn maybe(n: u64) -> Option<u64> {
    if n > 0 { .Some(n) } else { .None }
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let ok = checked(50) ?? 0
    let handled = defaulted(200)
    let kept = propagate(30) ?? 0
    let r = as_result(200)
    let o = maybe(7)
    let none: Option<u64> = .None
    std.sys.Stdio.write_out("ok=$ok\n")?
    std.sys.Stdio.write_out("handled=$handled kept=$kept\n")?
    std.sys.Stdio.write_out("is_err=${r.is_err()} is_some=${o.is_some()}\n")?
    std.sys.Stdio.write_out("maybe=${o.unwrap_or(0)} default=${none ?? 9}\n")?
}
```

Sample menangkap setiap kegagalan yang dinaikkan, jadi `main` keluar dengan kode 0. [Verified at the pin: sample failures.blood]

Jalankan:

```sh
$BLOOD run samples/13-failures-as-values/failures.blood
```

## Samples

- `samples/13-failures-as-values/failures.blood`, stdout dari `$BLOOD run`:

  ```text
  ok=50
  handled=200 kept=30
  is_err=true is_some=true
  maybe=7 default=9
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/13-failures-as-values/failures.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Kegagalan yang tidak ditangkap mencetak `blood failure:` dan keluar dengan kode 1. Sample menangkap setiap kegagalan, jadi buku ini tidak menunjukkan run tersebut. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/13-failures-as-values/failures.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/13-failures-as-values/failures.blood`. Harapan: empat baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
