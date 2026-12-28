---
chapter: 12
title: Linear Values and defer
job: Consume a `linear` value exactly once, and release resources on every exit with `defer` and on failure with `errdefer`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/12-linear-defer/cleanup.blood"]
glossary_added: ["linear", "defer", "errdefer"]
---

# Nilai Linear dan defer

## Untuk apa bab ini

Bab ini memakai nilai `linear` tepat satu kali. Bab ini juga melepas resource dengan `defer` pada setiap keluar, dan dengan `errdefer` hanya saat gagal. Bab 11 menyediakan view dan slice.

## Nilai linear

Nilai `linear` dipakai satu kali. Pemakaian yang tidak ada ditolak dengan `linear_not_consumed`. [Verified at the pin: guide ownership, "Linear types"]

Kartu ownership mencantumkan `std.os.Fd` sebagai tipe linear, bersama `DirFd`, `Task<T, E>`, dan `kv.KvDb`. [Verified at the pin: guide ownership, "Linear types"]

Fungsi sample `write_note` membuka `std.os.Fd` di bawah `std.sys.MemFs`. Fungsi ini memakai deskriptor satu kali dengan `defer std.sys.Fs.close_quiet(move fd)`. [Verified at the pin: sample cleanup.blood]

Sample membaca `/note.txt` di bawah `std.sys.MemFs` dan mencetak `note=cleanup`. [Verified at the pin: sample cleanup.blood]

## defer dan errdefer

`defer action` berjalan dengan urutan terbalik saat fallthrough, `return`, `?`, `fail`, `break`, dan `continue`. Trap melewati `defer`. [Verified at the pin: guide effects, "defer and errdefer"]

Fungsi sample `logged` mendaftarkan dua `defer`, yaitu `log.push(1)` dan `log.push(2)`. Fungsi `main` mencetak urutannya sebagai `log=2 1`. [Verified at the pin: guide effects, "defer and errdefer"; Verified at the pin: sample cleanup.blood]

`errdefer action` berjalan hanya saat gagal, dan tidak boleh gagal. [Verified at the pin: guide effects, "defer and errdefer"]

Fungsi sample `logged` juga mendeklarasikan `errdefer log.push(3)`. Sample memanggil `logged(mut log, false)`, jadi jalur gagal tidak dijalankan. [Verified at the pin: sample cleanup.blood]

## Sample

Sample ada di `samples/12-linear-defer/cleanup.blood`:

```blood
// Syntax source: docs/guide/ownership.md, docs/guide/effects.md, and skills/blood/examples/defer.blood at commit 427981f.
namespace linear_defer_demo

/// `defer` actions run in reverse order on a normal exit.
pub fn logged(mut log: Vec<u64>, should_fail: bool) fails { std.NotFound } {
    defer log.push(1)
    defer log.push(2)
    errdefer log.push(3)
    if should_fail { fail std.NotFound {} }
}

/// A `std.os.Fd` is `linear`. `close_quiet` consumes it once.
fn write_note(path: str, text: str) needs { std.sys.Fs } fails { std.sys.IoError } {
    let fd: std.os.Fd = std.sys.Fs.open(path, std.sys.OpenHow.Truncate)?
    defer std.sys.Fs.close_quiet(move fd)
    std.sys.Fs.write_all(fd, text)?
}

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError, std.Malformed, std.NotFound } {
    let log: Vec<u64> = []
    logged(mut log, false)?
    provide { std.sys.MemFs } {
        write_note("/note.txt", "cleanup")?
        std.sys.Stdio.write_out("note=${std.sys.Fs.read_text("/note.txt")?}\n")?
    }
    std.sys.Stdio.write_out("log=${log[0]} ${log[1]}\n")?
}
```

Sample tidak memakai blok `test`. [Verified at the pin: sample cleanup.blood]

Jalankan:

```sh
$BLOOD run samples/12-linear-defer/cleanup.blood
```

## Samples

- `samples/12-linear-defer/cleanup.blood`, stdout dari `$BLOOD run`:

  ```text
  note=cleanup
  log=2 1
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/12-linear-defer/cleanup.blood exit=0
  ```

Sample memanggil `logged` dengan `should_fail` false. `errdefer` tidak berjalan pada run sample ini. [Verified at the pin: sample cleanup.blood]

## Tidak dijalankan oleh buku ini

`linear_not_consumed` adalah penolakan untuk nilai `linear` yang tidak dipakai. [Verified at the pin: guide ownership, "Linear types"]

`jump_out_of_defer` adalah penolakan untuk lompatan keluar dari `defer`, termasuk `?` early return. [Verified at the pin: guide effects, "defer and errdefer"]

`errdefer` berjalan saat gagal. Sample tidak mengambil jalur gagal, jadi buku ini tidak menunjukkan run tersebut. [Verified at the pin: guide effects, "defer and errdefer"]

Berkas upstream `defer.blood` membuktikan klaimnya di blok `test`. Verifier buku menjalankan `blood run` dan tidak menjalankan blok `test`. [Verified at the pin: skills/blood/examples/defer.blood at 427981f]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/12-linear-defer/cleanup.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/12-linear-defer/cleanup.blood`. Harapan: dua baris di bagian Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
