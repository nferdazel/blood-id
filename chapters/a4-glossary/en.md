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

# Glossary

## What this appendix lists

This appendix defines 51 terms that the chapters use with a fixed meaning. Each entry gives one definition, the chapter where the term first appears, and the guide card that confirms the definition. Entries run in order of first chapter.

## Terms

- **namespace**: A `namespace a.b` line starts a namespace. It runs to the next `namespace` line or to the end of the file. First appears in chapter 3. [Verified at the pin: guide language, "Blood Language"]
- **dot path**: A name written with dots that reaches an item in a namespace or package, such as `shop.cart.total`. Blood has no import statements. First appears in chapter 3. [Verified at the pin: guide language, "Blood Language"]
- **binding**: A local name declared with `let`. A `let` binding is mutable, and Blood has no `mut` keyword on a binding. First appears in chapter 3. [Verified at the pin: guide language, "Types & ownership"]
- **refusal**: A compile-time rejection that reports a code. `blood --json check` prints `{ ok, diagnostics }`. First appears in chapter 3. [Verified at the pin: guide traps, "CLI and refusals"]
- **checked arithmetic**: The default mode `@overflow(trap)`. The operators `+`, `-`, `*`, and unary `-` trap when the result overflows. First appears in chapter 4. [Verified at the pin: guide perf, "Budgets and overflow"]
- **overflow wrap**: The mode `@overflow(wrap)` on one function. It makes `+`, `-`, `*`, and unary `-` wrap, and it masks shift counts. First appears in chapter 4. [Verified at the pin: guide perf, "Budgets and overflow"]
- **trap**: A runtime failure of a built program. A built program exits 101 on a trap. First appears in chapter 4. [Verified at the pin: guide traps, "Runtime traps"]
- **string interpolation**: Text inserted into a `str` with `"$name"` or `"${expr}"`. The inserted type must implement `Show`. First appears in chapter 5. [Verified at the pin: guide language, "Types & ownership"]
- **raw string**: A string written `r#"..."#`. Escapes stay as written, so `r#"a\nb"#` holds the characters `\` and `n`. First appears in chapter 5. [Verified at the pin: guide language, "Types & ownership"]
- **loop state**: The values declared in `loop (i: u64 = 0, acc: u64 = 0)`. `continue(..)` passes all state on, and `break value` returns the loop value. First appears in chapter 6. [Verified at the pin: guide language, "Loops"]
- **derive**: The attribute `@derive(Copy, Eq)` that gives a struct or enum the listed traits. First appears in chapter 7. [Verified at the pin: guide language, "Definitions & visibility"]
- **refined type**: A type that states a condition with `where`. `type Percent = u64 where self <= 100` traps on violation. First appears in chapter 7. [Verified at the pin: guide language, "Types & ownership"]
- **exhaustive match**: A `match` expression that covers every variant. A missing arm is refused with `non_exhaustive_match`. First appears in chapter 8. [Verified at the pin: guide language, "Pattern matching"]
- **pattern guard**: An `if` condition after a pattern. A guard only reads. First appears in chapter 8. [Verified at the pin: guide language, "Pattern matching"]
- **tail return**: The last expression of a function body. It is the value of the function, and it needs no `return`. First appears in chapter 9. [Verified at the pin: guide language, "Functions, failures, closures"]
- **method**: A `T.f` function whose first parameter has type `T`. A call `l.total()` uses it. First appears in chapter 9. [Verified at the pin: guide language, "Definitions & visibility"]
- **inline closure**: A closure written straight in a call, such as `xs.filter { x => x % 2 == 0 }`. A stored closure has the type `fn(T) -> R` and captures nothing. First appears in chapter 9. [Verified at the pin: guide language, "Functions, failures, closures"]
- **runtime contract**: A `requires` or `ensures` clause on a signature. The program checks it while it runs. It is not a proof. First appears in chapter 9. [Verified at the pin: guide language, "Functions, failures, closures"; Verified at the pin: .github/SECURITY.md at 427981f]
- **view**: A read-only borrow. `view str` and `[T]` borrow storage; a plain `str` owns, and `-> view str` lends. First appears in chapter 10. [Verified at the pin: guide ownership, "Words"]
- **holder**: A value that holds a view, such as a local, a `view T` field, or a `Vec<view T>`. The loan ends at the holder's last use. First appears in chapter 10. [Verified at the pin: guide ownership, "Words"]
- **read borrow**: A parameter written `x: T`. The function reads the value and does not take ownership. First appears in chapter 10. [Verified at the pin: guide ownership, "Call sites"]
- **exclusive borrow**: A parameter written `mut x: T`. The function may write to it. Write `mut` at the definition and at the call site. First appears in chapter 10. [Verified at the pin: guide ownership, "Call sites"]
- **move**: A parameter written `move x: T`. The call takes ownership. Write `move` at the definition and at the call site. First appears in chapter 10. [Verified at the pin: guide ownership, "Call sites"]
- **clone**: A copy of an owner made with `.clone()`. A value with `@derive(Copy)` copies on assignment, and other values move. First appears in chapter 10. [Verified at the pin: guide ownership, "Words"; Verified at the pin: guide language, "Types & ownership"]
- **slice**: A range `s[a..b]` of a value. It is a view into its lender. On a `str` it has type `view str`. First appears in chapter 11. [Verified at the pin: guide bytes, "Views and slices"; Verified at the pin: guide ownership, "Words"]
- **lender**: The value whose storage a view borrows. A view cannot outlive its lender's block. First appears in chapter 11. [Verified at the pin: guide ownership, "Rules (refusal)"]
- **owner**: A value that frees its storage. `.clone()` duplicates it, and `.to_owned()` turns a view into one. First appears in chapter 11. [Verified at the pin: guide ownership, "Words"]
- **linear**: A value that must be released once, such as `std.os.Fd`, `DirFd`, `Task<T, E>`, `kv.KvDb`, or `Shared<T>`. First appears in chapter 12. [Verified at the pin: guide ownership, "Linear types"]
- **defer**: A statement `defer action` that runs in reverse order on fallthrough, `return`, `?`, `fail`, `break`, and `continue`. Traps skip it. First appears in chapter 12. [Verified at the pin: guide effects, "defer and errdefer"]
- **errdefer**: A statement `errdefer action` that runs only on failure. It cannot fail. First appears in chapter 12. [Verified at the pin: guide effects, "defer and errdefer"]
- **provide**: A root block that wires layers, written `provide { L } { .. }`. A root leaves what it provides out of its own `needs`. First appears in chapter 12. [Verified at the pin: guide effects, "Services and provide"]
- **failure**: An error that a function raises. The type is a struct or enum that satisfies `Discard`. First appears in chapter 13. [Verified at the pin: guide effects, "Signatures"]
- **fails**: The clause `fails { .. }` that lists the failure types of a function. First appears in chapter 13. [Verified at the pin: guide effects, "Signatures"]
- **try/catch**: The form `try { .. } catch { .. }` that handles a failure. `?` propagates a failure, and `??` supplies a default. First appears in chapter 13. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]
- **service**: A capability that a function body uses, named in `needs { S }`. A `needs` clause cannot name a layer, value, or function. First appears in chapter 14. [Verified at the pin: guide effects, "Signatures"]
- **needs**: The clause `needs { S }` that lists the services or bundles that a function body uses. First appears in chapter 14. [Verified at the pin: guide effects, "Signatures"]
- **layer**: An implementation of a service that a root wires with `provide { L }`. A layer takes `view` or `move` state. First appears in chapter 14. [Verified at the pin: guide effects, "Services and provide"]
- **Vec**: The growable sequence `Vec<T>`. It is in the prelude and needs no import. First appears in chapter 15. [Verified at the pin: guide std, "std.Vec<T>"]
- **Map**: The key-value collection `Map<K, V>`. Keys satisfy `Eq` and `Hash`. It is in the prelude. First appears in chapter 15. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]
- **Set**: The collection `Set<T>` of unique items. Items satisfy `Eq` and `Hash`. It is in the prelude. First appears in chapter 15. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]
- **insertion order**: The order in which items entered a `Map`. A `Map` keeps it until `.remove`, and `.shift_remove(K)` keeps it. First appears in chapter 15. [Verified at the pin: guide std, "std.Map<K,V> & std.Set<T>"]
- **comprehension**: A list built with `for` and `if`, such as `[e.name.clone() for e in entries if e.ok]`. First appears in chapter 15. [Verified at the pin: guide style, "Style and Idioms"]
- **bytes**: Raw data held as `[u8]`, `Vec<u8>`, or the `std.bytes.Bytes` buffer. A `str` holds UTF-8 text. First appears in chapter 16. [Verified at the pin: guide bytes, "Bytes, Slices and Text"]
- **byte literal**: A literal `b"..."` of type `[u8; N]`. First appears in chapter 16. [Verified at the pin: guide bytes, "Views and slices"]
- **buffer**: A growable byte store, `std.bytes.Bytes`. `.into_vec()` returns its storage with no copy. First appears in chapter 16. [Verified at the pin: guide bytes, "Bytes, Slices and Text"]
- **UTF-8 validation**: A check that bytes form valid UTF-8 text. `Bytes.to_str()` validates and fails `Malformed` on invalid input. First appears in chapter 16. [Verified at the pin: guide bytes, "Ownership and copies"]
- **framing**: A length header before a payload. `put_u32_be(at, value)` writes the length at the header offset. First appears in chapter 16. [Verified at the pin: guide bytes, "Framing"]
- **file system**: The service `std.sys.Fs`. It reads and writes files, and its calls fail `std.sys.IoError`. First appears in chapter 17. [Verified at the pin: guide std, "std.sys.Fs"]
- **memory filesystem**: The test layer `std.sys.MemFs`. `provide { std.sys.MemFs }` gives in-memory files with no real file writes. First appears in chapter 17. [Verified at the pin: guide std, "std.sys.Fs"]
- **exit code**: The number a program returns to its caller. `main` returns `()` or a `u8`, and an uncaught failure exits with 1. First appears in chapter 17. [Verified at the pin: guide effects, "Failures, `?`, `??`, try/catch"]
- **standard input**: The input stream of a program. `std.sys.Stdio.read_in(mut b)` returns 0 at end of input. First appears in chapter 17. [Verified at the pin: guide std, "std.sys.Stdio/Env/Process"]

## Samples

This appendix has no sample.

## Checks

1. From the repository root, run `./task gate`. Expected: exit code 0.
2. Run `$BLOOD guide ownership`. Expected: the output includes the `Words` section.

## Chapter checklist

draft 2026-12-24
