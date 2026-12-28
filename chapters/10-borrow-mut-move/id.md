---
chapter: 10
title: Borrow, mut, and move
job: Read a parameter as a borrow, mark `mut` and `move` at the definition and the call site, and copy only with `.clone()`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/10-borrow-mut-move/ownership.blood"]
glossary_added: ["read borrow", "exclusive borrow", "move", "clone"]
---

# Pinjam, mut, dan move

## Untuk apa bab ini

Bab ini membaca parameter sebagai borrow, menulis `mut` dan `move` di definisi dan di call site, serta menyalin nilai dengan `.clone()`. Bab 9 menyediakan fungsi dan method.

## Call site

Parameter dengan `x: T` biasa adalah read borrow. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: sample ownership.blood]

Fungsi sample `size(v: Vec<u64>)` membaca `xs` tanpa mengambil ownership. `size(xs)` mencetak `3`. [Verified at the pin: sample ownership.blood]

Parameter dengan `mut x: T` adalah exclusive borrow, dan fungsi boleh menulis ke sana. Tulis `mut` di definisi dan di call site. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: guide language, "Types & ownership"]

Di sample, `bump(mut n)` mengubah `n` dari `4` menjadi `5`. [Verified at the pin: sample ownership.blood]

Parameter dengan `move x: T` mengambil ownership. Tulis `move` di definisi dan di call site. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: guide language, "Types & ownership"]

Sample memanggil `take(move xs)`, dan hasilnya mencetak `3`. [Verified at the pin: sample ownership.blood]

## Clone dan copy

Nilai dengan `@derive(Copy)` menyalin saat assignment. Nilai tanpa `Copy` pindah secara default, dan `.clone()` menduplikasi owner. [Verified at the pin: guide language, "Types & ownership"; Verified at the pin: guide ownership, "Words"]

Struct sample `Label` tidak memakai derive `Copy`. `a.clone()` membuat `b`, dan `a.text` serta `b.text` sama-sama mencetak `blood`. [Verified at the pin: sample ownership.blood; Verified at the pin: guide ownership, "Clone ladder"]

Clone ladder dimulai dengan borrow: `view`, `get_view`, `get_view_str`, dan `view_of`. Berikutnya ia memakai `move` ke sink satu pemanggil. Lalu ia memakai `.to_owned()` atau `.to_vec()` untuk view, dan `.clone()` untuk owner. [Verified at the pin: guide ownership, "Clone ladder"]

## Pernyataan tentang memory safety

README mencantumkan memory safety sebagai fitur: "Blood checks ownership at compile time, with no garbage collector and no lifetime parameters." [Stated by the project: README.md at 427981f]

`.github/SECURITY.md` di pin menyatakan ownership checker masih early pre-alpha dan "still accepts some unsafe programs". [Verified at the pin: .github/SECURITY.md at 427981f]

Bab ini mengutip kedua pernyataan itu dan tidak membuat klaim yang lebih kuat. [Verified at the pin: .github/SECURITY.md at 427981f; Verified at the pin: sample ownership.blood]

## Sample

Sample ada di `samples/10-borrow-mut-move/ownership.blood`:

```blood
// Syntax source: docs/guide/ownership.md and skills/blood/examples/tour.blood at commit 427981f.
namespace ownership_demo

pub struct Label {
    text: str
}

/// A read parameter borrows the caller's value.
pub fn size(v: Vec<u64>) -> u64 { v.len() }

/// `mut` at the definition takes an exclusive borrow.
pub fn bump(mut n: u64) { n += 1 }

/// `move` at the definition takes ownership.
pub fn take(move v: Vec<u64>) -> u64 { v.len() }

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let xs: Vec<u64> = [1, 2, 3]
    let n = 4
    bump(mut n)
    let a = Label { text: "blood" }
    let b = a.clone()
    std.sys.Stdio.write_out("size=${size(xs)}\n")?
    std.sys.Stdio.write_out("n=$n\n")?
    std.sys.Stdio.write_out("a=${a.text}\n")?
    std.sys.Stdio.write_out("b=${b.text}\n")?
    std.sys.Stdio.write_out("taken=${take(move xs)}\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/10-borrow-mut-move/ownership.blood
```

## Samples

- `samples/10-borrow-mut-move/ownership.blood`, stdout dari `$BLOOD run`:

  ```text
  size=3
  n=5
  a=blood
  b=blood
  taken=3
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/10-borrow-mut-move/ownership.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Kartu ownership mencantumkan aturan 1 sampai 14 di bawah "Rules (refusal)", dan bab ini hanya mengajarkan aturan 1 sampai 8. Buku ini tidak menjalankan sample yang melanggar aturan itu. [Verified at the pin: guide ownership, "Rules (refusal)"]

1. Call menyatakan akses. Argumen `mut` langsung di posisi 0 dievaluasi lebih dulu, seperti `v.push(v.len())`; sisanya memesan (`call_aliases`, `aliased_call_arguments`). [Verified at the pin: guide ownership, "Rules (refusal)"]
2. `move s` hilang sampai diberi nilai lagi (`use_after_move`). Satu field boleh pindah sendiri; isi ulang sebelum memakai struct utuh. [Verified at the pin: guide ownership, "Rules (refusal)"]
3. Loan berakhir pada pemakaian terakhir holder. [Verified at the pin: guide ownership, "Rules (refusal)"]
4. View yang hidup menghalangi penulisan ke tempatnya; field saudara tetap dapat ditulis (`live_view`). [Verified at the pin: guide ownership, "Rules (refusal)"]
5. Panggilan `mut` hanya bertentangan dengan tempat yang diubah callee. [Verified at the pin: guide ownership, "Rules (refusal)"]
6. `rows[i].n = ..` menulis di tempat; `let r = rows[i]` membuat view (`live_view`). [Verified at the pin: guide ownership, "Rules (refusal)"]
7. Tempat `mut` kosong di antara statement dan penuh saat keluar (`mut_place_empty`). [Verified at the pin: guide ownership, "Rules (refusal)"]
8. Salin dari elemen, jangan pindahkan (`move_from_index`); bit biasa boleh pindah. [Verified at the pin: guide ownership, "Rules (refusal)"]

Kode penolakan ini termasuk `use_after_move`, `live_view`, `moved_read_param`, dan `cannot_mutate_immutable_borrow`. [Verified at the pin: guide ownership, "Call sites"; Verified at the pin: guide ownership, "Rules (refusal)"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/10-borrow-mut-move/ownership.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/10-borrow-mut-move/ownership.blood`. Harapan: lima baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
