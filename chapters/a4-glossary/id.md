---
chapter: D
title: Glossary
job: Define the words this book uses with a fixed meaning, and name the chapter where each term first appears.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: []
glossary_added: []
---

# Glosarium

## Untuk apa lampiran ini

Lampiran ini mendefinisikan delapan istilah yang dipakai bab-bab dengan arti tetap. Setiap entri memberi satu definisi, bab tempat istilah pertama muncul, dan kartu guide yang memastikan definisinya.

## Istilah

- **view**: Pinjaman hanya baca. `view str` dan `[T]` meminjam penyimpanan; `str` biasa memiliki, dan `-> view str` meminjamkan. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Words"]
- **holder**: Nilai yang memegang view, seperti local, field `view T`, atau `Vec<view T>`. Pinjaman berakhir di penggunaan terakhir holder. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Words"]
- **linear**: Nilai yang harus dilepas sekali, seperti `std.os.Fd`, `DirFd`, `Task<T, E>`, `kv.KvDb`, atau `Shared<T>`. Pertama muncul di bab 12. [Verified at the pin: guide ownership, "Linear types"]
- **service**: Kapabilitas yang dipakai badan fungsi, disebut di `needs { S }`. Klausa `needs` tidak boleh menyebut layer, nilai, atau fungsi. Pertama muncul di bab 14. [Verified at the pin: guide effects, "Signatures"]
- **layer**: Implementasi sebuah service yang disambungkan root dengan `provide { L }`. Layer mengambil state `view` atau `move`. Pertama muncul di bab 14. [Verified at the pin: guide effects, "Services and provide"]
- **provide**: Blok root yang menyambungkan layer, ditulis `provide { L } { .. }`. Root tidak mencantumkan apa yang disediakannya di `needs`-nya sendiri. Pertama muncul di bab 12. [Verified at the pin: guide effects, "Services and provide"]
- **trap**: Kegagalan runtime pada program hasil build. Program hasil build keluar dengan kode 101 saat trap. Pertama muncul di bab 4. [Verified at the pin: guide traps, "Runtime traps"]
- **refusal**: Penolakan saat kompilasi yang melaporkan kode. `blood --json check` mencetak `{ ok, diagnostics }`. Pertama muncul di bab 3. [Verified at the pin: guide traps, "CLI and refusals"]

## Samples

Lampiran ini tidak punya sample.

## Cek

1. Dari akar repositori, jalankan `./task gate`. Harapan: kode keluar 0.
2. Jalankan `$BLOOD guide ownership`. Harapan: outputnya memuat bagian `Words`.

## Chapter checklist

draft 2026-12-24
