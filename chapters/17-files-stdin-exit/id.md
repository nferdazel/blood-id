---
chapter: 17
title: Files, Standard Input, and Exit Codes
job: Read and write files through `std.sys.Fs`, read arguments and environment, and return an exit status from `main`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/17-files-stdin-exit/files.blood"]
glossary_added: ["file system", "memory filesystem", "exit code", "standard input"]
---

# Berkas, Input Standar, dan Kode Keluar

## Untuk apa bab ini

Bab ini membaca dan menulis berkas melalui `std.sys.Fs`, membaca argumen dan environment, lalu mengembalikan status keluar dari `main`. Bab 14 menyediakan `provide`, dan bab 16 menyediakan byte.

## Berkas melalui std.sys.Fs

`std.sys.Fs` membutuhkan `{ std.sys.Fs }` dan ada di `Host`. `read_text(str)` mengembalikan `str` dan gagal dengan `std.sys.IoError` serta `Malformed`. `read(str)` mengembalikan `Vec<u8>`. `write(str, Vec<u8>)` menulis byte. [Verified at the pin: guide std, "std.sys.Fs"]

`std.sys.Fs` juga punya `exists(str)`, `list(str)`, `make_dir_all(str)`, `open(str, OpenHow)`, dan `close(move fd)`. Semuanya gagal dengan `std.sys.IoError`. [Verified at the pin: guide std, "std.sys.Fs"]

`std.sys.write_text(path, text)` menulis teks `str`. [Verified at the pin: guide std, "std.sys.Fs"]

`std.sys.MemFs` adalah layer test untuk `std.sys.Fs`. `provide { std.sys.MemFs }` menyediakan berkas di memori tanpa penulisan berkas nyata. [Verified at the pin: guide std, "std.sys.Fs"; Verified at the pin: skills/blood/examples/memfs.blood at 427981f]

`main` pada sample memakai `provide { std.sys.MemFs, std.sys.Env.Test }`. Sample menulis `/note.txt`, membaca byte dan teks, lalu memeriksa `exists`. Outputnya `exists=true bytes=5 text=hello args=0 mode=none`. [Verified at the pin: sample files.blood]

`main` tidak mencantumkan layer yang disediakannya di `needs`-nya. `main` pada sample hanya mendeklarasikan `needs { std.sys.Stdio }`. [Verified at the pin: guide effects, "Services and provide"; Verified at the pin: sample files.blood]

## Argumen dan environment

`std.sys.Env` ada di `Host`. `Env.var(str)` mengembalikan `Option<str>`, dan `Env.arg(u64)` mengembalikan `Option<str>`. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

`std.os.args()` mengembalikan `Vec<str>` dan membutuhkan `{ std.sys.Env }`. `std.os.env(str)` mengembalikan `str`, membutuhkan `{ std.sys.Env }`, dan gagal dengan `NotFound`. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

Sample menyediakan `std.sys.Env.Test`. `std.os.args()` mengembalikan vector kosong, dan `Env.var("MODE") ?? "none"` mengembalikan `none`. Output-nya memuat `args=0 mode=none`. [Verified at the pin: sample files.blood]

## main dan kode keluar

`main` mengembalikan `()` atau status keluar `u8`-nya. Kegagalan tanpa catch mencetak `blood failure:` dan keluar dengan kode 1. Tangkap kegagalan untuk memilih kode keluar lain. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

Contoh di guide effects mendeklarasikan `pub fn main() -> u8 needs { std.sys.Stdio }` dan mengembalikan `0` atau `1` dari blok `try`. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

Sample mengikuti bentuk itu. Sample mengembalikan `0` setelah pembacaan berkas. Sample menangkap `std.sys.IoError` dengan `1` dan `std.Malformed` dengan `2`. [Verified at the pin: sample files.blood]

Sample mengembalikan `0`, dan verifier mencatat kode keluar 0. [Verified at the pin: sample files.blood]

## Input standar dilewati

Bab ini tidak membaca input standar. `std.sys.Stdio.read_in(mut b)` mengembalikan 0 di akhir input dan gagal dengan `std.sys.IoError`. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

Contoh upstream `io.blood` membaca seluruh input standar ke `std.bytes.Bytes` dengan panggilan `read_in` berulang. [Verified at the pin: skills/blood/examples/io.blood at 427981f]

Sample tidak membaca input standar. [Verified at the pin: sample files.blood]

## Sample

Sample ada di `samples/17-files-stdin-exit/files.blood`:

```blood
// Syntax source: docs/guide/effects.md and skills/blood/examples/memfs.blood at commit 427981f, and blood guide std (served by the pinned binary).
namespace files_demo

pub fn main() -> u8 needs { std.sys.Stdio } {
    provide { std.sys.MemFs, std.sys.Env.Test } {
        try {
            std.sys.Fs.write("/note.txt", b"hello")?
            let bytes = std.sys.Fs.read("/note.txt")?
            let text = std.sys.Fs.read_text("/note.txt")?
            let exists = std.sys.Fs.exists("/note.txt")?
            let args = std.os.args()
            let mode = std.sys.Env.var("MODE") ?? "none"
            let line = "exists=$exists bytes=${bytes.len()} text=$text args=${args.len()} mode=$mode\n"
            std.sys.Stdio.write_out(line)?
            0
        } catch {
            std.sys.IoError { .. } => 1,
            std.Malformed { .. } => 2,
        }
    }
}
```

Jalankan:

```sh
$BLOOD run samples/17-files-stdin-exit/files.blood
```

Sample tidak memakai stdin, jaringan, atau berkas nyata. [Verified at the pin: sample files.blood]

## Samples

- `samples/17-files-stdin-exit/files.blood`, stdout dari `$BLOOD run`:

  ```text
  exists=true bytes=5 text=hello args=0 mode=none
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/17-files-stdin-exit/files.blood exit=0
  ```

Skrip verifier `tools/verify-samples.sh` punya dua batas untuk bab ini. Kode keluar bukan nol dari `main` membuat `tools/verify-samples.sh` melaporkan `FAIL`. Pembacaan input standar bisa menggantung, karena `tools/verify-samples.sh` tidak mengalihkan input standar.

Sample memakai `provide { std.sys.MemFs }`, tidak membaca input standar, dan mengembalikan 0. [Verified at the pin: sample files.blood]

## Tidak dijalankan oleh buku ini

Kode keluar bukan nol dari `main` hanya diajarkan dari kartu effects. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]

Buku ini tidak menjalankan sample yang mengembalikan status keluar bukan nol, karena `tools/verify-samples.sh` menganggap kode keluar bukan nol sebagai `FAIL`.

`Env.arg(u64)` dan `std.os.env(str)` tidak ada di sample. Buku ini tidak menjalankan sample dengan keduanya. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/17-files-stdin-exit/files.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/17-files-stdin-exit/files.blood`. Harapan stdout: `exists=true bytes=5 text=hello args=0 mode=none`, dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
