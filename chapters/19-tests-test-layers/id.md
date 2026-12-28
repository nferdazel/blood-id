---
chapter: 19
title: Tests and Test Layers
job: Write `test` blocks with `assert`, replace host services with test layers such as `std.sys.MemFs`, and run them with `blood test`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/19-tests-test-layers/memfs_pkg"]
glossary_added: []
---

# Test dan Lapisan Test

## Untuk apa bab ini

Bab ini membahas blok test, assertion, lapisan test, dan perintah `blood test`. Bab 14 menyediakan `provide`, dan bab 18 menyediakan paket. Sample bab ini adalah paket dengan satu blok test.

## Blok test dan `assert`

Blok `test` memeriksa perilaku dengan `assert`. Sample punya blok test inline yang memeriksa nilai hasil baca dari memory file system. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

## Lapisan test

Lapisan test mengganti host service, seperti `std.sys.MemFs`. `provide { std.sys.MemFs }` menyimpan `std.sys.Fs` di memori. [Verified at the pin: guide testing, "Test layers"]

Di blok test sample, `provide { std.sys.MemFs }` menulis `/note.txt`, membacanya kembali dengan `read_text`, lalu memeriksa nilainya dengan `assert`. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

## Jalankan test dengan `blood test`

`blood test` menjalankan test. Pada paket sample, `blood test` keluar dengan kode 0 dan menjalankan satu test. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

## Samples

Sample ada di paket `samples/19-tests-test-layers/memfs_pkg`:

```blood
// package.blood
Package {
    name: "memfs_pkg"
    entry: "memfs_pkg.main"
}
```

```blood
// src/memfs_pkg.blood
// Syntax source: docs/guide/testing.md and skills/blood/examples/memfs.blood at commit 427981f, and blood guide std (served by the pinned binary).
namespace memfs_pkg

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from memfs_pkg\n")?
}

test "memfs round trip" {
    provide { std.sys.MemFs } {
        std.sys.Fs.write("/note.txt", b"hi")?
        assert std.sys.Fs.read_text("/note.txt")? == "hi"
    }
}
```

Dari akar paket, `$BLOOD check`, `$BLOOD test`, dan `$BLOOD run` masing-masing keluar dengan kode 0. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

- `$BLOOD run`, stdout:

  ```text
  hello from memfs_pkg
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/19-tests-test-layers/memfs_pkg check exit=0
  PASS samples/19-tests-test-layers/memfs_pkg test exit=0
  PASS samples/19-tests-test-layers/memfs_pkg run exit=0
  ```

## Tidak dijalankan oleh buku ini

Blok test di `*_tests.blood` mengizinkan `provide { ... }` dan `?`. [Verified at the pin: guide testing, "Tests and assertions"]

`assert` memakai pemeriksaan bawaan di test, atau dengan `std.test.Asserts` lewat `needs` atau `provide` leksikal. Di tempat lain `assert` trap. Perbandingan `a == b` bisa menampilkan kedua nilai. [Verified at the pin: guide testing, "Tests and assertions"]

Helper-nya adalah `std.test.assert_eq(label, got, want)` dan `fail_msg(label)`. `dbg(expr)` mengembalikan nilai. Fungsi ini mencetak ke stderr, kecuali di Wasm atau di `--release`. [Verified at the pin: guide testing, "Tests and assertions"]

`std.r#test.MemFs.new()` yang dimiliki punya `write`, `read_text`, `list`, dan `remove_tree`. [Verified at the pin: guide testing, "Test layers"]

`std.r#test.TempDir` adalah lapisan linear. Method `new()`, `with_prefix(p)`, dan `new_in(base, p)` membutuhkan `Fs`, dan dua yang pertama juga membutuhkan `Env`. Ketiganya gagal dengan `IoError`. Lapisan ini juga punya `t.path()`, `t.join(rel)`, `close(move t)`, dan `keep(move t) -> str`. [Verified at the pin: guide testing, "Test layers"; Verified at the pin: std/test/temp_dir.blood at 427981f]

Setiap `provide` mendapat state baru untuk `std.sys.Clock.Test`, `Env.Test`, dan `Stdio.Capture`. Kontrolnya adalah `Clock.TestControl`, `Env.TestControl`, dan `Stdio.CaptureControl`. [Verified at the pin: guide testing, "Test layers"]

Lapisan stateless adalah `Clock.Fixed`, `Stdio.{Null,BrokenPipe,Full}`, `Random.Fixed`, dan `Fs.Empty`. [Verified at the pin: guide testing, "Test layers"]

Taruh test di sibling `foo_tests.blood`. Nama `*_spec.blood` dan `tests.blood`, serta blok `test` inline, juga bisa. Tanpa `batches`, berkas test masuk batch sendiri yang dilewati build. [Verified at the pin: guide packages, "Workspace and tests"]

Dengan `batches`, deklarasikan `Batch { name: "tests", marks: [.Test, .Leaf], include: [...], exclude: [...] }`. Batch pertama yang cocok dengan sebuah berkas mengklaimnya. [Verified at the pin: guide packages, "Workspace and tests"]

`TARGET...` menjalankan sibling `*_tests.blood` dan pemanggil 1-hop untuk berkas non-test. `--all-reaching` memperluas himpunannya. [Verified at the pin: guide testing, "`blood test` flags"]

`-k TEXT` menyaring test berdasarkan nama, dan `--list` hanya menampilkannya. [Verified at the pin: guide testing, "`blood test` flags"]

`--replay TOKEN` memutar ulang token `bt1_`. [Verified at the pin: guide testing, "`blood test` flags"]

`--dev` adalah default dengan `-O0`. `--release` memakai `-O3`. `--guard`, `--asan`, `--tsan`, dan `--ubsan` menyertainya. [Verified at the pin: guide testing, "`blood test` flags"]

`--show-output`, `--slowest N`, `--last`, `--failed`, dan `--update` mengatur output dan laporan eksekusi. `--update` dapat mengubah berkas sumber. [Verified at the pin: guide testing, "`blood test` flags"]

`blood test` keluar dengan kode `2` bila tidak ada test yang cocok. [Verified at the pin: guide testing, "`blood test` flags"]

Di luar pohon `package.blood` atau `workspace.blood`, `check`, `test`, dan `build` keluar dengan kode 2 dan `no_project`. [Verified at the pin: guide traps, "CLI and refusals"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: baris `SUMMARY` terakhir yang berakhir dengan `0 failed`, kode keluar 0.
2. Jalankan `./task check`. Harapan: kode keluar 0, dan kedua edisi dirender.

## Chapter checklist

draft 2026-12-24
