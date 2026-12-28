---
chapter: D
title: Glossary
job: Define the words this book uses with a fixed meaning, and name the chapter where each term first appears.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: []
glossary_added: []
---

# Glosarium

## Untuk apa lampiran ini

Lampiran ini mendefinisikan 51 istilah yang dipakai bab-bab dengan arti tetap. Setiap entri memberi satu definisi, bab tempat istilah pertama muncul, dan kartu guide yang memastikan definisinya. Entri berurutan menurut bab pertama.

## Istilah

- **namespace**: Baris `namespace a.b` memulai sebuah namespace. Namespace berjalan sampai baris `namespace` berikutnya atau akhir berkas. Pertama muncul di bab 3. [Verified at the pin: guide language, "Blood Language"]
- **dot path**: Nama yang ditulis dengan titik untuk menjangkau item di namespace atau paket, seperti `shop.cart.total`. Blood tidak punya pernyataan import. Pertama muncul di bab 3. [Verified at the pin: guide language, "Blood Language"]
- **binding**: Nama lokal yang dideklarasikan dengan `let`. Binding `let` dapat diubah, dan Blood tidak punya kata kunci `mut` pada binding. Pertama muncul di bab 3. [Verified at the pin: guide language, "Types & ownership"]
- **refusal**: Penolakan saat kompilasi yang melaporkan kode. `blood --json check` mencetak `{ ok, diagnostics }`. Pertama muncul di bab 3. [Verified at the pin: guide traps, "CLI and refusals"]
- **checked arithmetic**: Mode bawaan `@overflow(trap)`. Operator `+`, `-`, `*`, dan `-` unary melakukan trap saat hasilnya overflow. Pertama muncul di bab 4. [Verified at the pin: guide perf, "Budgets and overflow"]
- **overflow wrap**: Mode `@overflow(wrap)` pada satu fungsi. Mode ini membuat `+`, `-`, `*`, dan `-` unary berputar (wrap), dan menutup jumlah shift dengan mask. Pertama muncul di bab 4. [Verified at the pin: guide perf, "Budgets and overflow"]
- **trap**: Kegagalan runtime pada program hasil build. Program hasil build keluar dengan kode 101 saat trap. Pertama muncul di bab 4. [Verified at the pin: guide traps, "Runtime traps"]
- **string interpolation**: Teks yang disisipkan ke `str` dengan `"$name"` atau `"${expr}"`. Tipe yang disisipkan harus mengimplementasikan `Show`. Pertama muncul di bab 5. [Verified at the pin: guide language, "Types & ownership"]
- **raw string**: String yang ditulis `r#"..."#`. Escape tetap seperti ditulis, sehingga `r#"a\nb"#` memuat karakter `\` dan `n`. Pertama muncul di bab 5. [Verified at the pin: guide language, "Types & ownership"]
- **loop state**: Nilai yang dideklarasikan di `loop (i: u64 = 0, acc: u64 = 0)`. `continue(..)` meneruskan semua state, dan `break value` mengembalikan nilai loop. Pertama muncul di bab 6. [Verified at the pin: guide language, "Loops"]
- **derive**: Atribut `@derive(Copy, Eq)` yang memberi struct atau enum trait yang tercantum. Pertama muncul di bab 7. [Verified at the pin: guide language, "Definitions & visibility"]
- **refined type**: Tipe yang menyatakan syarat dengan `where`. `type Percent = u64 where self <= 100` melakukan trap saat syarat dilanggar. Pertama muncul di bab 7. [Verified at the pin: guide language, "Types & ownership"]
- **exhaustive match**: Ekspresi `match` yang mencakup setiap varian. Arm yang hilang ditolak dengan `non_exhaustive_match`. Pertama muncul di bab 8. [Verified at the pin: guide language, "Pattern matching"]
- **pattern guard**: Kondisi `if` setelah sebuah pola. Guard hanya membaca. Pertama muncul di bab 8. [Verified at the pin: guide language, "Pattern matching"]
- **tail return**: Ekspresi terakhir pada badan fungsi. Ekspresi itu menjadi nilai fungsi, dan tidak butuh `return`. Pertama muncul di bab 9. [Verified at the pin: guide language, "Functions, failures, closures"]
- **method**: Fungsi `T.f` yang parameter pertamanya bertipe `T`. Panggilan `l.total()` memakainya. Pertama muncul di bab 9. [Verified at the pin: guide language, "Definitions & visibility"]
- **inline closure**: Closure yang ditulis langsung di dalam panggilan, seperti `xs.filter { x => x % 2 == 0 }`. Closure yang disimpan bertipe `fn(T) -> R` dan tidak menangkap apa pun. Pertama muncul di bab 9. [Verified at the pin: guide language, "Functions, failures, closures"]
- **runtime contract**: Klausa `requires` atau `ensures` pada signature. Program memeriksanya saat berjalan. Klausa ini bukan bukti. Pertama muncul di bab 9. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: .github/SECURITY.md at 427981f]
- **view**: Pinjaman hanya baca. `view str` dan `[T]` meminjam penyimpanan; `str` biasa memiliki, dan `-> view str` meminjamkan. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Words"]
- **holder**: Nilai yang memegang view, seperti local, field `view T`, atau `Vec<view T>`. Pinjaman berakhir di penggunaan terakhir holder. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Words"]
- **read borrow**: Parameter yang ditulis `x: T`. Fungsi membaca nilai itu dan tidak mengambil kepemilikan. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Call sites"]
- **exclusive borrow**: Parameter yang ditulis `mut x: T`. Fungsi boleh menulis ke parameter itu. Tulis `mut` di definisi dan di titik panggilan. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Call sites"]
- **move**: Parameter yang ditulis `move x: T`. Panggilan mengambil kepemilikan. Tulis `move` di definisi dan di titik panggilan. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Call sites"]
- **clone**: Salinan sebuah owner yang dibuat dengan `.clone()`. Nilai dengan `@derive(Copy)` tersalin saat assignment, dan nilai lain berpindah. Pertama muncul di bab 10. [Verified at the pin: guide ownership, "Words"; Verified at the pin: guide language, "Types & ownership"]
- **slice**: Rentang `s[a..b]` dari sebuah nilai. Slice adalah view ke lender-nya. Pada `str`, tipenya `view str`. Pertama muncul di bab 11. [Verified at the pin: guide bytes, "Views and slices"; Verified at the pin: guide ownership, "Words"]
- **lender**: Nilai yang penyimpanannya dipinjam sebuah view. View tidak boleh hidup lebih lama dari blok lender-nya. Pertama muncul di bab 11. [Verified at the pin: guide ownership, "Rules (refusal)"]
- **owner**: Nilai yang melepas penyimpanannya. `.clone()` menggandakannya, dan `.to_owned()` mengubah view menjadi owner. Pertama muncul di bab 11. [Verified at the pin: guide ownership, "Words"]
- **linear**: Nilai yang harus dilepas sekali, seperti `std.os.Fd`, `DirFd`, `Task<T, E>`, `kv.KvDb`, atau `Shared<T>`. Pertama muncul di bab 12. [Verified at the pin: guide ownership, "Linear types"]
- **defer**: Pernyataan `defer action` yang berjalan dalam urutan terbalik saat fallthrough, `return`, `?`, `fail`, `break`, dan `continue`. Trap melewatinya. Pertama muncul di bab 12. [Verified at the pin: guide effects, "defer and errdefer"]
- **errdefer**: Pernyataan `errdefer action` yang hanya berjalan saat kegagalan. Pernyataan ini tidak boleh gagal. Pertama muncul di bab 12. [Verified at the pin: guide effects, "defer and errdefer"]
- **provide**: Blok root yang menyambungkan layer, ditulis `provide { L } { .. }`. Root tidak mencantumkan apa yang disediakannya di `needs`-nya sendiri. Pertama muncul di bab 12. [Verified at the pin: guide effects, "Services and provide"]
- **failure**: Error yang dimunculkan sebuah fungsi. Tipenya adalah struct atau enum yang memenuhi `Discard`. Pertama muncul di bab 13. [Verified at the pin: guide effects, "Signatures"]
- **fails**: Klausa `fails { .. }` yang mendaftar tipe kegagalan sebuah fungsi. Pertama muncul di bab 13. [Verified at the pin: guide effects, "Signatures"]
- **try/catch**: Bentuk `try { .. } catch { .. }` yang menangani kegagalan. `?` meneruskan kegagalan, dan `??` memberi nilai bawaan. Pertama muncul di bab 13. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]
- **service**: Kapabilitas yang dipakai badan fungsi, disebut di `needs { S }`. Klausa `needs` tidak boleh menyebut layer, nilai, atau fungsi. Pertama muncul di bab 14. [Verified at the pin: guide effects, "Signatures"]
- **needs**: Klausa `needs { S }` yang mendaftar service atau bundle yang dipakai badan fungsi. Pertama muncul di bab 14. [Verified at the pin: guide effects, "Signatures"]
- **layer**: Implementasi sebuah service yang disambungkan root dengan `provide { L }`. Layer mengambil state `view` atau `move`. Pertama muncul di bab 14. [Verified at the pin: guide effects, "Services and provide"]
- **Vec**: Urutan yang dapat tumbuh, `Vec<T>`. `Vec` ada di prelude dan tidak butuh import. Pertama muncul di bab 15. [Verified at the pin: guide std, "std.Vec<T>"]
- **Map**: Koleksi kunci-nilai `Map<K, V>`. Kunci memenuhi `Eq` dan `Hash`. `Map` ada di prelude. Pertama muncul di bab 15. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]
- **Set**: Koleksi `Set<T>` berisi item unik. Item memenuhi `Eq` dan `Hash`. `Set` ada di prelude. Pertama muncul di bab 15. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]
- **insertion order**: Urutan item masuk ke sebuah `Map`. `Map` menjaganya sampai `.remove`, dan `.shift_remove(K)` menjaganya. Pertama muncul di bab 15. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]
- **comprehension**: Daftar yang dibangun dengan `for` dan `if`, seperti `[e.name.clone() for e in entries if e.ok]`. Pertama muncul di bab 15. [Verified at the pin: guide style, "Style and Idioms"]
- **bytes**: Data mentah yang disimpan sebagai `[u8]`, `Vec<u8>`, atau buffer `std.bytes.Bytes`. `str` menyimpan teks UTF-8. Pertama muncul di bab 16. [Verified at the pin: guide bytes, "Bytes, Slices and Text"]
- **byte literal**: Literal `b"..."` bertipe `[u8; N]`. Pertama muncul di bab 16. [Verified at the pin: guide bytes, "Views and slices"]
- **buffer**: Penyimpanan byte yang dapat tumbuh, `std.bytes.Bytes`. `.into_vec()` mengembalikan penyimpanannya tanpa salinan. Pertama muncul di bab 16. [Verified at the pin: guide bytes, "Bytes, Slices and Text"]
- **UTF-8 validation**: Pemeriksaan bahwa byte membentuk teks UTF-8 yang valid. `Bytes.to_str()` memvalidasi dan gagal dengan `Malformed` pada input tidak valid. Pertama muncul di bab 16. [Verified at the pin: guide bytes, "Ownership and copies"]
- **framing**: Header panjang sebelum payload. `put_u32_be(at, value)` menulis panjang di offset header. Pertama muncul di bab 16. [Verified at the pin: guide bytes, "Framing"]
- **file system**: Service `std.sys.Fs`. Service ini membaca dan menulis berkas, dan panggilannya gagal dengan `std.sys.IoError`. Pertama muncul di bab 17. [Verified at the pin: guide std, "std.sys.Fs"]
- **memory filesystem**: Layer test `std.sys.MemFs`. `provide { std.sys.MemFs }` memberi berkas di memori tanpa penulisan berkas nyata. Pertama muncul di bab 17. [Verified at the pin: guide std, "std.sys.Fs"]
- **exit code**: Angka yang dikembalikan program ke pemanggilnya. `main` mengembalikan `()` atau `u8`, dan kegagalan yang tidak ditangkap keluar dengan 1. Pertama muncul di bab 17. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]
- **standard input**: Aliran input sebuah program. `std.sys.Stdio.read_in(mut b)` mengembalikan 0 di akhir input. Pertama muncul di bab 17. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

## Samples

Lampiran ini tidak punya sample.

## Cek

1. Dari akar repositori, jalankan `./task gate`. Harapan: kode keluar 0.
2. Jalankan `$BLOOD guide ownership`. Harapan: outputnya memuat bagian `Words`.

## Chapter checklist

draft 2026-12-24
