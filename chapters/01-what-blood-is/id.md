---
chapter: 01
title: What Blood Is
job: Explain what Blood is, what the pin means, and what this book does not cover.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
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

Blood adalah bahasa pemrograman sistem. README pada commit `427981f` menyatakan bahwa Blood dikompilasi ke kode native dan WebAssembly (`README.md:23`). Buku ini belum menguji target WebAssembly. Bab 2 menguji jalur native. [Stated by the project: README.md at 427981f]

README juga menyatakan bahwa Blood "masih pra-alfa dan akan banyak berubah, tanpa kompatibilitas mundur sebelum 1.0" (`README.md:20`). Rilis setelah `v0.0.25` dapat mengubah fakta apa pun di buku ini. Karena itu buku ini dikunci ke satu rilis. [Stated by the project: README.md at 427981f]

Buku ini memberi tanda pada setiap klaim dengan salah satu dari dua cara. Klaim **terverifikasi pada pin** berarti kami menjalankannya dengan `v0.0.25`, atau sumber pin menunjukkannya. Klaim **dinyatakan proyek** berarti README atau situs web menyatakannya, dan buku ini belum mengujinya.

## Pin

Buku ini memakai satu rilis: `v0.0.25`, dari commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. Di klon sumber, tag `v0.0.25` menunjuk ke commit itu. [Verified at the pin: git tag --points-at 427981f]

Setiap fakta di buku ini berlaku pada pin tersebut. Jika sebuah klaim belum diperiksa pada pin, buku ini menyatakannya.

## Pertanyaan terbuka

Binary yang terpasang melaporkan `blood 0.0.25 (store vintage #e480e909)`. Binary tidak mencetak hash build. `blood --json --version` menunjukkan sebabnya: field `compiler` berisi string kosong. [Verified at the pin: run in this batch, $BLOOD --version and $BLOOD --json --version]

Sumber menjelaskan field kosong itu. Perintah versi membaca record stage-id yang tertanam. Perintah itu menghilangkan hash kompiler bila record tersebut tidak ada atau tidak valid. [Verified at the pin: compiler/drive/cli.blood, render_version, at 427981f]

Pin adalah tag rilis dan commit-nya, bukan hash build. Buku ini tidak menyatakan mengapa record itu tidak ada di binary ini. [Open: the build that produced the installed binary was not inspected]

## Yang tidak dibahas buku ini

Buku ini tidak membahas rilis setelah `v0.0.25`. Buku ini tidak menjelaskan internal kompiler. Buku ini juga tidak membahas UI native dan terminal, FFI dan WebAssembly, konkurensi, tooling performa, dan `pkg/verify`.

README juga mencantumkan pemeriksaan inkremental, keamanan memori tanpa pengumpul sampah, dan konkurensi terstruktur (`README.md` pada commit `427981f`). Buku ini belum menguji klaim-klaim itu. Klaim tersebut tetap terbuka sampai sebuah sample membuktikannya pada pin. [Stated by the project: README.md at 427981f]

## Samples

Bab ini tidak punya sample.

## Cek

1. Jalankan `~/.blood/bin/blood --version`. Outputnya diawali dengan `blood 0.0.25`.
2. Jalankan `~/.blood/bin/blood --help`. Daftar perintah memuat `new`, `check`, `build`, `run`, dan `test`.

## Chapter checklist

draft 2026-12-24
