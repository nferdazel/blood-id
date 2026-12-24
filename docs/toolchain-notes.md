# Toolchain notes: Blood v0.0.21

Pin: `v0.0.21`, commit `37743b769c9addf5c6ed0357caede6d6e8979992`.

Source for all commands in this file: the installed binary at `$BLOOD_HOME/bin/blood` (or `~/.blood/bin/blood`), version `0.0.21`. The installer comes from `tools/install/install.sh` at commit `37743b7`.

Checked on 2026-12-24 with the binary that the installer placed on the same date.

## Version output

Exact output of `blood --version`:

```text
blood 0.0.21 (#6a1e4800, store vintage #84dcf744)
```

## Install commands

Run these commands to install the pin from commit `37743b7`:

```sh
curl -fsSL -o /tmp/blood-install.sh https://raw.githubusercontent.com/anomalyco/blood/37743b769c9addf5c6ed0357caede6d6e8979992/tools/install/install.sh
sh /tmp/blood-install.sh --version 0.0.21
~/.blood/bin/blood --version
```

The installer does not edit a shell profile. It writes the toolchain under `~/.blood`.

## Commands for the book

The package command is `blood new`. `blood --help` lists no `create` command.

| Book action | Command |
| --- | --- |
| Create a package | `blood new [PATH]` |
| Check a package or path | `blood check [PATH\|SYM...]` |
| Build an entry | `blood build [ENTRY]` |
| Run an entry or a script | `blood run [ENTRY \| FILE.blood]` |
| Run the tests | `blood test [TARGET...]` |

Notes from `blood --help` (version 0.0.21):

- `new` creates a package, a library (`--lib`), or a workspace (`--workspace`).
- `check` typechecks and checks ownership.
- `build` compiles a binary, a shared library, WebAssembly, or IR.
- `run` builds and runs an entry or a `.blood` script.
- `test` runs tests.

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

## Open

- The build line reports `#6a1e4800`. GitHub has no commit with that prefix in `anomalyco/blood` (HTTP 422). The release `v0.0.21` names `37743b7` as its target. Until the hash is explained, do not cite it as part of the pin.
