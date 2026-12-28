---
chapter: 20
title: Traps and Current Gaps
job: Recognize the common refusal codes and runtime traps, and name what Blood does not have at this pin.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/20-traps-current-gaps/gaps.blood"]
glossary_added: ["trap", "refusal"]
---

# Jebakan dan Celah Saat Ini

## Untuk apa bab ini

Bab ini mendaftar penolakan umum dan trap runtime di pin. Bab ini juga menyebut apa yang belum ada di Blood pada pin. Bab 10 menyediakan borrow, mut, dan move. Bab 13 menyediakan kegagalan. Perintah paket dibahas di bab 18.

## Pengganti yang diterima

Blood tidak punya `+` untuk string. `s.push(t)` menambah teks. [Verified at the pin: guide language, "Types & ownership"; Verified at the pin: sample gaps.blood]

Blood tidak punya `as`. Tulis method konversi seperti `n.to_u64()`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

Konversi integer tidak pernah trap. Nilai yang tidak muat akan wrap. Sample membatasi `n` dengan `std.num.max(n, 0).to_u64()` dan mencetak `clamped=0`. [Verified at the pin: guide traps, "Runtime traps"; Verified at the pin: sample gaps.blood]

`Vec.iter()` dan `Map.iter()` tidak ada. Sample mengiterasi `Vec` dengan `for x in v` dan `Map` dengan `m.for_each`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

`Vec.get(i)` dan `Map.get(k)` menyalin saat kena. Sample membaca dengan `v.get_view(0)` dan `m.get_view("a")`. [Verified at the pin: guide traps, "Clone and ownership traps"; Verified at the pin: sample gaps.blood]

Slice adalah view. Sample menulis `let tail: view str = text[5..text.len()]`. Kartu traps memberi bentuk ini untuk menghindari alokasi slice. [Verified at the pin: guide traps, "Clone and ownership traps"; Verified at the pin: sample gaps.blood]

Blood tidak punya pernyataan import. Sample memanggil `std.sys.Stdio.write_out` dengan path penuhnya. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

Blood tidak punya tipe `String` atau `Substring`. Sample memakai `str` dan `view str`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

## Yang dikatakan kebijakan keamanan

Kebijakan keamanan di pin menyebut operasi memori tidak aman membutuhkan `std.Unsafe`. Hanya `std`, compiler, dan paket lokal yang mendeklarasikan `ffi` yang boleh memakainya. Paket yang diunduh tidak boleh, bahkan dengan `allow_ffi`. [Verified at the pin: .github/SECURITY.md at 427981f]

Kebijakan menyebut pemeriksa kepemilikan masih early pre-alpha dan masih menerima sebagian program tidak aman. Kebijakan juga menyebut keamanan bergantung pada compiler, runtime, `std`, LLVM, dan kode native yang Anda tautkan. [Verified at the pin: .github/SECURITY.md at 427981f]

Kebijakan menyebut kode native dipercaya. `allow_ffi: true` membuat paket menjalankan kode native dengan hak akses program. Kode native bukan sandbox. [Verified at the pin: .github/SECURITY.md at 427981f]

Kebijakan memperingatkan folder `.blood/` dari repositori yang tidak Anda percayai. [Verified at the pin: .github/SECURITY.md at 427981f]

`requires` dan `ensures` diperiksa saat program berjalan. Keduanya bukan proof. [Verified at the pin: .github/SECURITY.md at 427981f]

`std.Map` punya hash yang bisa diprediksi. Pakai `std.SecureMap` untuk kunci yang tidak dipercaya. [Verified at the pin: .github/SECURITY.md at 427981f]

Dukungan Windows eksperimental di seluruh `0.x`. Log perintah `~/.blood/calls.jsonl` nonaktif kecuali Anda mengatur `BLOOD_CALLS`. [Verified at the pin: .github/SECURITY.md at 427981f]

Bab ini mencatat pernyataan tersebut dan tidak mengklaim bahwa Blood aman.

## Sample

Sample ada di `samples/20-traps-current-gaps/gaps.blood`:

```blood
// Syntax source: docs/guide/traps.md and skills/blood/examples/top3.blood at commit 427981f, and blood guide std (served by the pinned binary).
namespace gaps_demo

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let text = "blood"
    text.push("-id")
    let n: i64 = -4
    let clamped = std.num.max(n, 0).to_u64()
    let v: Vec<u64> = [1, 2, 3]
    let m: Map<str, u64> = Map.new()
    m.insert("a", 1)
    let first = if v.get_view(0) is .Some(x) { "$x" } else { "none" }
    let got = if m.get_view("a") is .Some(x) { "$x" } else { "none" }
    let tail: view str = text[5..text.len()]
    let items: Vec<u64> = []
    for x in v { items.push(x) }
    items.push(4)
    let sum = 0
    for x in items { sum += x }
    let pairs = ""
    m.for_each { k, n => pairs.push("$k=$n,") }
    std.sys.Stdio.write_out("text=$text\n")?
    std.sys.Stdio.write_out("clamped=$clamped\n")?
    std.sys.Stdio.write_out("first=$first got=$got tail=$tail\n")?
    std.sys.Stdio.write_out("items=${items.len()} sum=$sum pairs=$pairs\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/20-traps-current-gaps/gaps.blood
```

