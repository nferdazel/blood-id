---
chapter: 18
title: Packages and the Project Commands
job: Create a package with `blood new`, read `package.blood`, and run `blood check`, `blood build`, and `blood run` on it.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/18-packages-project-commands/hello_pkg"]
glossary_added: []
---

# Paket dan Perintah Proyek

## Untuk apa bab ini

Bab ini membahas paket Blood dan perintah proyek yang bekerja pada paket. Bab 17 menjalankan satu berkas. Sample bab ini adalah paket dengan `package.blood` dan `src/hello_pkg.blood`.

## Paket dan workspace

Blood memakai paket. Satu berkas `package.blood` menjelaskan satu paket, dan satu berkas `workspace.blood` mengelompokkan member. [Verified at the pin: guide packages, "Packages and First-Party Libraries"]

Pola member workspace seperti `pkg/*` mencakup satu tingkat. Pola seperti `pkg/**` mencakup semua tingkat di bawahnya. [Verified at the pin: guide packages, "Workspace and tests"]

## Baca manifest `package.blood`

Manifest adalah berkas `package.blood`. Bentuk `Package` punya field seperti `name`, `entry`, `deps`, `test_deps`, dan `grants`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

Hanya `name` yang wajib. Nama memuat sampai 128 huruf ASCII, angka, `_`, `-`, dan `.`, seperti `app` atau `ui.app`. Setiap bagian di antara titik dimulai dengan huruf atau `_`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`package.blood` pada sample menetapkan `name: "hello_pkg"` dan `entry: "hello_pkg.main"`. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

Field `entry` di `package.blood` menamai item tempat `blood run` memulai secara default, misalnya `app.main`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

Pada run sample, `entry: "hello_pkg.main"` memulai `pub fn main()`. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

## Perintah proyek

Pada paket sample, `blood check` keluar dengan kode 0. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

Pada paket sample, `blood test` keluar dengan kode 0 dan menjalankan satu blok test. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

Pada paket sample, `blood run` memulai entry lalu keluar dengan kode 0. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

Sample hanya menjalankan `blood check`, `blood test`, dan `blood run`. `blood new` dan `blood build` ada di bagian "Tidak dijalankan oleh buku ini".

## Samples

Sample ada di paket `samples/18-packages-project-commands/hello_pkg`:

```blood
// package.blood
Package {
    name: "hello_pkg"
    entry: "hello_pkg.main"
}
```

```blood
// src/hello_pkg.blood
// Syntax source: docs/guide/packages.md, docs/guide/testing.md, and skills/blood/examples/hello.blood at commit 427981f.
namespace hello_pkg

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from hello_pkg\n")?
}

test "adds" { assert 1u64 + 1u64 == 2u64 }
```

Dari akar paket, `$BLOOD check`, `$BLOOD test`, dan `$BLOOD run` masing-masing keluar dengan kode 0. [Verified at the pin: sample samples/18-packages-project-commands/hello_pkg]

- `$BLOOD run`, stdout:

  ```text
  hello from hello_pkg
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/18-packages-project-commands/hello_pkg check exit=0
  PASS samples/18-packages-project-commands/hello_pkg test exit=0
  PASS samples/18-packages-project-commands/hello_pkg run exit=0
  ```

## Tidak dijalankan oleh buku ini

Mulai proyek dengan `blood new [PATH]`. Flag-nya adalah `--lib` dan `--workspace`. [Verified at the pin: guide packages, "Workspace and tests"]

Sebuah proyek menjalankan `blood check`, lalu `blood test`, lalu `blood build app.main -o ./demo`. `blood build` membutuhkan Clang 16 atau lebih baru. [Verified at the pin: guide packages, "Workspace and tests"]

`blood --json check` mencetak `{ ok, diagnostics }`. Di luar pohon `package.blood` atau `workspace.blood`, `check`, `test`, dan `build` keluar dengan kode 2 dan `no_project`. [Verified at the pin: guide traps, "CLI and refusals"]

`--read-only-store` membutuhkan head yang diterima. Jalankan `blood check` dulu. Teks penolakannya adalah `--read-only-store needs an accepted head`. `--frozen` adalah flag terpisah di pin. Teks 0.1.0 memakainya untuk penolakan ini. [Verified at the pin: guide traps, "CLI and refusals"; Verified at the pin: compiler/drive/admit/pipeline.blood at 427981f]

Sumber dependency adalah `.Blood`, `.Path { path: "../shared" }`, atau `.Git`. Tanpa sumber, member workspace ditemukan berdasarkan nama. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`caps` membatasi capability yang dipakai paket, seperti `.Fs`, `.Net`, atau `.Clock`. Daftar kosong tidak mengizinkan apa pun. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`workspace.blood` punya daftar `members` yang wajib. Field opsionalnya adalah `grants`, `toolchain`, dan `default`. [Verified at the pin: guide packages, "Workspace and tests"]

`toolchain: "X.Y.Z"` menyematkan kompiler. Field ini ada di `workspace.blood`, atau di `package.blood` bila tidak ada workspace. [Verified at the pin: guide packages, "Compiler version"]

`blood` mencari pin toolchain di folder saat ini dan folder di atasnya. `blood` beralih ke versi itu sebelum memuat proyek, lalu bertanya sebelum mengunduh versi yang belum ada. [Verified at the pin: guide packages, "Compiler version"]

Berkas test memakai nama sibling seperti `foo_tests.blood`, `*_spec.blood`, atau `tests.blood`. Blok `test` inline juga bisa. Tanpa `batches`, berkas test masuk batch sendiri yang dilewati build. [Verified at the pin: guide packages, "Workspace and tests"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: baris `SUMMARY` terakhir yang berakhir dengan `0 failed`, kode keluar 0.
2. Jalankan `./task check`. Harapan: kode keluar 0, dan kedua edisi dirender.

## Chapter checklist

draft 2026-12-24
