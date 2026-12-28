---
chapter: 14
title: Services and provide
job: Declare the services a function uses with `needs`, and wire them at the root with `provide`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/14-services-provide/services.blood"]
glossary_added: ["service", "needs", "provide", "layer"]
---

# Service dan provide

## Untuk apa bab ini

Bab ini mendeklarasikan service yang dipakai fungsi dengan `needs`, lalu menyambungkannya di root dengan `provide`. Bab 13 menyediakan kegagalan.

## Service di signature

Klausa `needs { .. }` mencantumkan service atau bundle yang dipakai badan fungsi. Klausa ini tidak boleh menyebut layer, nilai, atau fungsi (`effect_kind_mismatch`). [Verified at the pin: guide effects, "Signatures"]

Signature fungsi menulis tipe kembalian dulu, lalu `needs { S }` dan `fails { E }`. [Verified at the pin: guide effects, "Signatures"]

Fungsi sample `stamp` punya signature `-> u64 needs { std.sys.Clock }` dan memanggil `std.sys.Clock.now()`. [Verified at the pin: sample services.blood]

## Provide di root

Root, seperti `main` atau blok `test`, menyambungkan layer dengan `provide { L } { .. }`. `main` tidak mencantumkan apa yang disediakannya sendiri di `needs`-nya. [Verified at the pin: guide effects, "Services and provide"]

Hukum 4 di overview menaruh `provide { std.sys.Host } { .. }` di puncak. `std.os.Libc` terpisah. [Verified at the pin: guide overview, "5 core laws"]

Berkas upstream `memfs.blood` menaruh `provide { std.sys.MemFs }` dan layer test lain di dalam blok `test`. [Verified at the pin: skills/blood/examples/memfs.blood at 427981f]

Fungsi `main` di sample menulis `provide { std.sys.Clock.Fixed } { .. }` dan memanggil `stamp()`. Hasilnya mencetak `now=0`. [Verified at the pin: guide effects, "Services and provide"; Verified at the pin: sample services.blood]

Contoh guide upstream memastikan bahwa `std.sys.Clock.now()` bernilai 0 di bawah `std.sys.Clock.Fixed`. [Verified at the pin: docs/guide/examples.blood at 427981f]

## Sample

Sample ada di `samples/14-services-provide/services.blood`:

```blood
// Syntax source: docs/guide/effects.md at commit 427981f, and blood guide overview (served by the pinned binary).
namespace services_demo

/// `stamp` declares the `std.sys.Clock` service in its signature.
pub fn stamp() -> u64 needs { std.sys.Clock } {
    std.sys.Clock.now()
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    provide { std.sys.Clock.Fixed } {
        std.sys.Stdio.write_out("now=${stamp()}\n")?
    }
}
```

Sample tidak memakai jam, berkas, atau jaringan nyata. [Verified at the pin: sample services.blood]

Jalankan:

```sh
$BLOOD run samples/14-services-provide/services.blood
```

## Samples

- `samples/14-services-provide/services.blood`, stdout dari `$BLOOD run`:

  ```text
  now=0
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/14-services-provide/services.blood exit=0
  ```

Sample menjalankan `provide { std.sys.Clock.Fixed }` dari `main`. Pada run ini, `main` menerima panggilan tersebut dan keluar dengan kode 0. [Verified at the pin: sample services.blood]

## Tidak dijalankan oleh buku ini

`service_wiring` adalah penolakan untuk kapabilitas `provide` yang tidak bisa dipegang fungsi, atau untuk provider yang tidak ada. `missing_provider` adalah penolakan untuk layer yang membutuhkan service yang tidak disediakan. [Verified at the pin: guide effects, "Diagnostic codes"]

Kartu effects menyebut `main` sebagai root. Kartu itu menandai `provide { std.sys.Host }` sebagai roots-only. Di `docs/guide/examples.blood` pada pin, `provide { std.sys.Clock.Fixed }` muncul di dalam `test "clock"`. [Verified at the pin: guide effects, "Services and provide"; Verified at the pin: docs/guide/examples.blood at 427981f]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/14-services-provide/services.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/14-services-provide/services.blood`. Harapan: `now=0` dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
