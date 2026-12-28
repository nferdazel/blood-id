---
chapter: C
title: Sources and References
job: Name the citation address, the guide cards, the upstream files, the release record, and the licences this book cites.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: []
glossary_added: []
---

# Sumber dan Referensi

## Untuk apa lampiran ini

Lampiran ini menyebut sumber yang dikutip bab-bab. Lampiran ini mendaftar alamat sitasi, kartu guide, berkas upstream, catatan rilis, dan lisensi. Lampiran ini tidak menambah klaim tentang Blood.

## Alamat sitasi

Repositori upstream adalah `anomalyco/blood` pada commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. Alamat berkas yang dikutip adalah `https://github.com/anomalyco/blood/blob/427981f4d5a53da52eaa1f70b75170bd23c2de46/<path>`. [Verified at the pin: run in this batch, git rev-parse v0.0.25^{commit} in a clone of the upstream repository]

## Kartu guide yang dipakai

Buku ini mengutip 10 dari 14 kartu guide di `docs/guide/topics.tsv` pada pin. Buku ini juga mengutip topik reserved `overview` dan `std`, yang disajikan oleh binary yang di-pin. Kartu `concurrency`, `ui`, `ffi`, dan `upgrading` tidak dikutip.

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
| `upgrading` | Upgrading Blood |

Setiap topik ada di `docs/guide/topics.tsv` pada pin. [Verified at the pin: docs/guide/topics.tsv at 427981f]

Buku ini juga mengutip kartu dinamis `overview` dan `std`. [Verified at the pin: run in this batch, $BLOOD guide list]

## Berkas upstream yang dikutip

Bab-bab dan lampiran mengutip berkas berikut pada commit `427981f`:

- `.github/SECURITY.md`: kebijakan keamanan. [Verified at the pin: .github/SECURITY.md at 427981f]
- `README.md`: deskripsi proyek. [Verified at the pin: README.md at 427981f]
- `compiler/drive/admit/pipeline.blood`: teks refusal `--read-only-store`. [Verified at the pin: compiler/drive/admit/pipeline.blood at 427981f]
- `compiler/drive/cli.blood`: identitas versi CLI. [Verified at the pin: compiler/drive/cli.blood at 427981f]
- `docs/guide/bytes.md`: kartu bytes. [Verified at the pin: docs/guide/bytes.md at 427981f]
- `docs/guide/effects.md`: kartu effects. [Verified at the pin: docs/guide/effects.md at 427981f]
- `docs/guide/examples.blood`: contoh guide. [Verified at the pin: docs/guide/examples.blood at 427981f]
- `docs/guide/language.md`: kartu language. [Verified at the pin: docs/guide/language.md at 427981f]
- `docs/guide/ownership.md`: kartu ownership. [Verified at the pin: docs/guide/ownership.md at 427981f]
- `docs/guide/packages.md`: kartu packages. [Verified at the pin: docs/guide/packages.md at 427981f]
- `docs/guide/style.md`: kartu style. [Verified at the pin: docs/guide/style.md at 427981f]
- `docs/guide/testing.md`: kartu testing. [Verified at the pin: docs/guide/testing.md at 427981f]
- `docs/guide/topics.tsv`: header-nya menyebut `overview`, `std`, dan `list` sebagai topik reserved yang disajikan langsung oleh `blood guide`. [Verified at the pin: docs/guide/topics.tsv at 427981f]
- `docs/guide/traps.md`: kartu traps. [Verified at the pin: docs/guide/traps.md at 427981f]
- `skills/blood/examples/bytes.blood`: contoh bytes upstream. [Verified at the pin: skills/blood/examples/bytes.blood at 427981f]
- `skills/blood/examples/defer.blood`: contoh defer upstream. [Verified at the pin: skills/blood/examples/defer.blood at 427981f]
- `skills/blood/examples/hello.blood`: contoh hello upstream. [Verified at the pin: skills/blood/examples/hello.blood at 427981f]
- `skills/blood/examples/idioms.blood`: contoh idioms upstream. [Verified at the pin: skills/blood/examples/idioms.blood at 427981f]
- `skills/blood/examples/ints.blood`: contoh integer upstream. [Verified at the pin: skills/blood/examples/ints.blood at 427981f]
- `skills/blood/examples/io.blood`: contoh input dan output upstream. [Verified at the pin: skills/blood/examples/io.blood at 427981f]
- `skills/blood/examples/memfs.blood`: contoh memory filesystem upstream. [Verified at the pin: skills/blood/examples/memfs.blood at 427981f]
- `skills/blood/examples/par_bytes_tests.blood`: contoh test byte upstream. [Verified at the pin: skills/blood/examples/par_bytes_tests.blood at 427981f]
- `skills/blood/examples/top3.blood`: contoh koleksi upstream. [Verified at the pin: skills/blood/examples/top3.blood at 427981f]
- `skills/blood/examples/tour.blood`: contoh tur bahasa upstream. [Verified at the pin: skills/blood/examples/tour.blood at 427981f]
- `tools/install/install.sh`: installer pada pin. [Verified at the pin: tools/install/install.sh at 427981f]

Berkas guide `std` dan `overview` tidak ada pada pin. Binary yang di-pin menyajikan kedua topik itu sebagai `blood guide std` dan `blood guide overview`. [Verified at the pin: run in this batch, for topic in std overview; do git cat-file -e 427981f:docs/guide/$topic.md; done gagal untuk keduanya]

## Catatan rilis

Tag upstream `v0.0.25` mengarah ke commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. [Verified at the pin: run in this batch, git rev-parse v0.0.25^{commit} in a clone of the upstream repository]

Catatan rilis GitHub untuk `v0.0.25` menyebut commit yang sama, dan terbit pada `2026-12-27T06:47:00Z`. [Verified at the pin: perintah `gh api` di bawah mengembalikan `target_commitish` `427981f4d5a53da52eaa1f70b75170bd23c2de46`, dibaca pada 2026-12-28]

Jalankan:

```sh
gh api repos/anomalyco/blood/releases/tags/v0.0.25 --jq '{target_commitish, published_at, tag_name}'
```

Teks edisi 0.1.0 memakai catatan rilis `v0.0.21`. Catatan itu menyebut commit `37743b769c9addf5c6ed0357caede6d6e8979992` sebagai `target_commitish`-nya, dan terbit pada `2026-12-23T22:05:32Z`. [Verified at the pin: `gh api` pada rilis `v0.0.21` mengembalikan `target_commitish` dan `published_at` yang sama, dibaca pada 2026-12-28]

## Lisensi

Teks buku ini memakai CC BY-SA 4.0. Sample dan tools memakai MIT. Berkas `LICENSE` dan `LICENSE-CODE` di repositori ini menyimpan teks lisensi lengkap, dan lampiran ini tidak menyalinnya. Berkas repositori `docs/DECISIONS.md` (ADR-003) mencatat pilihan ini.

## Samples

Lampiran ini tidak punya sample.

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: setiap sample lulus dan kode keluar 0.
2. Jalankan perintah rilis di atas. Harapan: `target_commitish` sama dengan `427981f4d5a53da52eaa1f70b75170bd23c2de46`.

## Chapter checklist

draft 2026-12-24
