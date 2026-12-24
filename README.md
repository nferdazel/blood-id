# Blood: A Pinned Guide

`blood-id` is the source of *Blood: A Pinned Guide* (*Learning the language against one fixed
release*). The book teaches the Blood language against one fixed toolchain release:

- Version: `v0.0.21`
- Commit: `37743b769c9addf5c6ed0357caede6d6e8979992`

The book ships two editions, Indonesian and English. Each chapter has an `en.md` file and an
`id.md` file with the same frontmatter and the same sample list. A chapter change touches both
files.

Every sample in the book compiles and runs with the pinned toolchain. `tools/verify-samples.sh`
proves this.

## Commands

`./task help` prints the command list:

```sh
./task build      # render both editions into public/
./task verify     # compile and run every sample at the pinned toolchain
./task check      # verify then build
./task version    # print the book version from VERSION
./task gate       # contract + shell syntax + secret scan + tool checks
./task gate-full  # gate + verify the samples + render the book
./task help       # show the command list
```

## Layout

| Path | Contents |
| --- | --- |
| `chapters/NN-slug/` | one folder per chapter, `en.md` and `id.md` |
| `samples/` | one sample per verified program |
| `tools/` | build and verification scripts |
| `docs/` | decisions, tasks, and toolchain notes |
| `public/` | render output, not tracked |

## Toolchain

Set `BLOOD_HOME` when the toolchain is not in `~/.blood`. Set `QUARTO` when the Quarto binary is
not on `PATH`. The book uses Quarto `1.10.19`.

The book text is CC BY-SA 4.0. Samples, `task`, and `tools/` are MIT.
