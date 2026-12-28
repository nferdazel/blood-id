# Architecture Decision Records: blood-id

Keputusan yang sudah diambil untuk fase 1. Agent tidak boleh mengubahnya tanpa persetujuan pemilik.
Tanggal: 2026-12-24.

## ADR-001: Pin ke Blood v0.0.21

- **Keputusan:** buku dikunci ke tag `v0.0.21`, commit `37743b769c9addf5c6ed0357caede6d6e8979992`.
- **Alasan:** Blood masih pre-alpha. README-nya menulis: "will change a lot, with no backward compatibility before 1.0". Rilis v0.0.19, v0.0.20, dan v0.0.21 keluar dalam dua hari. Tanpa pin, buku cepat basi.
- **Konsekuensi:** naik versi berarti bab perlu ditinjau ulang. Naik versi memerlukan ADR baru.
- **Terjawab:** hash `#6a1e4800` adalah identitas build binary, bukan commit git (`compiler/drive/cli.blood` di 37743b7, baris 699 sampai 722). Cabang asal identitas masih terbuka. Lihat bab 1.
- **Status:** pin ini berlaku untuk edisi 0.1.0. Edisi 0.2.0 memakai pin v0.0.25 menurut ADR-014.

## ADR-002: Dua edisi, Indonesia dan Inggris, mengikuti repositori buku sejenis

- **Keputusan:** setiap bab punya `en.md` dan `id.md` dengan frontmatter dan daftar sample yang sama.
- **Alasan:** pola yang sudah dipakai repositori buku sejenis, dan sudah teruji.
- **Konsekuensi:** perubahan bab harus menyentuh dua file sekaligus.

## ADR-003: Lisensi

- **Keputusan:** teks buku CC BY-SA 4.0. Sample dan tools MIT.
- **Alasan:** sama dengan repositori buku sejenis.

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
- **Status:** berlaku untuk edisi 0.1.0. Edisi 0.2.0 memakai commit installer `427981f` dan `--version 0.0.25` menurut ADR-014.

## ADR-007: Repo lokal dan commit lokal

- **Keputusan:** `git init`, lalu satu commit lokal. Pemilik menyetujui commit lokal pada 2026-12-24. Remote GitHub dan push tetap menunggu persetujuan pemilik.
- **Alasan:** aturan kerja pemilik melarang commit dan push tanpa izin eksplisit. Commit lokal bisa dibatalkan, push tidak.

## ADR-008: Fase berikutnya dan batas persetujuan

- **Keputusan:**
  - Fase 2: outline 20 bab dan 4 lampiran (lihat ADR-009) mengikuti pola repositori buku sejenis. Usulan disusun Opus, lalu diverifikasi terhadap `blood guide` dan sumber di commit `37743b7`. Bab 3 sampai akhir ditulis oleh DeepSeek V4.1 Flash lewat gateway kori (`kori/deepseek/deepseek-v4-1-flash`). Commit lokal per batch.
  - Fase 3: review. Tidak ada bab yang di-freeze tanpa nama reviewer dan tanggal `tech_review`. Klausa reviewer manusia sudah diganti ADR-010. Freeze menunggu pemilik.
  - Fase 4: PDF dengan Typst. Memasang Typst butuh persetujuan pemilik.
  - Fase 5: repo GitHub, push, dan deploy ke VPS. Setiap langkah butuh izin eksplisit di sesi.
- **Default untuk keputusan terbuka:** pilihan yang direkomendasikan di usulan Opus dipakai sementara. Pemilik boleh mengubahnya kapan saja.
- **Alasan:** fase 2 dan 3 bisa jalan tanpa pertanyaan tambahan. Fase 4 dan 5 mengeluarkan artefak atau mengubah sistem di luar mesin, jadi aksinya tidak boleh berjalan tanpa persetujuan.

## ADR-009: Cakupan fase 2

- **Keputusan:** fase 2 memakai 20 bab penuh (bab 1 dan 2 sudah ada, bab 3 sampai 20 baru) dan 4 lampiran. Angka 24 dari ADR-005 tidak dipakai.
- **Alasan:** guide di binary punya 13 kartu topik. `OUTLINE.md` memetakan delapan kartu ke bab, melipat `style` dan `naming` ke bab dan glosarium, dan menunda tiga kartu (`concurrency`, `ui`, `ffi`) serta alat profiling di kartu `perf`. Bab 4 memakai bagian `Budgets and overflow` dari kartu `perf`, yang sudah diverifikasi di pin. Setiap bab punya sumber di commit 37743b7.
- **Status:** diterima. Angka 20 final, diputuskan Opus atas delegasi pemilik (lihat ADR-012).

