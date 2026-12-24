---
chapter: C
title: Sources and References
job: Name the citation address, the guide cards, the upstream files, the release record, and the licences this book cites.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: []
glossary_added: []
---

# Sumber dan Referensi

## Untuk apa lampiran ini

Lampiran ini menyebut sumber yang dikutip bab-bab. Lampiran ini mendaftar alamat sitasi, kartu guide, berkas upstream, catatan rilis, dan lisensi. Lampiran ini tidak menambah klaim tentang Blood.

## Alamat sitasi

Repositori upstream adalah `anomalyco/blood` pada commit `37743b769c9addf5c6ed0357caede6d6e8979992`. Alamat berkas yang dikutip adalah `https://github.com/anomalyco/blood/blob/37743b769c9addf5c6ed0357caede6d6e8979992/<path>`. [Verified at the pin: release record v0.0.21 target_commitish]

## Kartu guide yang dipakai

Buku ini mengutip 10 dari 13 kartu guide di `docs/guide/topics.tsv` pada pin. Buku ini juga mengutip topik reserved `overview` dan `std`, yang disajikan oleh binary yang di-pin. Kartu `concurrency`, `ui`, dan `ffi` tidak dikutip.

| Topik | Judul kartu |
| --- | --- |
| `language` | Blood Language |
| `ownership` | Ownership and Memory |
| `effects` | Effects, Errors and Diagnostics |
| `bytes` | Bytes, Slices and Text |
| `packages` | Packages and First-Party Libraries |
| `concurrency` | Concurrency and Parallelism |
| `testing` | Testing and Verification |
| `ui` | Native UI and Terminal UI |
| `perf` | Performance and Profiling |
| `ffi` | FFI, C ABI and WebAssembly |
| `style` | Style and Idioms |
| `naming` | Naming (The Blood Lexicon) |
| `traps` | Traps, Gotchas and Current Gaps |

Setiap topik ada di `docs/guide/topics.tsv` pada pin. [Verified at the pin: docs/guide/topics.tsv at 37743b7]

Buku ini juga mengutip kartu dinamis `overview` dan `std`. [Verified at the pin: run in this batch, $BLOOD guide list]

## Berkas upstream yang dikutip

Bab-bab dan lampiran mengutip berkas berikut pada commit `37743b7`:

- `.github/SECURITY.md`: kebijakan keamanan. [Verified at the pin: .github/SECURITY.md at 37743b7]
- `README.md`: deskripsi proyek. [Verified at the pin: README.md at 37743b7]
- `compiler/drive/cli.blood`: identitas versi CLI. [Verified at the pin: compiler/drive/cli.blood at 37743b7]
- `compiler/emit/stage_ids.blood`: cabang stage id yang tertanam. [Verified at the pin: compiler/emit/stage_ids.blood at 37743b7]
- `docs/guide/bytes.md`: kartu bytes. [Verified at the pin: docs/guide/bytes.md at 37743b7]
- `docs/guide/effects.md`: kartu effects. [Verified at the pin: docs/guide/effects.md at 37743b7]
- `docs/guide/examples.blood`: contoh guide. [Verified at the pin: docs/guide/examples.blood at 37743b7]
- `docs/guide/language.md`: kartu language. [Verified at the pin: docs/guide/language.md at 37743b7]
- `docs/guide/ownership.md`: kartu ownership. [Verified at the pin: docs/guide/ownership.md at 37743b7]
- `docs/guide/packages.md`: kartu packages. [Verified at the pin: docs/guide/packages.md at 37743b7]
- `docs/guide/style.md`: kartu style. [Verified at the pin: docs/guide/style.md at 37743b7]
- `docs/guide/testing.md`: kartu testing. [Verified at the pin: docs/guide/testing.md at 37743b7]
- `docs/guide/topics.tsv`: header-nya menyebut `overview`, `std`, dan `list` sebagai topik reserved yang disajikan langsung oleh `blood guide`. [Verified at the pin: docs/guide/topics.tsv at 37743b7]
- `docs/guide/traps.md`: kartu traps. [Verified at the pin: docs/guide/traps.md at 37743b7]
- `skills/blood/examples/bytes.blood`: contoh bytes upstream. [Verified at the pin: skills/blood/examples/bytes.blood at 37743b7]
- `skills/blood/examples/defer.blood`: contoh defer upstream. [Verified at the pin: skills/blood/examples/defer.blood at 37743b7]
- `skills/blood/examples/hello.blood`: contoh hello upstream. [Verified at the pin: skills/blood/examples/hello.blood at 37743b7]
- `skills/blood/examples/idioms.blood`: contoh idioms upstream. [Verified at the pin: skills/blood/examples/idioms.blood at 37743b7]
- `skills/blood/examples/ints.blood`: contoh integer upstream. [Verified at the pin: skills/blood/examples/ints.blood at 37743b7]
- `skills/blood/examples/io.blood`: contoh input dan output upstream. [Verified at the pin: skills/blood/examples/io.blood at 37743b7]
- `skills/blood/examples/memfs.blood`: contoh memory filesystem upstream. [Verified at the pin: skills/blood/examples/memfs.blood at 37743b7]
- `skills/blood/examples/par_bytes_tests.blood`: contoh test byte upstream. [Verified at the pin: skills/blood/examples/par_bytes_tests.blood at 37743b7]
- `skills/blood/examples/top3.blood`: contoh koleksi upstream. [Verified at the pin: skills/blood/examples/top3.blood at 37743b7]
- `skills/blood/examples/tour.blood`: contoh tur bahasa upstream. [Verified at the pin: skills/blood/examples/tour.blood at 37743b7]
- `tools/install/install.sh`: installer pada pin. [Verified at the pin: tools/install/install.sh at 37743b7]

Berkas guide `std` dan `overview` tidak ada pada pin. Binary yang di-pin menyajikan kedua topik itu sebagai `blood guide std` dan `blood guide overview`. [Verified at the pin: run in this batch, for topic in std overview; do gh api "repos/anomalyco/blood/contents/docs/guide/$topic.md?ref=37743b769c9addf5c6ed0357caede6d6e8979992" --jq .path; done]

## Catatan rilis

Catatan rilis untuk `v0.0.21` menyebut commit `37743b769c9addf5c6ed0357caede6d6e8979992` sebagai `target_commitish`-nya. [Verified at the pin: release record v0.0.21 target_commitish]

Jalankan:

```sh
gh api repos/anomalyco/blood/releases/tags/v0.0.21 --jq '{target_commitish, published_at, tag_name}'
```

Outputnya adalah:

```text
{"published_at":"2026-12-23T22:05:32Z","tag_name":"v0.0.21","target_commitish":"37743b769c9addf5c6ed0357caede6d6e8979992"}
```

## Lisensi

Teks buku ini memakai CC BY-SA 4.0. Sample dan tools memakai MIT. Berkas `LICENSE` dan `LICENSE-CODE` di repositori ini menyimpan teks lisensi lengkap, dan lampiran ini tidak menyalinnya. Berkas repositori `docs/DECISIONS.md` (ADR-003) mencatat pilihan ini. Alasannya adalah `nim-id` dan `nimony-id` memakai pilihan yang sama.

## Samples

Lampiran ini tidak punya sample.

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: setiap sample lulus dan kode keluar 0.
2. Jalankan perintah rilis di atas. Harapan: `target_commitish` sama dengan `37743b769c9addf5c6ed0357caede6d6e8979992`.

## Chapter checklist

draft 2026-12-24
