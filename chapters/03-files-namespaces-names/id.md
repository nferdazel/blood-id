---
chapter: 03
title: Files, Namespaces, and Names
job: Place code in a `namespace`, reach other items by dot path without imports, and declare mutable `let` bindings.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review:
editorial_pass:
samples: ["samples/03-files-namespaces-names/names.blood"]
glossary_added: ["namespace", "dot path", "binding"]
---

# Berkas, Namespace, dan Nama

## Untuk apa bab ini

Bab ini menunjukkan cara berkas Blood mendeklarasikan namespace, menjangkau item lain lewat dot path, dan mengikat nilai yang bisa diubah dengan `let`. Bab ini juga memberi aturan kapitalisasi nama. Bab 2 menyediakan toolchain dan sample runner.

## Berkas dan namespace

Satu berkas `.blood` termasuk satu paket. Baris `namespace a.b` memulai sebuah namespace. Namespace itu berlaku sampai baris `namespace` berikutnya atau sampai akhir berkas. [Verified at the pin: guide language, "Blood Language"]

Dot path menamai item di sebuah namespace atau paket, misalnya `shop.cart.total`. Blood tidak punya pernyataan import, dan Blood menulis path dengan titik, bukan `::`. [Verified at the pin: guide language, "Blood Language"; Verified at the pin: guide traps, "Not here yet"]

Di sample, `school.roll.label(name)` menjangkau `label` di berkas yang sama. [Verified at the pin: sample names.blood]

Gunakan dua garis miring untuk menulis komentar. Kartu language hanya membolehkan `//` dan `///`. [Verified at the pin: guide language, "Blood Language"]

Kartu guide language menyuruh menghilangkan `;` setelah baris `namespace`. Sample tidak memakai titik koma. [Verified at the pin: guide language, "Blood Language"]

Sebuah scratch run di batch ini menunjukkan bahwa berkas paket dengan `namespace school.roll;` juga lulus `blood check`. [Verified at the pin: run in this batch, $BLOOD check (scratch package, "namespace school.roll;")]

## Aturan penamaan

Gunakan snake_case untuk nama berkas, nama fungsi, dan nama field. Gunakan UpperCamel untuk nama tipe dan nama varian. Gunakan kebab-case untuk nama folder app dan nama paket app. Berkas test memakai akhiran `*_tests.blood`. [Verified at the pin: guide naming, "Core laws and casing"]

Tulis nama item dengan path lebih dulu, misalnya `csv.parse_row` atau `sql.Error`. [Verified at the pin: guide naming, "Core laws and casing"]

## Binding dengan let

Gunakan `let` untuk mendeklarasikan binding lokal. `let` bisa diubah, dan binding tidak punya keyword `mut`. [Verified at the pin: guide language, "Types & ownership"]

Di sample, `count = count + 1` mengubah binding `let` dari 1 menjadi 2. [Verified at the pin: sample names.blood]

## Visibilitas

Tandai export dan field yang diekspor dengan `pub`. Tandai item dan field yang disembunyikan dengan `priv`. [Verified at the pin: guide style, "Visibility"]

Sample menandai kedua fungsi dengan `pub`. [Verified at the pin: sample names.blood]

## Sample

Sample ada di `samples/03-files-namespaces-names/names.blood`:

```blood
// Syntax source: skills/blood/examples/hello.blood at commit 37743b7.
namespace school.roll

pub fn label(name: str) -> str {
    "student: $name"
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let name = "ada"
    let count: u64 = 1
    count = count + 1
    let line = school.roll.label(name)
    std.sys.Stdio.write_out("$line count=$count\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/03-files-namespaces-names/names.blood
```

## Samples

- `samples/03-files-namespaces-names/names.blood`, stdout dari `$BLOOD run`:

  ```text
  student: ada count=2
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/03-files-namespaces-names/names.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Kedua kartu guide berbeda pendapat soal visibilitas default item tanpa penanda. `blood guide language` menyatakan bahwa `pub` mengekspor item. `blood guide style` menyatakan bahwa item tanpa penanda sudah publik saat ini. Tidak ada sample di batch ini yang menyelesaikan pertanyaan itu, jadi buku ini hanya menyebut `pub` sebagai aturan gaya. [Verified at the pin: guide language, "Definitions & visibility"; Verified at the pin: guide style, "Visibility"; Open: what a bare item exports or hides]

Komentar blok dengan `/* */` menghasilkan refusal `syntax_error`. [Verified at the pin: guide traps, "CLI and refusals"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/03-files-namespaces-names/names.blood` dan `SUMMARY 4/4 passed, 0 failed`, kode keluar 0.
2. Jalankan `$BLOOD run samples/03-files-namespaces-names/names.blood`. Harapan: `student: ada count=2` dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