## ADR-010: Reviewer freeze adalah subagen kori/deepseek

- **Keputusan:** reviewer untuk freeze bab adalah subagen kori/deepseek (`kori/deepseek/deepseek-v4-1-flash`), bukan reviewer manusia. Setiap bab dan lampiran, en dan id, mencatat `tech_review` dengan nama reviewer dan tanggal freeze di frontmatter. Klausa reviewer manusia di ADR-008 fase 3 tidak berlaku lagi.
- **Alasan:** pemilik memutuskan ini di sesi pada 2026-12-24.
- **Konsekuensi:** penulis bab dan reviewer sama-sama DeepSeek V4.1 Flash, jadi review ini tidak independen. Tidak ada reviewer manusia yang memeriksa bab sebelum freeze. Temuan reviewer disimpan di `docs/tasks/review/` dan dibaca Claude serta pemilik sebelum freeze.
- **Status:** berlaku untuk edisi 0.1.0. Edisi 0.2.0 memakai subagen Claude sebagai penulis dan reviewer menurut ADR-014.

## ADR-011: Deploy statis blood.qouver.com di qouver1

- **Keputusan:** situs buku di-deploy sebagai situs statis ke `qouver1`, mengikuti repositori buku sejenis. Pemicunya webhook `https://api.qouver.com/hooks/blood-id` (event `push`). Script `ops/scripts/deploy-static.sh` menunggu check `Gate` untuk SHA itu sebelum build. Setelah build, health check ke `https://blood.qouver.com/` menentukan symlink `web`. Kalau gagal, symlink dikembalikan.
- **Target:** hanya `qouver1`, tempat webhook dan deploy repositori buku sejenis berjalan. `qouver2` adalah standby dan tidak ikut.
- **Setup server:** `ops/scripts/setup-vps.sh` dijalankan sekali sebagai root di `qouver1`, atas permintaan pemilik pada 2026-12-24. AGENTS.md melarang `sudo`. Pemilik belum mengubah aturan itu, jadi pengecualian ini hanya berlaku untuk perintah tersebut.
- **Secret:** secret webhook hanya ada di `webhook.json` di server (mode 600) dan di konfigurasi hook GitHub. Tidak ada di repo.
- **Perubahan terkait:** `tools/build-pdf.sh` melewati penghitungan halaman kalau `pdfinfo` tidak ada. Server tidak punya poppler. PDF tetap dibuat dan disalin.
- **Konsekuensi:** setiap push ke `main` memicu deploy. Semua commit di `main` ikut terdeploy setelah `Gate` lulus. Judul halaman Indonesia masih `Blood: A Pinned Guide` sampai ADR-004 memutuskan judul edisi Indonesia. Setelah itu, string health check di `deploy-static.sh` harus ikut diganti.
- **Rollback:** backup `webhook.json` dan `Caddyfile` ada di server dengan tanggal. Deploy yang gagal health check mengembalikan symlink ke rilis sebelumnya.

## ADR-012: Status frozen dan keputusan atas item terbuka

- **Dasar:** pemilik mendelegasikan keputusan item terbuka ke Opus pada 2026-12-24. Opus memutuskan dan menilai risiko setiap item. Pemilik bisa membalik keputusan kapan saja.
- **Status `frozen`:** bab dan lampiran dengan `tech_review` terisi dan sample yang lulus `./task verify` berstatus `frozen`. Berlaku untuk bab 2 sampai 20 dan lampiran A1 sampai A4, en dan id. Bab 1 tetap `planned` karena belum punya sample.
- **Judul edisi Indonesia:** tetap judul Inggris "Blood: A Pinned Guide", sampai pemilik memutuskan lain. Kalau diganti, ubah `tools/stage-book.sh`, string health check di `ops/scripts/deploy-static.sh`, dan ADR ini.
- **Commit lama tanpa tanda tangan:** 13 commit di `main` tidak ter-sign. Tanda tangan itu hilang saat filter-branch menghapus trailer. Menulis ulang `main` untuk men-sign ulang butuh force-push, dan branch protection melarangnya, jadi keputusannya: dibiarkan.
- **`refs/original`:** dihapus pada 2026-12-24 atas konfirmasi pemilik. Ref itu berisi 13 commit bertanda tangan yang sebelumnya hanya dicapai dari sana. Commit yang sama masih ditunjuk checkpoint Orca `refs/orca/checkpoints/...`, jadi objeknya belum hilang sampai checkpoint itu dihapus atau `git gc` dijalankan.
- **Jumlah bab:** 20 bab dan 4 lampiran, final. Sesuai ADR-009.
- **Bab 01:** tetap `planned`, tidak di-freeze. Aturan OUTLINE mensyaratkan sample sebelum freeze, dan bab 01 belum punya sample.

