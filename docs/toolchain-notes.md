# Toolchain notes: Blood v0.0.25

Pin: `v0.0.25`, commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. Edition 0.2.0 (ADR-014). Edition 0.1.0 used `v0.0.21` and keeps its own notes at tag `v0.1.0`.

Source for all commands in this file: the installed binary at `$BLOOD_HOME/bin/blood` (or `~/.blood/bin/blood`), version `0.0.25`. The installer comes from `tools/install/install.sh` at commit `427981f`.

Checked on 2026-12-28 with the binary that the installer placed on the same date.

## Version output

Exact output of `blood --version`:

```text
blood 0.0.25 (store vintage #e480e909)
```

Exact output of `blood --json --version`:

```text
{"ok":true,"version":"0.0.25","compiler":"","store_vintage":"e480e909ff3ee1f9b5d59b2ac315f2281f30f8afe0da5bac00010e0267188aee"}
```

## Install commands

Run these commands to install the pin from commit `427981f`:

```sh
curl -fsSL -o /tmp/blood-install.sh https://raw.githubusercontent.com/anomalyco/blood/427981f4d5a53da52eaa1f70b75170bd23c2de46/tools/install/install.sh
sh /tmp/blood-install.sh --version 0.0.25
~/.blood/bin/blood --version
```

The installer does not edit a shell profile. It writes the toolchain under `~/.blood/toolchains/v0.0.25` and sets it as the default. Older toolchains stay in `~/.blood/toolchains/`.

## Commands for the book

The package command is `blood new`. `blood --help` lists no `create` command.

| Book action | Command |
| --- | --- |
| Create a package | `blood new [PATH]` |
| Check a package or path | `blood check [PATH\|SYM...]` |
| Build an entry | `blood build [ENTRY]` |
| Run an entry or a script | `blood run [ENTRY \| FILE.blood]` |
| Run the tests | `blood test [TARGET...]` |

Notes from `blood --help` (version 0.0.25):

- `new` creates a package, a library (`--lib`), or a workspace (`--workspace`).
- `check` typechecks and checks ownership.
- `build` compiles a binary, a shared library, WebAssembly, or IR.
- `run` builds and runs an entry or a `.blood` script.
- `test` runs tests.
- `blood --help-all` also lists `rewrite`, `load`, `cache`, `update`, `daemon`, `lsp`, and `guide`.
- `--frozen` in 0.0.25 means `--locked` and `--offline` with caching on. The flag `--read-only-store` covers a read-only store.

## Source file extension

The first lines of `blood guide language` say: `Each .blood file belongs to one package.` This book uses `.blood` for every sample. The full guide was not checked for an extension rule.

## Guide command

`blood guide language` at the pin starts with these lines:

```text
# Blood Language

Each `.blood` file belongs to one package. `namespace a.b` runs to the next `namespace` or the file's end. No imports: write `p.thing`, or a bare `@prelude` name (`Vec`, `Option`, `Result`, `Map`, `Eq`). `//` and `///` only; omit `;`. Dot paths, never `::`.
```

`blood guide packages` at the pin ends its workspace section with:

```text
Start with `blood new [PATH]` (`--lib`, `--workspace`), then `blood check && blood test && blood build app.main -o ./demo` (Clang 16+).
```

## Running a script file

`blood run [ENTRY | FILE.blood] [-- ARGS...]` accepts a `.blood` file path. The book uses this form to run samples without a package manifest.

## Changes from v0.0.21

- The version line no longer prints the commit or image hash for this build. The 0.1.0 open item about `#6a1e4800` does not apply to the 0.0.25 output.
- Workspace caches moved out of `<repo>/.blood/` to the cache directory in v0.0.23 (release notes of v0.0.23, not yet checked in this book).
- The installer checks archive sizes and copies archives into a private temp directory (v0.0.23 and later). The install command above is unchanged.

## Open

- The source line that prints the version without a hash is `compiler/drive/cli.blood` at `427981f`. This note does not cite a line number yet. Chapter 1 checks it.
