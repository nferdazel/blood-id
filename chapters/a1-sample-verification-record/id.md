---
chapter: A
title: Sample Verification Record
job: Record the command, the pin, and the verify output that prove the samples.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: []
glossary_added: []
---

# Catatan Verifikasi Sample

## Apa yang dicatat lampiran ini

Lampiran ini mendaftar satu sample per bab yang dijalankan `./task verify`. Lampiran ini tidak mendaftar setiap program di buku.

## Perintah dan pin

Perintahnya adalah `./task verify`, dijalankan dari akar repositori. Pin-nya adalah `blood` 0.0.21 pada commit `37743b769c9addf5c6ed0357caede6d6e8979992`.

## Keluaran verifikasi

Ini keluaran lengkap `./task verify`:

```text
PASS samples/02-pinned-toolchain/hello.blood exit=0
PASS samples/03-files-namespaces-names/names.blood exit=0
PASS samples/04-numbers-checked-arithmetic/numbers.blood exit=0
PASS samples/05-strings-interpolation/strings.blood exit=0
PASS samples/06-branches-loops/loops.blood exit=0
PASS samples/07-structs-enums-derives/shapes.blood exit=0
PASS samples/08-pattern-matching/matching.blood exit=0
PASS samples/09-functions-methods-closures/functions.blood exit=0
PASS samples/10-borrow-mut-move/ownership.blood exit=0
PASS samples/11-views-slices/views.blood exit=0
PASS samples/12-linear-defer/cleanup.blood exit=0
PASS samples/13-failures-as-values/failures.blood exit=0
PASS samples/14-services-provide/services.blood exit=0
PASS samples/15-collections/collections.blood exit=0
PASS samples/16-bytes-utf8/bytes.blood exit=0
PASS samples/17-files-stdin-exit/files.blood exit=0
PASS samples/20-traps-current-gaps/gaps.blood exit=0
PASS samples/18-packages-project-commands/hello_pkg check exit=0
PASS samples/18-packages-project-commands/hello_pkg test exit=0
PASS samples/18-packages-project-commands/hello_pkg run exit=0
PASS samples/19-tests-test-layers/memfs_pkg check exit=0
PASS samples/19-tests-test-layers/memfs_pkg test exit=0
PASS samples/19-tests-test-layers/memfs_pkg run exit=0
SUMMARY 23/23 passed, 0 failed
```
[Verified at the pin: run in this batch, ./task verify]

## Peta bab ke sample

| Bab | Judul | Sample | Status |
| --- | --- | --- | --- |
| 1 | Apa Itu Blood | none | planned |
| 2 | Toolchain yang Disematkan | `samples/02-pinned-toolchain/hello.blood` | drafting |
| 3 | Berkas, Namespace, dan Nama | `samples/03-files-namespaces-names/names.blood` | drafting |
| 4 | Angka dan Aritmetika Terperiksa | `samples/04-numbers-checked-arithmetic/numbers.blood` | drafting |
| 5 | String dan Interpolasi | `samples/05-strings-interpolation/strings.blood` | drafting |
| 6 | Percabangan dan Perulangan sebagai Ekspresi | `samples/06-branches-loops/loops.blood` | drafting |
| 7 | Struct, Enum, dan Derive | `samples/07-structs-enums-derives/shapes.blood` | drafting |
| 8 | Pencocokan Pola | `samples/08-pattern-matching/matching.blood` | drafting |
| 9 | Fungsi, Method, dan Closure | `samples/09-functions-methods-closures/functions.blood` | drafting |
| 10 | Pinjam, mut, dan move | `samples/10-borrow-mut-move/ownership.blood` | drafting |
| 11 | View dan Slice | `samples/11-views-slices/views.blood` | drafting |
| 12 | Nilai Linear dan defer | `samples/12-linear-defer/cleanup.blood` | drafting |
| 13 | Kegagalan sebagai Nilai | `samples/13-failures-as-values/failures.blood` | drafting |
| 14 | Service dan provide | `samples/14-services-provide/services.blood` | drafting |
| 15 | Koleksi: Vec, Map, dan Set | `samples/15-collections/collections.blood` | drafting |
| 16 | Byte dan UTF-8 | `samples/16-bytes-utf8/bytes.blood` | drafting |
| 17 | Berkas, Input Standar, dan Kode Keluar | `samples/17-files-stdin-exit/files.blood` | drafting |
| 18 | Paket dan Perintah Proyek | `samples/18-packages-project-commands/hello_pkg` | drafting |
| 19 | Test dan Lapisan Test | `samples/19-tests-test-layers/memfs_pkg` | drafting |
| 20 | Jebakan dan Celah Saat Ini | `samples/20-traps-current-gaps/gaps.blood` | drafting |

Verifier menjalankan berkas tunggal di kedalaman 2 dan direktori paket di kedalaman 3. Setiap paket menjalankan `check`, `test`, dan `run`.

## Yang tidak dibuktikan verifier

- `./task verify` hanya memeriksa kode keluar 0. Perintah ini tidak memeriksa teks yang dicetak.
- `./task verify` tidak menjalankan sample untuk refusal, trap, atau kode keluar bukan nol.
- Sample paket hanya memeriksa kode keluar 0 untuk setiap dari tiga langkah.

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: setiap sample mencetak `PASS` dan baris `SUMMARY` melaporkan 0 gagal, dengan kode keluar 0.
2. Jalankan `./task gate`. Harapan: kode keluar 0.
3. Jalankan `./task check`. Harapan: kode keluar 0 dan kedua edisi dirender.
4. Jalankan `grep -RIl "$HOME" --exclude-dir=.git --exclude-dir=public --exclude-dir=.build .`. Harapan: tanpa output.
5. Jalankan `LC_ALL=C grep -RIl $'\xe2\x80\x94' chapters samples docs OUTLINE.md DESIGN.md README.md CONTRIBUTING.md SECURITY.md index.en.qmd index.id.qmd`. Harapan: tanpa output.

## Chapter checklist

draft 2026-12-24
