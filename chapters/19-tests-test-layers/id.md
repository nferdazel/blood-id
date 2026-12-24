---
chapter: 19
title: Tests and Test Layers
job: Write `test` blocks with `assert`, replace host services with test layers such as `std.sys.MemFs`, and run them with `blood test`.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: planned
tech_review:
editorial_pass:
samples: []
glossary_added: []
---

# Test dan Lapisan Test

## Untuk apa bab ini

Bab ini membahas blok test, assertion, lapisan test, dan perintah `blood test`. Bab 14 menyediakan `provide`, dan bab 18 menyediakan paket. Bab ini tidak punya sample, karena verifier hanya menjalankan berkas tunggal. Setiap klaim tentang blok test, lapisan test, dan `blood test` ada di bagian "Tidak dijalankan oleh buku ini".

## Blok test dan `assert`

Blok `test` memeriksa perilaku dengan `assert`. Aturannya ada di bagian "Tidak dijalankan oleh buku ini".

## Lapisan test

Lapisan test mengganti host service, seperti `std.sys.MemFs`. Lapisannya ada di bagian "Tidak dijalankan oleh buku ini".

## Jalankan test dengan `blood test`

`blood test` menjalankan test. Flag-nya ada di bagian "Tidak dijalankan oleh buku ini".

## Samples

Bab ini belum punya sample.

## Tidak dijalankan oleh buku ini

`test "name" { ... }` di `*_tests.blood` adalah blok test di batch `tests`. Blok itu mengizinkan `provide { ... }` dan `?`. [Verified at the pin: guide testing, "Tests and assertions"]

`assert <bool>` memakai `RecordAsserts` di test. Sebuah helper yang memakainya membutuhkan `needs { std.test.Asserts }`. Di tempat lain `assert` trap. Perbandingan `a == b` bisa menampilkan kedua nilai. [Verified at the pin: guide testing, "Tests and assertions"]

Helper-nya adalah `std.test.assert_eq(label, got, want)` dan `fail_msg(label)`. `dbg(expr)` mengembalikan nilai lalu mencetak ke stderr. Di Wasm fungsi ini tidak melakukan apa pun, dan di `--release` ia dibuang dengan `dbg_in_release`. [Verified at the pin: guide testing, "Tests and assertions"]

`provide { std.sys.MemFs }` menyimpan `std.sys.Fs` di memori. `std.r#test.MemFs.new()` yang dimiliki punya `write`, `read_text`, `list`, dan `remove_tree`. [Verified at the pin: guide testing, "Test layers"]

`std.r#test.TempDir` adalah lapisan disk linear. Method `new()`, `with_prefix(p)`, dan `new_in(base, p)` membutuhkan `Fs`, dan dua yang pertama juga membutuhkan `Env`. Ketiganya gagal dengan `IoError`. Lapisan ini juga punya `t.path()`, `t.join(rel)`, `close(move t)`, dan `keep(move t) -> str`. [Verified at the pin: guide testing, "Test layers"]

Setiap `provide` mendapat state baru untuk `std.sys.Clock.Test`, `Env.Test`, dan `Stdio.Capture`. Kontrolnya adalah `Clock.TestControl`, `Env.TestControl`, dan `Stdio.CaptureControl`. [Verified at the pin: guide testing, "Test layers"]

Lapisan stateless adalah `Clock.Fixed`, `Stdio.{Null,BrokenPipe,Full}`, `Random.Fixed`, dan `Fs.Empty`. [Verified at the pin: guide testing, "Test layers"]

Taruh test di sibling `foo_tests.blood`. Nama `*_spec.blood` dan `tests.blood`, serta blok `test` inline, juga bisa. Tanpa `batches`, berkas test masuk batch sendiri yang dilewati build. [Verified at the pin: guide packages, "Workspace and tests"]

Dengan `batches`, deklarasikan `Batch { name: "tests", marks: [.Test, .Leaf], include: [...], exclude: [...] }`. Batch pertama yang cocok dengan sebuah berkas mengklaimnya. [Verified at the pin: guide packages, "Workspace and tests"]

`TARGET...` menjalankan sibling `*_tests.blood` dan pemanggil 1-hop untuk berkas non-test. `--all-reaching` memperluas himpunannya. [Verified at the pin: guide testing, "`blood test` flags"]

`-k TEXT` menyaring test berdasarkan nama, dan `--list` hanya menampilkannya. [Verified at the pin: guide testing, "`blood test` flags"]

`--replay TOKEN` memutar ulang token `bt1_`. [Verified at the pin: guide testing, "`blood test` flags"]

`--dev` adalah default dengan `-O0`. `--release` memakai `-O3`. [Verified at the pin: guide testing, "`blood test` flags"]

`--show-output`, `--slowest N`, `--last`, `--failed`, dan `--update` mengatur output dan laporan eksekusi. `--update` dapat mengubah berkas sumber. [Verified at the pin: guide testing, "`blood test` flags"]

`blood test` keluar dengan kode `2` bila tidak ada test yang cocok. [Verified at the pin: guide testing, "`blood test` flags"]

Di luar pohon `package.blood` atau `workspace.blood`, `check`, `test`, dan `build` keluar dengan kode 2 dan `no_project`. [Verified at the pin: guide traps, "CLI and refusals"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `SUMMARY 17/17 passed, 0 failed`, kode keluar 0.
2. Jalankan `./task check`. Harapan: kode keluar 0, dan kedua edisi dirender.

## Chapter checklist

draft 2026-12-24
