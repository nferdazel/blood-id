---
chapter: 18
title: Packages and the Project Commands
job: Create a package with `blood new`, read `package.blood`, and run `blood check`, `blood build`, and `blood run` on it.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: planned
tech_review:
editorial_pass:
samples: []
glossary_added: []
---

# Paket dan Perintah Proyek

## Untuk apa bab ini

Bab ini membahas paket Blood dan perintah proyek yang bekerja pada paket. Bab 17 menjalankan satu berkas. Bab ini tidak punya sample, karena verifier buku ini hanya menjalankan berkas tunggal. Setiap klaim tentang perintah proyek ada di bagian "Tidak dijalankan oleh buku ini".

## Paket dan workspace

Blood memakai paket. Satu berkas `package.blood` menjelaskan satu paket, dan satu berkas `workspace.blood` mengelompokkan member. [Verified at the pin: guide packages, "Packages and First-Party Libraries"]

Pola member workspace seperti `pkg/*` mencakup satu tingkat. Pola seperti `pkg/**` mencakup semua tingkat di bawahnya. [Verified at the pin: guide packages, "Workspace and tests"]

## Baca manifest `package.blood`

Manifest adalah berkas `package.blood`. Bentuk `Package` punya field seperti `name`, `entry`, `deps`, `test_deps`, dan `grants`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

Hanya `name` yang wajib. Nama memuat sampai 128 huruf ASCII, angka, `_`, `-`, dan `.`, seperti `app` atau `ui.app`. Setiap bagian di antara titik dimulai dengan huruf atau `_`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

## Perintah proyek

Perintah proyek adalah `blood new`, `blood check`, `blood build`, dan `blood run`. Bab ini tidak menjalankan satu pun perintah itu, dan perilakunya ada di bagian "Tidak dijalankan oleh buku ini".

## Samples

Bab ini belum punya sample.

## Tidak dijalankan oleh buku ini

Mulai proyek dengan `blood new [PATH]`. Flag-nya adalah `--lib` dan `--workspace`. [Verified at the pin: guide packages, "Workspace and tests"]

Field `entry` di `package.blood` menamai item tempat `blood run` memulai, misalnya `app.main`. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

Sebuah proyek menjalankan `blood check`, lalu `blood test`, lalu `blood build app.main -o ./demo`. `blood build` membutuhkan Clang 16 atau lebih baru. [Verified at the pin: guide packages, "Workspace and tests"]

`blood --json check` mencetak `{ ok, diagnostics }`. Di luar pohon `package.blood` atau `workspace.blood`, `check`, `test`, dan `build` keluar dengan kode 2 dan `no_project`. [Verified at the pin: guide traps, "CLI and refusals"]

`--frozen` membutuhkan head yang diterima. Jalankan `blood check` dulu. [Verified at the pin: guide traps, "CLI and refusals"]

Sumber dependency adalah `.Blood`, `.Path { path: "../shared" }`, atau `.Git`. Tanpa sumber, member workspace ditemukan berdasarkan nama. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`caps` membatasi capability yang dipakai paket, seperti `.Fs`, `.Net`, atau `.Clock`. Daftar kosong tidak mengizinkan apa pun. [Verified at the pin: guide packages, "Manifest (`package.blood`)"]

`workspace.blood` punya daftar `members` yang wajib. Field opsionalnya adalah `grants`, `toolchain`, dan `default`. [Verified at the pin: guide packages, "Workspace and tests"]

`toolchain: "X.Y.Z"` menyematkan kompiler. Field ini ada di `workspace.blood`, atau di `package.blood` bila tidak ada workspace. [Verified at the pin: guide packages, "Compiler version"]

`blood` mencari pin toolchain di folder saat ini dan folder di atasnya. `blood` beralih ke versi itu sebelum memuat proyek, lalu mengunduh versi itu bila belum ada. [Verified at the pin: guide packages, "Compiler version"]

Berkas test memakai nama sibling seperti `foo_tests.blood`, `*_spec.blood`, atau `tests.blood`. Blok `test` inline juga bisa. Tanpa `batches`, berkas test masuk batch sendiri yang dilewati build. [Verified at the pin: guide packages, "Workspace and tests"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `SUMMARY 17/17 passed, 0 failed`, kode keluar 0.
2. Jalankan `./task check`. Harapan: kode keluar 0, dan kedua edisi dirender.

## Chapter checklist

draft 2026-12-24
