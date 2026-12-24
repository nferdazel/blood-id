---
chapter: 01
title: What Blood Is
job: Explain what Blood is, what the pin means, and what this book does not cover.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: planned
tech_review:
editorial_pass:
samples: []
glossary_added: []
---

# Apa Itu Blood

## Untuk apa bab ini

Bab ini menjelaskan apa itu Blood, apa arti pin, dan apa yang tidak dibahas buku ini. Bab-bab berikutnya bergantung pada fakta di sini.

## Apa itu Blood

Blood adalah bahasa pemrograman sistem. README pada commit `37743b7` menyatakan bahwa Blood dikompilasi ke kode native dan WebAssembly (`README.md:17`). Buku ini belum menguji target WebAssembly. Bab 2 menguji jalur native. [Stated by the project: README.md at 37743b7]

README juga menyatakan bahwa Blood "masih pra-alfa dan akan banyak berubah, tanpa kompatibilitas mundur sebelum 1.0" (`README.md:14`). Rilis setelah `v0.0.21` dapat mengubah fakta apa pun di buku ini. Karena itu buku ini dikunci ke satu rilis. [Stated by the project: README.md at 37743b7]

Buku ini memberi tanda pada setiap klaim dengan salah satu dari dua cara. Klaim **terverifikasi pada pin** berarti kami menjalankannya dengan `v0.0.21`, atau sumber pin menunjukkannya. Klaim **dinyatakan proyek** berarti README atau situs web menyatakannya, dan buku ini belum mengujinya.

## Pin

Buku ini memakai satu rilis: `v0.0.21`, dari commit `37743b769c9addf5c6ed0357caede6d6e8979992`. Catatan rilis di GitHub menyebut commit itu sebagai target rilis. Fakta ini terverifikasi pada pin. [Verified at the pin: release record v0.0.21]

Setiap fakta di buku ini berlaku pada pin tersebut. Jika sebuah klaim belum diperiksa pada pin, buku ini menyatakannya.

## Pertanyaan terbuka

Binary yang terpasang melaporkan `blood 0.0.21 (#6a1e4800, store vintage #84dcf744)`. Hash pertama menamai build binary, bukan commit git. `blood --json --version` mencetak nilai lengkap di field `compiler`. Pin adalah tag rilis dan commit-nya. [Verified at the pin: compiler/drive/cli.blood at 37743b7; Verified at the pin: run in this batch, $BLOOD --json --version]

Cabang mana yang menghasilkan identitas ini, hash stage tertanam atau image digest, masih terbuka. [Open: compiler/emit/stage_ids.blood at 37743b7 has two branches]

## Yang tidak dibahas buku ini

Buku ini tidak membahas rilis setelah `v0.0.21`. Buku ini tidak menjelaskan internal kompiler. Buku ini juga tidak membahas UI native dan terminal, FFI dan WebAssembly, konkurensi, tooling performa, dan `pkg/verify`.

README juga mencantumkan pemeriksaan inkremental, keamanan memori tanpa pengumpul sampah, dan konkurensi terstruktur (`README.md` pada commit `37743b7`). Buku ini belum menguji klaim-klaim itu. Klaim tersebut tetap terbuka sampai sebuah sample membuktikannya pada pin. [Stated by the project: README.md at 37743b7]

## Samples

Bab ini tidak punya sample.

## Cek

1. Jalankan `~/.blood/bin/blood --version`. Outputnya diawali dengan `blood 0.0.21`.
2. Jalankan `~/.blood/bin/blood --help`. Daftar perintah memuat `new`, `check`, `build`, `run`, dan `test`.

## Chapter checklist

draft 2026-12-24
