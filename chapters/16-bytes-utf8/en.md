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

# Bytes and UTF-8

## What this chapter is for

This chapter works with `[u8]`, `Vec<u8>`, and `std.bytes.Bytes`, and crosses into `str` through UTF-8 validation. Chapter 11 supplies views, and chapter 13 supplies failures.

## Bytes, slices, and buffers

A byte literal `b"..."` has type `[u8; N]`. Arrays, `str`, `Vec<T>`, and `Bytes` auto-borrow to `[u8]` parameters, with no `.view_of()`. [Verified at the pin: guide bytes, "Views and slices"]

A slice `d[a..b]` borrows part of the value. A `Bytes` value has `view_range(from, to)` and `slice_mut(from, to)`. `[u8]` values have dot-calls from `std.bytes`, such as `d.find_byte(0, d.len(), '\n')`. [Verified at the pin: guide bytes, "Views and slices"]

The bytes card says to take `[u8]` parameters, build in `std.bytes.Bytes`, and return `Vec<u8>`. `b.into_vec()` returns the storage with no copy. [Verified at the pin: guide bytes, "Bytes, Slices and Text"]

The sample makes a fixed `[u8; 3]` from `b"abc"`, a `Vec<u8>` from `b"hi"`, and a `Bytes` with `new()`. It pushes a string, a `u64`, and bytes. The output starts with `fixed=3 owned=3 joined=id:42abc`. [Verified at the pin: sample bytes.blood]

`Bytes.with_capacity(n)` starts with length 0, and `Bytes.zeroed(n)` zeroes `0..n`. The methods `resize(new_len, fill)` and `clear()` change the length. [Verified at the pin: guide bytes, "Bytes and UTF-8"]

`Bytes.from_vec(move v)` and `b.into_vec()` transfer storage without a copy. `b.to_str()` validates UTF-8 and returns an owned `str`. `Bytes.into_str(move b)` validates and transfers storage. [Verified at the pin: guide bytes, "Ownership and copies"]

`std.bytes.find_byte(d, from, to, b)` returns an absolute index, or `to`. `std.bytes.find(d, from, to, needle)`, `cmp(a, b)`, and `common_prefix_len(a, b)` scan and compare byte slices. [Verified at the pin: guide bytes, "Scan and compare"]

The sample calls `find_byte` on a `str` value and on a `Bytes` value. [Verified at the pin: sample bytes.blood]

## Crossing into str

`std.text.from_utf8(Vec<u8>)` and `std.text.from_utf8_slice([u8])` validate UTF-8 and return `str`. Both fail `Malformed`. [Verified at the pin: guide std, "str/std.text"]

`Bytes.to_str()` validates UTF-8 and returns an owned `str`. It fails `Malformed { at }`. [Verified at the pin: guide bytes, "Ownership and copies"]

`std.bytes.validate_utf8(d)` validates a byte slice without an allocation and fails `Malformed`. [Verified at the pin: guide bytes, "Bytes and UTF-8"]

The sample calls `to_str()` on a buffer with valid bytes and on a buffer with byte 255. The first gives `joined=id:42abc`. The second enters the `Malformed` catch arm and gives `checked=malformed`. [Verified at the pin: sample bytes.blood]

The sample also calls `from_utf8_slice` on two ranges and `validate_utf8` on the frame payload. [Verified at the pin: sample bytes.blood]

The bytes card says `std.text.from_utf8_lossy(d)` returns an owned `str`. An invalid byte becomes U+FFFD. `Fs.read_text` fails `Malformed` on non-UTF-8 input. [Verified at the pin: guide bytes, "Ownership and copies"; Verified at the pin: guide bytes, "Bytes and UTF-8"]

## Reader, Writer, and bind.Pack

`std.bytes.Reader.new(src)` borrows `[u8]` and copies no bytes. It has `u8()`, `u{16,32,64}_{le,be}()`, `take(n)`, `skip(n)`, `pos()`, and `remaining()`. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

`take(n)` and `skip(n)` return `Option` values. They allow `0` at end of input, and they leave the cursor in place on `.None`. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

`Writer.new()` and `Writer.with_capacity(cap)` build bytes. A writer has `push_u8`, `push_u{16,32,64}_{le,be}`, `push_bytes`, `view_of()`, and `into_vec()`. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

`bind.Pack` uses canonical unsigned varints for `u16`, `u32`, and `u64`. It uses ZigZag for signed integers. `bind.varint_len(x)` and `bind.put_u64_varint(mut dst, at, x)` work in place. [Verified at the pin: guide bytes, "Reader, Writer, bind.Pack"]

The sample reads `tag=97` from a reader on `b"abc"` and takes two more bytes. It builds a writer with `0x424c` and `b"abc"`. [Verified at the pin: sample bytes.blood]

## Framing

`Vec<u8>` and `Bytes` have `push_u{16,32,64}_{le,be}` and `put_u{16,32,64}_{le,be}(at, value)`. `put_*` writes only inside `0..len()`, or it traps with `bounds_check`. [Verified at the pin: guide bytes, "Framing"; Verified at the pin: guide traps, "Runtime traps"]

The sample writes a four-byte placeholder header, then the payload, then the payload length at the header offset. [Verified at the pin: sample bytes.blood]

`Bytes.consume(count)` drops a prefix and moves the tail to offset 0. [Verified at the pin: guide bytes, "Framing"]

The sample creates a frame with `push_u32_be(0)`, then body bytes, then `put_u32_be(at, body.len().to_u32())`. The frame length is 9. [Verified at the pin: sample bytes.blood]

## Raw I/O left out

This chapter leaves out the Raw I/O section of the bytes card. `std.os.filter(report)` needs `std.os.Libc` and fails `std.os.Errno`. [Verified at the pin: guide bytes, "Raw I/O"]

`std.os.Libc` is raw C access. A package needs `ffi: Ffi {}` in `package.blood` to use it. [Verified at the pin: skills/blood/examples/bytes.blood at 427981f]

The sample uses no raw I/O and no `std.os.Libc`. [Verified at the pin: sample bytes.blood]

## The sample

The sample is `samples/16-bytes-utf8/bytes.blood`:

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

Run it:

```sh
$BLOOD run samples/16-bytes-utf8/bytes.blood
```

The sample uses no stdin, no network, and no real file. [Verified at the pin: sample bytes.blood]

## Samples

- `samples/16-bytes-utf8/bytes.blood`, stdout from `$BLOOD run`:

  ```text
  fixed=3 owned=3 joined=id:42abc head=id first=one checked=malformed tag=97 rest=2 frame=9
  ```

- `./task verify` prints:

  ```text
  PASS samples/16-bytes-utf8/bytes.blood exit=0
  ```

## Not run by this book

The bytes card says `std.text.from_utf8_lossy(d)` turns an invalid byte into U+FFFD. This book does not run a sample with `from_utf8_lossy`. [Verified at the pin: guide bytes, "Ownership and copies"]

The bytes card says `Fs.read_text` fails `Malformed` on non-UTF-8 input. This book does not run a sample with that failure. [Verified at the pin: guide bytes, "Bytes and UTF-8"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/16-bytes-utf8/bytes.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/16-bytes-utf8/bytes.blood`. Expected stdout: `fixed=3 owned=3 joined=id:42abc head=id first=one checked=malformed tag=97 rest=2 frame=9`, and exit code 0.

## Chapter checklist

draft 2026-12-24