## ADR-013: Desain situs blood.qouver.com mengikuti sibling

- **Keputusan:** `blood.qouver.com` memakai desain yang sama dengan situs buku sejenis. Berkas `assets/ku.css` disalin tanpa perubahan dari repositori buku sejenis, dengan SHA-256 `231e92a061ec3b9e459848f9ebcf27d8e5fa2305a501b3b3517e5d7bb4597b5a`. Tiap halaman memuat skip link, sidebar dock, footer dengan tautan PDF dan bahasa, CSS berversi (`?v=`), dan halaman 404 yang disalin dari sibling dengan judul Blood.
- **Alasan:** situs sebelumnya memakai tema Bootstrap bawaan Quarto, sehingga tidak seragam dengan dua situs buku lain di Qouver.
- **Konsekuensi:** `tools/build-site.sh` gagal jika ada halaman tanpa `assets/ku.css?v=` atau tanpa skip link. Jika `ku.css` diperbarui, salin ulang dari repositori buku sejenis, perbarui hash di ADR ini, dan jalankan ulang build.
- **PDF:** PDF memakai `assets/typst/typst-show.typ` dari sibling dengan metadata Blood. Ukuran trim 178 x 233 mm. Sampul menampilkan pin Blood (`37743b7`) dan versi dari `VERSION`. `tools/cover-device.typ` dihapus. Nama PDF mengikuti sibling: `Blood-A-Pinned-Guide.pdf` di akar dan di `en/`. Paket `orange-book` 0.7.1 berasal dari instalasi Quarto yang dipin. Tidak ada dependency baru. Nama lama `book-id.pdf` dan `book-en.pdf` sudah tidak ada. Situs live tidak punya tautan PDF ke nama lama itu.
- **Verifikasi:** `./task gate` keluar 0 dengan `gate ok`. `./task verify` keluar 0 dengan `SUMMARY 23/23 passed, 0 failed`. `tools/build-site.sh` keluar 0. `tools/build-pdf.sh` keluar 0 dengan 112 halaman (Indonesia) dan 109 halaman (English), ukuran 504.567 x 660.472 pt (178 x 233 mm).
- **Status:** diterima pemilik (2026-12-24).

## ADR-014: Edisi 0.2.0 memakai pin Blood v0.0.25

- **Keputusan:** buku naik ke pin `v0.0.25`, commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. Ini edisi baru dengan versi 0.2.0 (`VERSION`). Edisi 0.1.0 (tag `v0.1.0`, pin `v0.0.21`) tetap apa adanya. Kerusakan yang ditemukan pada teks 0.1.0 dicatat sebagai baris di `ERRATA.md`. Teksnya tidak ditulis ulang.
- **Persetujuan:** pemilik menyetujui pada 2026-12-28 di sesi: update buku ke v0.0.25, swarm boleh, rilis versi baru, dan semua langkah (commit, push, merge, tag, rilis) disetujui.
- **Alasan:** rilis v0.0.22 sampai v0.0.25 (24 sampai 27 Des 2026) mengubah aturan bahasa, guide, dan cara instalasi. Dari 23 sample, semua lulus di v0.0.25 tanpa perubahan kode. Output berubah hanya pada string versi sample 02. Rincian ada di `docs/toolchain-notes.md`.
- **Proses:** penulis dan reviewer bab edisi 0.2.0 memakai subagen Claude, bukan kori/deepseek, atas instruksi pemilik. Kimi tidak tersedia di mesin ini: provider commandcode kehabisan kredit, dan opencode-go belum punya API key. ADR-010 tetap berlaku untuk edisi 0.1.0.
- **Konsekuensi:** `tech_review` edisi 0.2.0 menyebut subagen Claude dan tanggal freeze. Bab 1 tetap `planned` sampai punya sample. Sitasi "verified at the pin" di edisi 0.2.0 merujuk ke `v0.0.25` dan commit `427981f`. Sitasi di edisi 0.1.0 tetap merujuk ke `37743b7`.
- **Verifikasi:** `./task gate` keluar 0 dengan `gate ok`. `./task verify` keluar 0 dengan `SUMMARY 23/23 passed, 0 failed` pada pin `v0.0.25`. `tools/build-site.sh` keluar 0 dengan 89 file dan 50 halaman skip link. `tools/build-pdf.sh` keluar 0 dengan 116 halaman (Indonesia) dan 112 halaman (English), ukuran 504.567 x 660.472 pt. Sampul menampilkan `Version 0.2.0` dan `427981f`. Setiap grup bab dan lampiran lolos review independen (`docs/tasks/review/T-033-*-check.md`).
- **Status:** diterima pemilik (2026-12-28).
