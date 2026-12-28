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

# Traps and Current Gaps

## What this chapter is for

This chapter lists the common refusals and runtime traps at the pin. It also names what Blood does not have at this pin. Chapter 10 supplies borrow, mut, and move. Chapter 13 supplies failures. The package commands are covered in chapter 18.

## Accepted replacements

Blood has no `+` for strings. `s.push(t)` appends text. [Verified at the pin: guide language, "Types & ownership"; Verified at the pin: sample gaps.blood]

Blood has no `as`. Write a conversion method such as `n.to_u64()`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

An integer conversion never traps. A value that does not fit wraps. The sample limits `n` with `std.num.max(n, 0).to_u64()` and prints `clamped=0`. [Verified at the pin: guide traps, "Runtime traps"; Verified at the pin: sample gaps.blood]

`Vec.iter()` and `Map.iter()` do not exist. The sample iterates a `Vec` with `for x in v` and a `Map` with `m.for_each`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

`Vec.get(i)` and `Map.get(k)` clone on a hit. The sample reads with `v.get_view(0)` and `m.get_view("a")`. [Verified at the pin: guide traps, "Clone and ownership traps"; Verified at the pin: sample gaps.blood]

A slice is a view. The sample writes `let tail: view str = text[5..text.len()]`. The traps card gives this form to avoid a slice allocation. [Verified at the pin: guide traps, "Clone and ownership traps"; Verified at the pin: sample gaps.blood]

Blood has no import statements. The sample calls `std.sys.Stdio.write_out` by its full path. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

Blood has no `String` or `Substring` type. The sample uses `str` and `view str`. [Verified at the pin: guide traps, "Not here yet"; Verified at the pin: sample gaps.blood]

## What the security policy states

The security policy at the pin says unsafe memory operations need `std.Unsafe`. Only `std`, the compiler, and local packages that declare `ffi` can use it. Downloaded packages cannot use it, even with `allow_ffi`. [Verified at the pin: .github/SECURITY.md at 427981f]

The policy says the ownership checker is early pre-alpha and still accepts some unsafe programs. It also says safety depends on the compiler, the runtime, `std`, LLVM, and any native code you link. [Verified at the pin: .github/SECURITY.md at 427981f]

The policy says native code is trusted. `allow_ffi: true` lets a package run native code with the program's privileges. Native code is not a sandbox. [Verified at the pin: .github/SECURITY.md at 427981f]

The policy warns against a `.blood/` folder from a repository you do not trust. [Verified at the pin: .github/SECURITY.md at 427981f]

`requires` and `ensures` are checked while the program runs. They are not proofs. [Verified at the pin: .github/SECURITY.md at 427981f]

`std.Map` has a predictable hash. Use `std.SecureMap` for untrusted keys. [Verified at the pin: .github/SECURITY.md at 427981f]

Windows support is experimental throughout `0.x`. The command log `~/.blood/calls.jsonl` is off unless you set `BLOOD_CALLS`. [Verified at the pin: .github/SECURITY.md at 427981f]

This chapter records these statements and makes no claim that Blood is safe.

## The sample

The sample is `samples/20-traps-current-gaps/gaps.blood`:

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

Run it:

```sh
$BLOOD run samples/20-traps-current-gaps/gaps.blood
```

The sample uses no network, file, or standard input. [Verified at the pin: sample gaps.blood]

## Samples

- `samples/20-traps-current-gaps/gaps.blood`, stdout from `$BLOOD run`:

  ```text
  text=blood-id
  clamped=0
  first=1 got=1 tail=-id
  items=4 sum=10 pairs=a=1,
  ```

- `./task verify` prints:

  ```text
  PASS samples/20-traps-current-gaps/gaps.blood exit=0
  ```

## Not run by this book

This book does not run a sample for any refusal or runtime trap below. Each entry gives the trap and the replacement. [Verified at the pin: guide traps, "CLI and refusals"; Verified at the pin: guide traps, "Runtime traps"]

### CLI and refusals

`blood --json check` prints `{ ok, diagnostics }`. Outside a `package.blood` or `workspace.blood` tree, `check`, `test`, and `build` exit 2 with `no_project`. The package commands are covered in chapter 18. [Verified at the pin: guide traps, "CLI and refusals"]

`--read-only-store` needs an accepted head. Run `blood check` first. `--frozen` is a separate flag at the pin. The 0.1.0 text used it for this refusal. [Verified at the pin: guide traps, "CLI and refusals"; Verified at the pin: compiler/drive/admit/pipeline.blood at 427981f]

- `untyped_literal`: annotate the literal or add a suffix, such as `let x: u64 = 5` or `5u64`. [Verified at the pin: guide traps, "CLI and refusals"]
- `unbound_name`, `dot_call`: check the spelling. Use `.Some(x)` or `.None` for values. [Verified at the pin: guide traps, "CLI and refusals"]
- `syntax_error`: Blood has no `/* */` comments. Use `//` or `///`. `region` and `recur` are keywords, so write `r#region`. Parenthesize a `{ .. }` value or closure in an `if`, `while`, `for`, or `match` header. [Verified at the pin: guide traps, "CLI and refusals"]
- `loop_arity_mismatch`, `infinite_loop_without_type`: `continue(..)` passes all state. A `loop` needs `break` or `return`, or use `while true { .. }`. [Verified at the pin: guide traps, "CLI and refusals"]
- `moved_read_param`, `region_escape_return`: a read parameter needs `move` or a clone. A view cannot outlive its `provide { std.mem.Arena }` block. [Verified at the pin: guide traps, "CLI and refusals"]
- `totality_violation`: for `requires a < b` on `K: Ord`, `blood check` verifies the trait signature. At specialization, `build`, `run`, and `test` must prove the concrete method terminates without effects. [Verified at the pin: guide traps, "CLI and refusals"]
- `service_wiring`: declare `fn f() needs { std.os.Libc }`. Use `provide` at the root, or in a helper that has the service. [Verified at the pin: guide traps, "CLI and refusals"]

