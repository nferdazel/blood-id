---
chapter: 05
title: Strings and Interpolation
job: Build `str` values with `"$name"` and `"${expr}"`, append with `push`, and call the everyday `str` methods.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/05-strings-interpolation/strings.blood"]
glossary_added: ["string interpolation", "raw string"]
---

# String dan Interpolasi

## Untuk apa bab ini

Bab ini menyusun nilai `str` dengan interpolasi dan `push`, lalu memanggil method `str` sehari-hari. Bab 4 menyediakan angka untuk interpolasi.

## Interpolasi dan escape

Sebuah `str` menyimpan teks. Tulis `"$name"` untuk menyisipkan binding. Tulis `"${expr}"` untuk ekspresi yang lebih panjang; misalnya, `"len ${name.len()}"` menyisipkan panjang teks. [Verified at the pin: sample strings.blood; Verified at the pin: guide language, "Types & ownership"]

Tipe yang dipakai dalam interpolasi harus mengimplementasikan `Show`. [Verified at the pin: guide language, "Types & ownership"]

Tulis `$$` untuk tanda dolar literal. Bentuk raw string adalah `r#"..."#`. Di sample, `r#"a\nb"#` mencetak dua karakter `\` dan `n`. [Verified at the pin: sample strings.blood; Verified at the pin: guide language, "Types & ownership"]

## Push dan method string

`s.push(t)` menambahkan teks `t` ke `s`. [Verified at the pin: sample strings.blood; Verified at the pin: guide language, "Types & ownership"]

Operator `+` tidak menyambung string. [Verified at the pin: guide language, "Types & ownership"]

Sample memanggil `len()`, `starts_with()`, dan `replace()` pada sebuah `str`. [Verified at the pin: sample strings.blood]

Method umum mencakup `.len()`, `.starts_with(str)`, dan `.replace(str, str)`. [Verified at the pin: guide std, "str/std.text"]

## Sample

Sample ada di `samples/05-strings-interpolation/strings.blood`:

```blood
// Syntax source: skills/blood/examples/hello.blood at commit 427981f.
namespace strings_demo

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let name = "ada"
    let plain = "$name"
    let long = "len ${name.len()}"
    let money = "$$5"
    let raw = r#"a\nb"#
    let text = "blood"
    text.push("!")
    let length = text.len()
    let starts = text.starts_with("blood")
    let replaced = text.replace("blood", "red")
    std.sys.Stdio.write_out("plain=$plain\n")?
    std.sys.Stdio.write_out("long=$long\n")?
    std.sys.Stdio.write_out("money=$money\n")?
    std.sys.Stdio.write_out("raw=$raw\n")?
    std.sys.Stdio.write_out("text=$text\n")?
    std.sys.Stdio.write_out("length=$length\n")?
    std.sys.Stdio.write_out("starts=$starts\n")?
    std.sys.Stdio.write_out("replaced=$replaced\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/05-strings-interpolation/strings.blood
```

## Samples

- `samples/05-strings-interpolation/strings.blood`, stdout dari `$BLOOD run`:

  ```text
  plain=ada
  long=len 3
  money=$5
  raw=a\nb
  text=blood!
  length=6
  starts=true
  replaced=red!
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/05-strings-interpolation/strings.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Blood tidak punya tipe `String` dan tidak punya tipe `Substring`. Gunakan `str` atau `std.bytes.Bytes`. [Verified at the pin: guide traps, "Not here yet"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/05-strings-interpolation/strings.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/05-strings-interpolation/strings.blood`. Harapan: delapan baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
