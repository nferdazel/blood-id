# Architecture Decision Records: blood-id

Keputusan yang sudah diambil untuk fase 1. Agent tidak boleh mengubahnya tanpa persetujuan pemilik.
Tanggal: 2026-12-24.

## ADR-001: Pin ke Blood v0.0.21

- **Keputusan:** buku dikunci ke tag `v0.0.21`, commit `37743b769c9addf5c6ed0357caede6d6e8979992`.
- **Alasan:** Blood masih pre-alpha. README-nya menulis: "will change a lot, with no backward compatibility before 1.0". Rilis v0.0.19, v0.0.20, dan v0.0.21 keluar dalam dua hari. Tanpa pin, buku cepat basi.
- **Konsekuensi:** naik versi berarti bab perlu ditinjau ulang. Naik versi memerlukan ADR baru.
- **Terbuka:** binary melaporkan hash build `#6a1e4800`, yang belum bisa dicocokkan dengan commit pin. GitHub tidak mengenali awalan itu. Lihat bab 1.

## ADR-002: Dua edisi, Indonesia dan Inggris, mengikuti nimony-id

- **Keputusan:** setiap bab punya `en.md` dan `id.md` dengan frontmatter dan daftar sample yang sama.
- **Alasan:** pola yang sudah dipakai `nim-id` dan `nimony-id`, dan sudah teruji.
- **Konsekuensi:** perubahan bab harus menyentuh dua file sekaligus.

## ADR-003: Lisensi

- **Keputusan:** teks buku CC BY-SA 4.0. Sample dan tools MIT.
- **Alasan:** sama dengan `nim-id` dan `nimony-id`.

## ADR-004: Judul kerja

- **Keputusan:** judul Inggris "Blood: A Pinned Guide". Subjudul Inggris "Learning the language against one fixed release".
- **Terbuka:** subjudul dan judul edisi Indonesia belum diputuskan pemilik.

## ADR-005: Cakupan fase 1

- **Keputusan:** fase 1 hanya membuat kerangka repo, pasang toolchain pin, gate hijau, satu sample yang diverifikasi, dan dua bab draf (bab 1 dan bab 2) dalam dua bahasa.
- **Di luar fase 1:** 24 bab penuh, freeze, PDF, deploy ke VPS, repo GitHub, push, tag rilis.
- **Alasan:** kerangka dan verifikasi harus terbukti dulu sebelum menulis banyak bab.

## ADR-006: Cara pasang toolchain

- **Keputusan:** unduh `install.sh` dari commit `37743b7`, bukan dari `HEAD`. Pasang dengan `--version 0.0.21`. Lokasi default `~/.blood`. Installer tidak boleh mengubah profil shell.
- **Alasan:** `HEAD` bisa berubah tanpa pemberitahuan. Pin commit membuat skrip yang dijalankan tetap sama.

## ADR-007: Repo lokal dan commit lokal

- **Keputusan:** `git init`, lalu satu commit lokal. Pemilik menyetujui commit lokal pada 2026-12-24. Remote GitHub dan push tetap menunggu persetujuan pemilik.
- **Alasan:** aturan kerja pemilik melarang commit dan push tanpa izin eksplisit. Commit lokal bisa dibatalkan, push tidak.