Sample tidak memakai jaringan, berkas, atau input standar. [Verified at the pin: sample gaps.blood]

## Samples

- `samples/20-traps-current-gaps/gaps.blood`, stdout dari `$BLOOD run`:

  ```text
  text=blood-id
  clamped=0
  first=1 got=1 tail=-id
  items=4 sum=10 pairs=a=1,
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/20-traps-current-gaps/gaps.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

Buku ini tidak menjalankan sample untuk penolakan atau trap runtime di bawah ini. Setiap entri memberi trap dan penggantinya. [Verified at the pin: guide traps, "CLI and refusals"; Verified at the pin: guide traps, "Runtime traps"]

### CLI dan penolakan

`blood --json check` mencetak `{ ok, diagnostics }`. Di luar pohon `package.blood` atau `workspace.blood`, `check`, `test`, dan `build` keluar dengan kode 2 dan `no_project`. Perintah paket dibahas di bab 18. [Verified at the pin: guide traps, "CLI and refusals"]

`--read-only-store` membutuhkan head yang diterima. Jalankan `blood check` dulu. `--frozen` adalah flag terpisah di pin. Teks 0.1.0 memakainya untuk penolakan ini. [Verified at the pin: guide traps, "CLI and refusals"; Verified at the pin: compiler/drive/admit/pipeline.blood at 427981f]

- `untyped_literal`: beri anotasi atau suffix pada literal, seperti `let x: u64 = 5` atau `5u64`. [Verified at the pin: guide traps, "CLI and refusals"]
- `unbound_name`, `dot_call`: periksa ejaan. Pakai `.Some(x)` atau `.None` untuk nilai. [Verified at the pin: guide traps, "CLI and refusals"]
- `syntax_error`: Blood tidak punya komentar `/* */`. Pakai `//` atau `///`. `region` dan `recur` adalah keyword, jadi tulis `r#region`. Beri tanda kurung pada nilai atau closure `{ .. }` di header `if`, `while`, `for`, atau `match`. [Verified at the pin: guide traps, "CLI and refusals"]
- `loop_arity_mismatch`, `infinite_loop_without_type`: `continue(..)` meneruskan semua state. Sebuah `loop` membutuhkan `break` atau `return`, atau pakai `while true { .. }`. [Verified at the pin: guide traps, "CLI and refusals"]
- `moved_read_param`, `region_escape_return`: parameter baca membutuhkan `move` atau clone. View tidak boleh hidup melewati blok `provide { std.mem.Arena }`-nya. [Verified at the pin: guide traps, "CLI and refusals"]
- `totality_violation`: untuk `requires a < b` pada `K: Ord`, `blood check` memeriksa signature trait. Saat spesialisasi, `build`, `run`, dan `test` harus membuktikan method konkret berhenti tanpa efek. [Verified at the pin: guide traps, "CLI and refusals"]
- `service_wiring`: deklarasikan `fn f() needs { std.os.Libc }`. Pakai `provide` di root, atau di helper yang punya service tersebut. [Verified at the pin: guide traps, "CLI and refusals"]

### Trap runtime

Program hasil build keluar dengan kode 101 saat trap dan 1 saat kegagalan tanpa catch. Run `blood test` native keluar dengan kode 1 saat trap. [Verified at the pin: guide traps, "Runtime traps"]

Operasi terperiksa `+`, `-`, `*`, dan unary `-` trap saat overflow dengan `integer_overflow`. Hitungan shift trap dengan `shift_out_of_bounds`. Pembagian trap dengan `division_by_zero`. [Verified at the pin: guide traps, "Runtime traps"]

`@overflow(wrap)` membungkus aritmetika dan menutupi hitungan shift. Pembagian dengan nol dan `MIN / -1` bertanda masih trap. [Verified at the pin: guide traps, "Runtime traps"]

Konversi integer tidak pernah trap. Nilai yang tidak muat akan wrap: dengan `let n: i64 = -4`, `n.to_u64()` bernilai 18446744073709551612. Batasi dulu dengan `std.num.max(n, 0).to_u64()` atau `std.num.clamp(n, 0, 255).to_u8()`. Float berhenti di batas tipenya, dan NaN menghasilkan 0. [Verified at the pin: guide traps, "Runtime traps"]

