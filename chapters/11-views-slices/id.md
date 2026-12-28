---
chapter: 11
title: Views and Slices
job: Borrow part of a value with `s[a..b]` and `view T`, keep the lender alive, and turn a view into an owner with `.to_owned()` or `.clone()`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/11-views-slices/views.blood"]
glossary_added: ["view", "slice", "lender", "owner"]
---

# View dan Slice

## Untuk apa bab ini

Bab ini meminjam sebagian nilai dengan `s[a..b]` dan `view T`, lalu mengubah view menjadi owner dengan `.to_owned()` atau `.clone()`. Bab 10 menyediakan borrow, `mut`, dan `move`.

## View dan slice

Slice `s[a..b]` adalah view ke lender-nya. Pada `str`, tipenya `view str`. [Verified at the pin: guide bytes, "Views and slices"; Verified at the pin: guide ownership, "Words"; Verified at the pin: guide std, "str/std.text"]

Sample menulis `let w: view str = s[0..2]`. [Verified at the pin: sample views.blood]

Parameter `view T` meminjam nilai tanpa mengambil ownership. Sample menulis `pub fn width(w: view str)` dan `pub fn qty_of(l: view Line)`. [Verified at the pin: guide ownership, "Words"; Verified at the pin: sample views.blood]

Fungsi dengan `-> view str` mengembalikan pinjaman ke storage parameter-nya. Sample `head(s: str) -> view str` mengembalikan `s[0..2]`, dan `head("blood-id")` mencetak `bl`. [Verified at the pin: guide ownership, "Words"; Verified at the pin: sample views.blood]

Sample mencetak `width=3` untuk `width(text[0..3])` dan `qty=5` untuk `qty_of(l)`. [Verified at the pin: sample views.blood]

## Mengubah view menjadi owner

`.to_owned()` mengubah `view str` atau `view T` menjadi owner. Slice memakai `.to_vec()`. [Verified at the pin: guide ownership, "Words"]

Fungsi sample `owned_head` mengambil `str`, membuat slice `view str` dengan `s[0..2]`, dan mengembalikan `str` milik sendiri dengan `.to_owned()`. Baris `tail=bl` menunjukkan hasilnya. [Verified at the pin: sample views.blood; Verified at the pin: guide ownership, "Clone ladder"]

## Sample

Sample ada di `samples/11-views-slices/views.blood`:

```blood
// Syntax source: docs/guide/ownership.md and docs/guide/bytes.md at commit 427981f, and blood guide std (served by the pinned binary).
namespace views_demo

pub struct Line {
    qty: u64
}

/// A `view str` parameter borrows its caller's text.
pub fn width(w: view str) -> u64 { w.len() }

/// A `view T` parameter borrows its caller's value.
pub fn qty_of(l: view Line) -> u64 { l.qty }

/// A slice is a view into the lender.
pub fn head(s: str) -> view str { s[0..2] }

/// `.to_owned()` turns a view into an owned value.
pub fn owned_head(s: str) -> str {
    let w: view str = s[0..2]
    w.to_owned()
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let text = "blood-id"
    let l = Line { qty: 5 }
    let tail = owned_head(text)
    std.sys.Stdio.write_out("head=${head(text)} width=${width(text[0..3])}\n")?
    std.sys.Stdio.write_out("qty=${qty_of(l)}\n")?
    std.sys.Stdio.write_out("tail=$tail\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/11-views-slices/views.blood
```

## Samples

- `samples/11-views-slices/views.blood`, stdout dari `$BLOOD run`:

  ```text
  head=bl width=3
  qty=5
  tail=bl
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/11-views-slices/views.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Lender harus tetap hidup selama view hidup. Aturan 9, 11, 12, dan 14 di kartu ownership membahas view dan lender-nya. [Verified at the pin: guide ownership, "Rules (refusal)"]

9. View yang dikembalikan membawa origins dari sumbernya. Local tidak boleh lolos (`view_escapes`). [Verified at the pin: guide ownership, "Rules (refusal)"]
11. Field `view T` menjaga lender tetap hidup saat holder dipindah atau di-clone. [Verified at the pin: guide ownership, "Rules (refusal)"]
12. `Vec<view str>` diterima (`std.text.split_views`). `Vec<str>` tidak pernah berupa view. [Verified at the pin: guide ownership, "Rules (refusal)"]
14. View tidak boleh hidup lebih lama dari blok lender-nya. [Verified at the pin: guide ownership, "Rules (refusal)"]

`view_escapes` adalah penolakan untuk view yang lolos dari lender-nya. [Verified at the pin: guide ownership, "Rules (refusal)"]

Slice `s[a..b]` pada `str` trap dengan `utf8_boundary` bila batasnya bukan batas karakter. [Verified at the pin: guide std, "str/std.text"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/11-views-slices/views.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/11-views-slices/views.blood`. Harapan: tiga baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
