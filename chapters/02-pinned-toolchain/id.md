---
chapter: 02
title: The Pinned Toolchain
job: Install the pinned Blood toolchain, and show how ./task verify proves the samples.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: ["samples/02-pinned-toolchain/hello.blood"]
glossary_added: []
---

# Toolchain yang Disematkan

## Untuk apa bab ini

Bab ini memasang toolchain Blood yang disematkan dan menjalankan satu sample. Bab ini juga menunjukkan cara `./task verify` memeriksa setiap sample. Jalankan bab ini sekali. Bab-bab berikutnya mengasumsikan `./task verify` mencetak `SUMMARY n/n passed, 0 failed`.

## Pasang toolchain yang disematkan

Jalankan perintah ini. Installer diambil dari commit `37743b7`, bukan dari cabang `HEAD` yang bisa berubah. [Verified at the pin: tools/install/install.sh at 37743b7]

```sh
curl -fsSL -o /tmp/blood-install.sh https://raw.githubusercontent.com/anomalyco/blood/37743b769c9addf5c6ed0357caede6d6e8979992/tools/install/install.sh
sh /tmp/blood-install.sh --version 0.0.21
~/.blood/bin/blood --version
```

Installer menaruh toolchain di `~/.blood`. Installer tidak mengubah profil shell Anda. Installer mencetak baris `PATH`. Tambahkan baris itu sendiri bila Anda ingin mengetik `blood` tanpa path lengkap. [Verified at the pin: tools/install/install.sh at 37743b7]

Perintah terakhir mencetak baris versi. Bagian awalnya adalah `blood 0.0.21`. Hash di dalam kurung adalah pertanyaan terbuka, yang dijelaskan di bab 1. [Verified at the pin: run in this batch, $BLOOD --version]

```text
blood 0.0.21 (#6a1e4800, store vintage #84dcf744)
```

## Atur path toolchain

Atur `BLOOD_HOME` bila toolchain tidak ada di `~/.blood`. `./task verify` membaca `$BLOOD_HOME/bin/blood`. Bila `BLOOD_HOME` tidak diatur, skrip memakai `~/.blood`.

## Perintah yang dipakai buku ini

`blood --help` mencantumkan perintah utamanya. Buku ini memakai lima di antaranya: [Verified at the pin: run in this batch, $BLOOD --help]

| Aksi | Perintah |
| --- | --- |
| Membuat paket | `blood new [PATH]` |
| Memeriksa paket atau path | `blood check [PATH\|SYM...]` |
| Membangun entry | `blood build [ENTRY]` |
| Menjalankan entry atau skrip | `blood run [ENTRY \| FILE.blood]` |
| Menjalankan test | `blood test [TARGET...]` |

Perintah untuk membuat paket adalah `blood new`. Output `blood --help` tidak punya perintah `create`. [Verified at the pin: run in this batch, $BLOOD --help]

`blood guide language` menyatakan bahwa setiap berkas `.blood` termasuk satu paket. Buku ini memakai ekstensi `.blood` untuk setiap sample. [Verified at the pin: guide language, "Blood Language"]

## Sample

Sample ada di `samples/02-pinned-toolchain/hello.blood`:

```blood
// Syntax source: skills/blood/examples/hello.blood at commit 37743b7.
namespace hello

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from Blood 0.0.21\n")?
}
```

Contoh upstream pada commit `37743b7` juga mendefinisikan fungsi `greet` dan blok `test`. Sample ini tidak memuat keduanya. Sample ini mempertahankan syntax `main` dan mencetak satu baris tetap. [Verified at the pin: skills/blood/examples/hello.blood at 37743b7]

Jalankan:

```sh
~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood
```

Outputnya:

```text
hello from Blood 0.0.21
```

## Cara `./task verify` memeriksa sample

Skrip `tools/verify-samples.sh` melakukan pemeriksaan dalam empat langkah:

1. Skrip menjalankan `$BLOOD_HOME/bin/blood --version`. Bila binary tidak ada, atau versinya tidak memuat `0.0.21`, skrip keluar dengan kode 2.
2. Skrip mencari setiap berkas di bawah `samples/*/`. Bila tidak ada berkas sample, skrip keluar dengan kode 1, jadi run kosong tidak pernah lulus.
3. Skrip menjalankan setiap berkas dengan `blood run` dan mencetak `PASS <path> exit=0` atau `FAIL <path> exit=<n>`.
4. Skrip mencetak `SUMMARY <passed>/<total> passed, <failed> failed`.

Untuk setiap `package.blood` di kedalaman 3, skrip menjalankan `blood check`, `blood test`, dan `blood run` di akar paket. Setiap langkah adalah satu baris di ringkasan.

Skrip hanya memeriksa kode keluar. Skrip tidak membandingkan teks yang dicetak. Sample yang harus mencetak output persis memerlukan pemeriksaan terpisah.

Pada setup yang benar, output-nya berupa kutipan dari output lengkap:

```text
PASS samples/02-pinned-toolchain/hello.blood exit=0
SUMMARY 23/23 passed, 0 failed
```

## Samples

- `samples/02-pinned-toolchain/hello.blood`, dibuktikan oleh `tools/verify-samples.sh`:

  ```text
  PASS samples/02-pinned-toolchain/hello.blood exit=0
  ```

## Cek

1. Jalankan `~/.blood/bin/blood --version`. Outputnya diawali dengan `blood 0.0.21`. Versi lain bukan pin.
2. Dari akar repositori ini, jalankan `./task verify`. Harapan: `PASS` untuk `samples/02-pinned-toolchain/hello.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
3. Jalankan `~/.blood/bin/blood run samples/02-pinned-toolchain/hello.blood`. Harapan: outputnya `hello from Blood 0.0.21` dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
