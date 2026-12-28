---
chapter: 16
title: Bytes and UTF-8
job: Work with `[u8]`, `Vec<u8>`, and `std.bytes.Bytes`, and cross into `str` only through UTF-8 validation.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/16-bytes-utf8/bytes.blood"]
glossary_added: ["bytes", "byte literal", "buffer", "UTF-8 validation", "framing"]
---

# Byte dan UTF-8

## Untuk apa bab ini

Bab ini bekerja dengan `[u8]`, `Vec<u8>`, dan `std.bytes.Bytes`, lalu menyeberang ke `str` melalui validasi UTF-8. Bab 11 menyediakan view, dan bab 13 menyediakan kegagalan.

## Byte, slice, dan buffer

Literal byte `b"..."` bertipe `[u8; N]`. Array, `str`, `Vec<T>`, dan `Bytes` otomatis meminjam ke parameter `[u8]`, tanpa `.view_of()`. [Verified at the pin: guide bytes, "Views and slices"]

Slice `d[a..b]` meminjam sebagian nilai. Nilai `Bytes` punya `view_range(from, to)` dan `slice_mut(from, to)`. Nilai `[u8]` punya dot-call dari `std.bytes`, misalnya `d.find_byte(0, d.len(), '\n')`. [Verified at the pin: guide bytes, "Views and slices"]

Kartu bytes menyarankan menerima parameter `[u8]`, membangun di `std.bytes.Bytes`, dan mengembalikan `Vec<u8>`. `b.into_vec()` mengembalikan penyimpanan tanpa salinan. [Verified at the pin: guide bytes, "Bytes, Slices and Text"]

Sample membuat `[u8; 3]` tetap dari `b"abc"`, `Vec<u8>` dari `b"hi"`, dan `Bytes` dengan `new()`. Sample mendorong string, `u64`, dan byte. Output-nya diawali `fixed=3 owned=3 joined=id:42abc`. [Verified at the pin: sample bytes.blood]

`Bytes.with_capacity(n)` mulai dengan panjang 0, dan `Bytes.zeroed(n)` mengisi nol pada `0..n`. Method `resize(new_len, fill)` dan `clear()` mengubah panjang. [Verified at the pin: guide bytes, "Bytes and UTF-8"]

`Bytes.from_vec(move v)` dan `b.into_vec()` memindahkan penyimpanan tanpa salinan. `b.to_str()` memvalidasi UTF-8 dan mengembalikan `str` milik sendiri. `Bytes.into_str(move b)` memvalidasi dan memindahkan penyimpanan. [Verified at the pin: guide bytes, "Ownership and copies"]

`std.bytes.find_byte(d, from, to, b)` mengembalikan indeks absolut, atau `to`. `std.bytes.find(d, from, to, needle)`, `cmp(a, b)`, dan `common_prefix_len(a, b)` memindai dan membandingkan slice byte. [Verified at the pin: guide bytes, "Scan and compare"]

Sample memanggil `find_byte` pada nilai `str` dan pada nilai `Bytes`. [Verified at the pin: sample bytes.blood]

## Menyeberang ke str

`std.text.from_utf8(Vec<u8>)` dan `std.text.from_utf8_slice([u8])` memvalidasi UTF-8 dan mengembalikan `str`. Keduanya gagal dengan `Malformed`. [Verified at the pin: guide std, "str/std.text"]

`Bytes.to_str()` memvalidasi UTF-8 dan mengembalikan `str` milik sendiri. Method ini gagal dengan `Malformed { at }`. [Verified at the pin: guide bytes, "Ownership and copies"]

`std.bytes.validate_utf8(d)` memvalidasi slice byte tanpa alokasi dan gagal dengan `Malformed`. [Verified at the pin: guide bytes, "Bytes and UTF-8"]

Sample memanggil `to_str()` pada buffer berisi byte valid dan pada buffer berisi byte 255. Panggilan pertama memberi `joined=id:42abc`. Panggilan kedua masuk ke arm catch `Malformed` dan memberi `checked=malformed`. [Verified at the pin: sample bytes.blood]

Sample juga memanggil `from_utf8_slice` pada dua rentang dan `validate_utf8` pada payload frame. [Verified at the pin: sample bytes.blood]

Kartu bytes menyebut `std.text.from_utf8_lossy(d)` mengembalikan `str` milik sendiri. Byte yang tidak valid menjadi U+FFFD. `Fs.read_text` gagal dengan `Malformed` pada input non-UTF-8. [Verified at the pin: guide bytes, "Ownership and copies"; Verified at the pin: guide bytes, "Bytes and UTF-8"]

## Reader, Writer, dan bind.Pack

`std.bytes.Reader.new(src)` meminjam `[u8]` dan tidak menyalin byte. Method-nya `u8()`, `u{16,32,64}_{le,be}()`, `take(n)`, `skip(n)`, `pos()`, dan `remaining()`. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

`take(n)` dan `skip(n)` mengembalikan nilai `Option`. Keduanya mengizinkan `0` di akhir input, dan membiarkan kursor di posisinya pada `.None`. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

`Writer.new()` dan `Writer.with_capacity(cap)` membangun byte. Writer punya `push_u8`, `push_u{16,32,64}_{le,be}`, `push_bytes`, `view_of()`, dan `into_vec()`. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

