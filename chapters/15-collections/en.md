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

# Collections: Vec, Map, and Set

## What this chapter is for

This chapter stores values in `Vec`, `Map`, and `Set`, reads them with `get_view` rather than cloning `get`, and iterates without `.iter()`. Chapter 11 supplies views, and chapter 13 supplies failures.

## Vec, Map, and Set

`Vec<T>`, `Map<K, V>`, and `Set<T>` are in the prelude. Blood has no `std.collections` import for them. [Verified at the pin: guide std, "std.Vec<T>"; Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

`Vec<T>` has `.len()`, `.is_empty()`, and `.contains(T)`. Mutable methods include `.push(move x: T)`, `.pop()`, `.clear()`, and `.sort()`. [Verified at the pin: guide std, "std.Vec<T>"]

`Map<K, V>` and `Set<T>` require keys and items that satisfy `Eq` and `Hash`. `Map.new<K, V>()` and `Set.new<T>()` make empty collections. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

A `Map` keeps insertion order until `.remove`. `Map.shift_remove(K)` keeps insertion order, and `std.OrderedMap` keeps order after `.remove`. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

The sample inserts `b`, `a`, `c` into a `Map` and iterates with `for_each`. The output is `map=b=2,a=1,c=3,`. [Verified at the pin: sample collections.blood]

The sample inserts `z`, `a`, `m` into a `Set` and iterates `items_view()`. The output is `set=z,a,m,`. [Verified at the pin: sample collections.blood]

## Reading with get_view

`Vec.get(i)` returns `T` and fails `NotFound`. It clones the value. `Vec.get_view(i)` returns `Option<view T>` and borrows without a clone. [Verified at the pin: guide std, "std.Vec<T>"; Verified at the pin: guide traps, "Clone and ownership traps"]

`Map.get(K)` returns `V` and fails `NotFound`. `Map.get_view(K)` returns `Option<view V>`, and `Map.lookup(K)` returns `Option<V>`. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

The style card says to use `m.get_view(k)` when a borrow will do. It also says `m.get(k) ?? d` clones on a hit. [Verified at the pin: guide style, "Everyday idioms"]

The sample calls `v.get(0)?` and `v.get_view(1)`. The output is `get=10 view=20`. [Verified at the pin: sample collections.blood]

## Iteration without .iter()

`Map.iter()` and `Vec.iter()` do not exist. For a map, use `for_each`. For a sequence, use a `for` loop, `Vec.map`, `Vec.filter`, or `Vec.fold`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: guide language, "Loops"]

`for x in vec` borrows the vector. `for x in move xs` takes ownership. [Verified at the pin: guide traps, "Clone and ownership traps"]

The sample iterates a `Vec` with `for x in v`, a `Map` with `m.for_each`, and a `Set` with `for k in st.items_view()`. [Verified at the pin: sample collections.blood]

## A comprehension from the style card

The style card shows a comprehension with `.clone()`: `let names = [entry.name.clone() for entry in entries if entry.ok]`. [Verified at the pin: guide style, "Style and Idioms"]

The sample uses `let names = [e.name.clone() for e in entries if e.ok]` on three `Entry` values. The output is `comp=ann,cy,`. [Verified at the pin: sample collections.blood]

## The sample

The sample is `samples/15-collections/collections.blood`:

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

Run it:

```sh
$BLOOD run samples/15-collections/collections.blood
```

The sample uses no network, file, or input. [Verified at the pin: sample collections.blood]

## Samples

- `samples/15-collections/collections.blood`, stdout from `$BLOOD run`:

  ```text
  vec=10,20, get=10 view=20
  map=b=2,a=1,c=3,
  set=z,a,m,
  comp=ann,cy,
  ```

- `./task verify` prints:

  ```text
  PASS samples/15-collections/collections.blood exit=0
  ```

## Not run by this book

`std.SecureMap<K, V>` exists. The traps card says hostile keys can slow an unseeded `Map`, `Set`, or `std.OrderedMap`, and recommends `std.SecureMap<K, V>`. This book does not run a sample with `std.SecureMap`. [Verified at the pin: guide traps, "Runtime traps"]

`std.OrderedMap` is not in the prelude. It keeps insertion order after `.remove`. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/15-collections/collections.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/15-collections/collections.blood`. Expected stdout: `vec=10,20, get=10 view=20`, `map=b=2,a=1,c=3,`, `set=z,a,m,`, `comp=ann,cy,`, and exit code 0.

## Chapter checklist

draft 2026-12-24