### Runtime traps

A built program exits 101 on a trap and 1 on an uncaught failure. A native `blood test` run exits 1 on a trap. [Verified at the pin: guide traps, "Runtime traps"]

Checked `+`, `-`, `*`, and unary `-` trap on overflow with `integer_overflow`. Shift counts trap with `shift_out_of_bounds`. Division traps with `division_by_zero`. [Verified at the pin: guide traps, "Runtime traps"]

`@overflow(wrap)` wraps arithmetic and masks shift counts. Division by zero and signed `MIN / -1` still trap. [Verified at the pin: guide traps, "Runtime traps"]

Integer conversions never trap. A value that does not fit wraps: with `let n: i64 = -4`, `n.to_u64()` is 18446744073709551612. Limit it first with `std.num.max(n, 0).to_u64()` or `std.num.clamp(n, 0, 255).to_u8()`. A float stops at the type's limits instead, and NaN gives 0. [Verified at the pin: guide traps, "Runtime traps"]

`bounds_check`: use `v.get(i)?`. [Verified at the pin: guide traps, "Runtime traps"]

`utf8_boundary`: a `str` slice `s[a..b]` that cuts a character in two traps. The runtime hint names `s.is_char_boundary` and `s.floor_char_boundary`. For text from outside, collect bytes in a `std.bytes.Bytes`, then use `bytes.to_str()?`. [Verified at the pin: guide traps, "Runtime traps"; run with v0.0.25 on `"héllo"`, `s[0..2]` exits 101 with `blood trap: utf8_boundary`]

Contracts report `requires_violation` or `ensures_violation`. An assertion reports `assertion_failed`. [Verified at the pin: guide traps, "Runtime traps"]

Ownership traps include `empty_read`, `use_after_free`, `double_free`, and `change_under_view`. [Verified at the pin: guide traps, "Runtime traps"]

`step_budget_exceeded`, `heap_budget_exceeded`, and `buffer_copy_budget_exceeded` hit `max_steps`, `max_heap_allocs`, and `max_buffer_copies`. Put `@budget(max_heap_allocs: 0)` on a test wrapper, not a hot leaf. [Verified at the pin: guide traps, "Runtime traps"]

Blood has no guaranteed tail calls. Use `loop` with `continue(...)`. Hostile keys can slow an unseeded `Map`, `Set`, or `std.OrderedMap`. Use `std.SecureMap<K, V>`. [Verified at the pin: guide traps, "Runtime traps"]

### Clone and ownership traps

- `Vec.append_cloned(mut v, more)`: prefer `append_move(mut v, move more)` or `append_copy`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `Vec.slice(v, a, b)`: prefer `v.view_of()[a..b]` or `v.slice_mut(a, b)`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `v.get(i)`, `find(p)`, `filter(k)`: prefer `v.get_view(i)` or `v[i]`, `find_index(p)`, or `retain(k)`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `Map.get`, `get_str`, and `lookup*`; `std.OrderedMap.get` and `*_at`: prefer `get_view(k)`, `get_view_str(key)`, `key_view_at(i)`, or `value_view_at(i)`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `Map.keys`, `values`, and `entries`: prefer `keys_view()`, `values_view()`, `for_each`, or `into_entries()`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `std.buf.get<T>` borrows and traps. `Vec.get`, `std.json.Value.get`, and `at` clone. Use `get_view` or `at_view`. `to_str()` is owned, so drop `.clone()`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- Avoid a slice allocation. Write `let tail: view str = s[a..b]`. [Verified at the pin: guide traps, "Clone and ownership traps"]
- `for x in vec` borrows. `for x in move v` owns and drains in FIFO order. For a queue, use `std.VecDeque`. After `v[last]`, use `v.truncate(last)`. No `move v[i]`: use `std.Vec.replace(mut v, i, move x)` or `std.Vec.take(mut v, i)`. [Verified at the pin: guide traps, "Clone and ownership traps"]

### Not here yet

- No imports: only `@prelude` items are bare. Use full paths for `std`, `bind`, `cli`, `abi`, and `ws`. [Verified at the pin: guide traps, "Not here yet"]
- No implicit sharing: `Box<T>` owns one value. No arithmetic overloads or `as`. Write `x.to_u8()` or `x.to_u64()`. [Verified at the pin: guide traps, "Not here yet"]
- No `Map.iter()` or `Vec.iter()`: use `for_each`, `Vec.map`, `Vec.filter`, or `Vec.fold`. [Verified at the pin: guide traps, "Not here yet"]
- Second-class closures cannot name failures. Pass closure literals directly. Inline `Shared.with_mutex` callbacks may `fail` or use `?` via `fails E`. [Verified at the pin: guide traps, "Not here yet"]
- No `String` or `Substring`: use `str` or `std.bytes.Bytes`. [Verified at the pin: guide traps, "Not here yet"]
- No `dyn`, associated types, or generic trait methods: use an `enum`, `<T: Trait>`, or a `service` with a `layer` per case. [Verified at the pin: guide traps, "Not here yet"]

## Checks

1. From the repository root, run `./task verify`. Expected: `PASS` for `samples/20-traps-current-gaps/gaps.blood` and a final `SUMMARY` line that ends in `0 failed`. Exit code 0.
2. Run `$BLOOD run samples/20-traps-current-gaps/gaps.blood`. Expected: the four lines under Samples and exit code 0.

## Chapter checklist

draft 2026-12-24
