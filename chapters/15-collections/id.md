---
chapter: 15
title: Collections: Vec, Map, and Set
job: Store values in `Vec`, `Map`, and `Set`, read them with `get_view` rather than cloning `get`, and iterate without `.iter()`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/15-collections/collections.blood"]
glossary_added: ["Vec", "Map", "Set", "insertion order", "comprehension"]
---

# Koleksi: Vec, Map, dan Set

## Untuk apa bab ini

Bab ini menyimpan nilai di `Vec`, `Map`, dan `Set`, membacanya dengan `get_view` alih-alih mengkloning `get`, dan beriterasi tanpa `.iter()`. Bab 11 menyediakan view, dan bab 13 menyediakan kegagalan.

## Vec, Map, dan Set

`Vec<T>`, `Map<K, V>`, dan `Set<T>` ada di prelude. Blood tidak punya impor `std.collections` untuk ketiganya. [Verified at the pin: guide std, "std.Vec<T>"; Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

`Vec<T>` punya `.len()`, `.is_empty()`, dan `.contains(T)`. Method mutable mencakup `.push(move x: T)`, `.pop()`, `.clear()`, dan `.sort()`. [Verified at the pin: guide std, "std.Vec<T>"]

`Map<K, V>` dan `Set<T>` membutuhkan key dan item yang memenuhi `Eq` dan `Hash`. `Map.new<K, V>()` dan `Set.new<T>()` membuat koleksi kosong. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

`Map` mempertahankan urutan penyisipan sampai `.remove`. `Map.shift_remove(K)` mempertahankan urutan penyisipan, dan `std.OrderedMap` mempertahankan urutan setelah `.remove`. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

Sample menyisipkan `b`, `a`, `c` ke `Map` lalu beriterasi dengan `for_each`. Outputnya `map=b=2,a=1,c=3,`. [Verified at the pin: sample collections.blood]

Sample menyisipkan `z`, `a`, `m` ke `Set` lalu beriterasi dengan `items_view()`. Outputnya `set=z,a,m,`. [Verified at the pin: sample collections.blood]

## Membaca dengan get_view

`Vec.get(i)` mengembalikan `T` dan gagal dengan `NotFound`. Method ini mengkloning nilainya. `Vec.get_view(i)` mengembalikan `Option<view T>` dan meminjam tanpa klon. [Verified at the pin: guide std, "std.Vec<T>"; Verified at the pin: guide traps, "Clone and ownership traps"]

`Map.get(K)` mengembalikan `V` dan gagal dengan `NotFound`. `Map.get_view(K)` mengembalikan `Option<view V>`, dan `Map.lookup(K)` mengembalikan `Option<V>`. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

Kartu style menyarankan `m.get_view(k)` bila pinjaman sudah cukup. Kartu itu juga menyebut bahwa `m.get(k) ?? d` mengkloning saat kunci ada. [Verified at the pin: guide style, "Everyday idioms"]

Sample memanggil `v.get(0)?` dan `v.get_view(1)`. Outputnya `get=10 view=20`. [Verified at the pin: sample collections.blood]

## Iterasi tanpa .iter()

`Map.iter()` dan `Vec.iter()` tidak ada. Untuk map, gunakan `for_each`. Untuk urutan nilai, gunakan loop `for`, `Vec.map`, `Vec.filter`, atau `Vec.fold`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: guide language, "Loops"]

`for x in vec` meminjam vector. `for x in move xs` mengambil kepemilikan. [Verified at the pin: guide traps, "Clone and ownership traps"]

Sample beriterasi pada `Vec` dengan `for x in v`, pada `Map` dengan `m.for_each`, dan pada `Set` dengan `for k in st.items_view()`. [Verified at the pin: sample collections.blood]

## Comprehension dari kartu style

Kartu style menunjukkan comprehension dengan `.clone()`: `let names = [entry.name.clone() for entry in entries if entry.ok]`. [Verified at the pin: guide style, "Style and Idioms"]

Sample memakai `let names = [e.name.clone() for e in entries if e.ok]` pada tiga nilai `Entry`. Outputnya `comp=ann,cy,`. [Verified at the pin: sample collections.blood]

## Sample

Sample ada di `samples/15-collections/collections.blood`:

```blood
// Syntax source: docs/guide/style.md and skills/blood/examples/top3.blood at commit 427981f, and blood guide std (served by the pinned binary).
namespace collections_demo

pub struct Entry { name: str, ok: bool }

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    let v: Vec<u64> = []
    v.push(10)
    v.push(20)
    let vs = ""
    for x in v { vs.push("$x,") }
    let cloned = try {
        let n = v.get(0)?
        "get=$n"
    } catch { std.NotFound {} => "missing" }
    let borrowed = if v.get_view(1) is .Some(x) { "view=$x" } else { "view=missing" }
    let m: Map<str, u64> = Map.new()
    m.insert("b", 2)
    m.insert("a", 1)
    m.insert("c", 3)
    let ms = ""
    m.for_each { k, n => ms.push("$k=$n,") }
    let st: Set<str> = Set.new()
    let _ = st.insert("z")
    let _ = st.insert("a")
    let _ = st.insert("m")
    let ss = ""
    for k in st.items_view() { ss.push("$k,") }
    let entries = [
        Entry { name: "ann", ok: true },
        Entry { name: "bob", ok: false },
        Entry { name: "cy", ok: true },
    ]
    let names = [e.name.clone() for e in entries if e.ok]
    let cs = ""
    for n in names { cs.push("$n,") }
    std.sys.Stdio.write_out("vec=$vs $cloned $borrowed\nmap=$ms\nset=$ss\ncomp=$cs\n")?
}
```

Jalankan:

```sh
$BLOOD run samples/15-collections/collections.blood
```

Sample tidak memakai jaringan, berkas, atau input. [Verified at the pin: sample collections.blood]

## Samples

- `samples/15-collections/collections.blood`, stdout dari `$BLOOD run`:

  ```text
  vec=10,20, get=10 view=20
  map=b=2,a=1,c=3,
  set=z,a,m,
  comp=ann,cy,
  ```

- `./task verify` mencetak:

  ```text
  PASS samples/15-collections/collections.blood exit=0
  ```

## Tidak dijalankan oleh buku ini

`std.SecureMap<K, V>` ada. Kartu traps menyebut key berbahaya dapat memperlambat `Map`, `Set`, atau `std.OrderedMap` tanpa seed, lalu menyarankan `std.SecureMap<K, V>`. Buku ini tidak menjalankan sample dengan `std.SecureMap`. [Verified at the pin: guide traps, "Runtime traps"]

`std.OrderedMap` tidak ada di prelude. `std.OrderedMap` mempertahankan urutan penyisipan setelah `.remove`. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

## Cek

1. Dari akar repositori, jalankan `./task verify`. Harapan: `PASS` untuk `samples/15-collections/collections.blood` dan baris `SUMMARY` terakhir yang berakhir dengan `0 failed`. Kode keluar 0.
2. Jalankan `$BLOOD run samples/15-collections/collections.blood`. Harapan stdout: `vec=10,20, get=10 view=20`, `map=b=2,a=1,c=3,`, `set=z,a,m,`, `comp=ann,cy,`, dan kode keluar 0.

## Chapter checklist

draft 2026-12-24