`bind.Pack` memakai varint unsigned kanonik untuk `u16`, `u32`, dan `u64`. `bind.Pack` memakai ZigZag untuk integer bertanda. `bind.varint_len(x)` dan `bind.put_u64_varint(mut dst, at, x)` bekerja di tempat. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

Sample membaca `tag=97` dari reader pada `b"abc"` lalu mengambil dua byte lagi. Sample membangun writer dengan `0x424c` dan `b"abc"`. [Verified at the pin: sample bytes.blood]

## Framing

`Vec<u8>` dan `Bytes` punya `push_u{16,32,64}_{le,be}` dan `put_u{16,32,64}_{le,be}(at, value)`. `put_*` hanya menulis di dalam `0..len()`, atau trap dengan `bounds_check`. [Verified at the pin: guide bytes, "Framing"; Verified at the pin: guide traps, "Runtime traps"]

Sample menulis header placeholder empat byte, lalu payload, lalu panjang payload di offset header. [Verified at the pin: sample bytes.blood]

`Bytes.consume(count)` membuang prefix dan memindahkan ekor ke offset 0. [Verified at the pin: guide bytes, "Framing"]

Sample membuat frame dengan `push_u32_be(0)`, lalu byte body, lalu `put_u32_be(at, body.len().to_u32())`. Panjang frame adalah 9. [Verified at the pin: sample bytes.blood]

## Raw I/O dilewati

Bab ini melewati bagian Raw I/O di kartu bytes. `std.os.filter(report)` membutuhkan `std.os.Libc` dan gagal dengan `std.os.Errno`. [Verified at the pin: guide bytes, "Raw I/O"]

`std.os.Libc` adalah akses C mentah. Paket membutuhkan `ffi: Ffi {}` di `package.blood` untuk memakainya. [Verified at the pin: skills/blood/examples/bytes.blood at 427981f]

Sample tidak memakai raw I/O dan tidak memakai `std.os.Libc`. [Verified at the pin: sample bytes.blood]

## Sample

Sample ada di `samples/16-bytes-utf8/bytes.blood`:

```blood
// Syntax source: docs/guide/bytes.md and skills/blood/examples/par_bytes_tests.blood at commit 427981f.
namespace bytes_demo

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError, std.Malformed } {
    let fixed: [u8; 3] = b"abc"
    let owned: Vec<u8> = b"hi"
    owned.push(33)
    let buf = std.bytes.Bytes.new()
    buf.push_str("id:")
    buf.push_u64(42)
    buf.push_bytes(fixed)
    let joined = buf.to_str()?
    let colon = std.bytes.find_byte(joined, 0, joined.len(), ':')
    let head = std.text.from_utf8_slice(buf.view_range(0, colon))?
    buf.clear()
    buf.push_str("one\ntwo")
    let end = std.bytes.find_byte(buf, 0, buf.len(), '\n')
    let first = std.text.from_utf8_slice(buf.view_range(0, end))?
    let broken = std.bytes.Bytes.new()
    broken.push_byte(255)
    let checked = try { broken.to_str()? } catch { std.Malformed { .. } => "malformed" }
    let reader = std.bytes.Reader.new(fixed)
    let tag = reader.u8() ?? 0
    let rest = if reader.take(2) is .Some(r) { r.len() } else { 0 }
    let writer = std.bytes.Writer.with_capacity(16)
    writer.push_u16_be(0x424c)
    writer.push_bytes(fixed)
    let body = writer.into_vec()
    let frame: Vec<u8> = []
    let at = frame.len()
    frame.push_u32_be(0)
    frame.push_bytes(body)
    frame.put_u32_be(at, body.len().to_u32())
    std.bytes.validate_utf8(frame.view_of()[4..frame.len()])?
    std.sys.Stdio.write_out("fixed=${fixed.len()} owned=${owned.len()} joined=$joined head=$head first=$first checked=$checked tag=$tag rest=$rest frame=${frame.len()}\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/16-bytes-utf8/bytes.blood
```

Sample tidak memakai stdin, jaringan, atau berkas nyata. [Verified at the pin: sample bytes.blood]

## Samples

- `samples/16-bytes-utf8/bytes.blood`, stdout dari `$BLOOD run`:

  ```text
  fixed=3 owned=3 joined=id:42abc head=id first=one checked=malformed tag=97 rest=2 frame=9
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/16-bytes-utf8/bytes.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Kartu bytes menyebut `std.text.from_utf8_lossy(d)` mengubah byte tidak valid menjadi U+FFFD. Buku ini tidak menjalankan sample dengan `from_utf8_lossy`. [Verified at the pin: guide bytes, "Ownership and copies"]

Kartu bytes menyebut `Fs.read_text` gagal dengan `Malformed` pada input non-UTF-8. Buku ini tidak menjalankan sample dengan kegagalan itu. [Verified at the pin: guide bytes, "Bytes and UTF-8"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/16-bytes-utf8/bytes.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/16-bytes-utf8/bytes.blood`. Harapan stdout: `fixed=3 owned=3 joined=id:42abc head=id first=one checked=malformed tag=97 rest=2 frame=9`, dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