`bounds_check`: pakai `v.get(i)?`. [Verified at the pin: guide traps, "Runtime traps"]

`utf8_boundary`: slice `s[a..b]` pada `str` yang memotong karakter menjadi dua akan trap. Hint runtime menyebut `s.is_char_boundary` dan `s.floor_char_boundary`. Untuk teks dari luar, kumpulkan byte di `std.bytes.Bytes`, lalu pakai `bytes.to_str()?`. [Verified at the pin: guide traps, "Runtime traps"; dijalankan dengan v0.0.25 pada `"héllo"`, `s[0..2]` keluar dengan kode 101 dan `blood trap: utf8_boundary`]

Contract melaporkan `requires_violation` atau `ensures_violation`. Assertion melaporkan `assertion_failed`. [Verified at the pin: guide traps, "Runtime traps"]

Trap kepemilikan termasuk `empty_read`, `use_after_free`, `double_free`, dan `change_under_view`. [Verified at the pin: guide traps, "Runtime traps"]

`step_budget_exceeded`, `heap_budget_exceeded`, dan `buffer_copy_budget_exceeded` memicu `max_steps`, `max_heap_allocs`, dan `max_buffer_copies`. Taruh `@budget(max_heap_allocs: 0)` pada wrapper test, bukan pada leaf yang sering dipanggil. [Verified at the pin: guide traps, "Runtime traps"]

Blood tidak punya jaminan tail call. Pakai `loop` dengan `continue(...)`. Kunci yang bermusuhan bisa memperlambat `Map`, `Set`, atau `std.OrderedMap` tanpa seed. Pakai `std.SecureMap<K, V>`. [Verified at the pin: guide traps, "Runtime traps"]

### Trap clone dan kepemilikan

- `Vec.append_cloned(mut v, more)`: utamakan `append_move(mut v, move more)` atau `append_copy`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `Vec.slice(v, a, b)`: utamakan `v.view_of()[a..b]` atau `v.slice_mut(a, b)`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `v.get(i)`, `find(p)`, `filter(k)`: utamakan `v.get_view(i)` atau `v[i]`, `find_index(p)`, atau `retain(k)`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `Map.get`, `get_str`, dan `lookup*`; `std.OrderedMap.get` dan `*_at`: utamakan `get_view(k)`, `get_view_str(key)`, `key_view_at(i)`, atau `value_view_at(i)`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `Map.keys`, `values`, dan `entries`: utamakan `keys_view()`, `values_view()`, `for_each`, atau `into_entries()`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `std.buf.get<T>` meminjam dan trap. `Vec.get`, `std.json.Value.get`, dan `at` menyalin. Pakai `get_view` atau `at_view`. `to_str()` sudah dimiliki, jadi buang `.clone()`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- Hindari alokasi slice. Tulis `let tail: view str = s[a..b]`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `for x in vec` meminjam. `for x in move v` memiliki dan menguras berurutan FIFO. Untuk antrean, pakai `std.VecDeque`. Setelah `v[last]`, pakai `v.truncate(last)`. Tanpa `move v[i]`: pakai `std.Vec.replace(mut v, i, move x)` atau `std.Vec.take(mut v, i)`. [Verified at the pin: guide traps, "Clone and ownership traps"]

### Belum ada saat ini

- Tanpa import: hanya item `@prelude` yang bisa ditulis langsung. Pakai path penuh untuk `std`, `bind`, `cli`, `abi`, dan `ws`. [Verified at the pin: guide traps, "Not here yet"]
- Tanpa shared implisit: `Box<T>` memiliki satu nilai. Tanpa overload aritmetika atau `as`. Tulis `x.to_u8()` atau `x.to_u64()`. [Verified at the pin: guide traps, "Not here yet"]
- Tanpa `Map.iter()` atau `Vec.iter()`: pakai `for_each`, `Vec.map`, `Vec.filter`, atau `Vec.fold`. [Verified at the pin: guide traps, "Not here yet"]
- Closure second-class tidak bisa menyebut kegagalan. Lewatkan literal closure langsung. Callback inline `Shared.with_mutex` boleh memakai `fail` atau `?` lewat `fails E`. [Verified at the pin: guide traps, "Not here yet"]
- Tanpa `String` atau `Substring`: pakai `str` atau `std.bytes.Bytes`. [Verified at the pin: guide traps, "Not here yet"]
- Tanpa `dyn`, associated types, atau metode trait generik: pakai `enum`, `<T: Trait>`, atau `service` dengan `layer` per kasus. [Verified at the pin: guide traps, "Not here yet"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/20-traps-current-gaps/gaps.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/20-traps-current-gaps/gaps.blood`. Harapan: empat baris di bawah Samples dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
