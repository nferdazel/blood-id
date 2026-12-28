---
chapter: 19
title: Tests and Test Layers
job: Write `test` blocks with `assert`, replace host services with test layers such as `std.sys.MemFs`, and run them with `blood test`.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: ["samples/19-tests-test-layers/memfs_pkg"]
glossary_added: []
---

# Tests and Test Layers

## What this chapter is for

This chapter covers test blocks, assertions, test layers, and the `blood test` command. Chapter 14 supplies `provide`, and chapter 18 supplies packages. The chapter sample is a package with one test block.

## Test blocks and `assert`

A `test` block checks behavior with `assert`. The sample has an inline test block that asserts a value read from the memory file system. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

## Test layers

A test layer replaces a host service, such as `std.sys.MemFs`. `provide { std.sys.MemFs }` keeps `std.sys.Fs` in memory. [Verified at the pin: guide testing, "Test layers"]

In the sample test block, `provide { std.sys.MemFs }` writes `/note.txt`, reads it back with `read_text`, and checks the value with `assert`. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

## Run tests with `blood test`

`blood test` runs the tests. On the sample package, `blood test` exits 0 and runs one test. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

## Samples

The sample is the package `samples/19-tests-test-layers/memfs_pkg`:

```blood
// package.blood
Package {
    name: "memfs_pkg"
    entry: "memfs_pkg.main"
}
```

```blood
// src/memfs_pkg.blood
// Syntax source: docs/guide/testing.md and skills/blood/examples/memfs.blood at commit 427981f, and blood guide std (served by the pinned binary).
namespace memfs_pkg

pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError } {
    std.sys.Stdio.write_out("hello from memfs_pkg\n")?
}

test "memfs round trip" {
    provide { std.sys.MemFs } {
        std.sys.Fs.write("/note.txt", b"hi")?
        assert std.sys.Fs.read_text("/note.txt")? == "hi"
    }
}
```

From the package root, `$BLOOD check`, `$BLOOD test`, and `$BLOOD run` each exit 0. [Verified at the pin: sample samples/19-tests-test-layers/memfs_pkg]

- `$BLOOD run`, stdout:

  ```text
  hello from memfs_pkg
  ```

- `./task verify` prints:

  ```text
  PASS samples/19-tests-test-layers/memfs_pkg check exit=0
  PASS samples/19-tests-test-layers/memfs_pkg test exit=0
  PASS samples/19-tests-test-layers/memfs_pkg run exit=0
  ```

## Not run by this book

A test block in `*_tests.blood` allows `provide { ... }` and `?`. [Verified at the pin: guide testing, "Tests and assertions"]

An `assert` uses the built-in check in tests, or with `std.test.Asserts` through `needs` or a lexical `provide`. Elsewhere `assert` traps. The comparison `a == b` can show both values. [Verified at the pin: guide testing, "Tests and assertions"]

The helpers are `std.test.assert_eq(label, got, want)` and `fail_msg(label)`. `dbg(expr)` returns the value. It prints to stderr, except on Wasm or in `--release`. [Verified at the pin: guide testing, "Tests and assertions"]

An owned `std.r#test.MemFs.new()` has `write`, `read_text`, `list`, and `remove_tree`. [Verified at the pin: guide testing, "Test layers"]

`std.r#test.TempDir` is a linear layer. The methods `new()`, `with_prefix(p)`, and `new_in(base, p)` need `Fs`, and the first two also need `Env`. They fail `IoError`. The layer also has `t.path()`, `t.join(rel)`, `close(move t)`, and `keep(move t) -> str`. [Verified at the pin: guide testing, "Test layers"; Verified at the pin: std/test/temp_dir.blood at 427981f]

Each `provide` gets fresh state for `std.sys.Clock.Test`, `Env.Test`, and `Stdio.Capture`. The controls are `Clock.TestControl`, `Env.TestControl`, and `Stdio.CaptureControl`. [Verified at the pin: guide testing, "Test layers"]

The stateless layers are `Clock.Fixed`, `Stdio.{Null,BrokenPipe,Full}`, `Random.Fixed`, and `Fs.Empty`. [Verified at the pin: guide testing, "Test layers"]

Put tests in a sibling `foo_tests.blood`. The names `*_spec.blood` and `tests.blood`, and inline `test` blocks, also work. Without `batches`, test files go in their own batch that builds skip. [Verified at the pin: guide packages, "Workspace and tests"]

With `batches`, declare `Batch { name: "tests", marks: [.Test, .Leaf], include: [...], exclude: [...] }`. The first batch that matches a file claims it. [Verified at the pin: guide packages, "Workspace and tests"]

`TARGET...` runs the sibling `*_tests.blood` and 1-hop callers for a non-test file. `--all-reaching` widens the set. [Verified at the pin: guide testing, "`blood test` flags"]

`-k TEXT` filters tests by name, and `--list` lists them only. [Verified at the pin: guide testing, "`blood test` flags"]

`--replay TOKEN` replays a `bt1_` token. [Verified at the pin: guide testing, "`blood test` flags"]

`--dev` is the default at `-O0`. `--release` uses `-O3`. `--guard`, `--asan`, `--tsan`, and `--ubsan` go with them. [Verified at the pin: guide testing, "`blood test` flags"]

`--show-output`, `--slowest N`, `--last`, `--failed`, and `--update` control output and report runs. `--update` can alter sources. [Verified at the pin: guide testing, "`blood test` flags"]

`blood test` exits `2` when no test matches. [Verified at the pin: guide testing, "`blood test` flags"]

Outside a `package.blood` or `workspace.blood` tree, `check`, `test`, and `build` exit 2 with `no_project`. [Verified at the pin: guide traps, "CLI and refusals"]

## Checks

1. From the repository root, run `./task verify`. Expected: a final `SUMMARY` line that ends in `0 failed`, exit code 0.
2. Run `./task check`. Expected: exit code 0, and both editions render.

## Chapter checklist

draft 2026-12-24
