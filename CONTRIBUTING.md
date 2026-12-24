# Contributing

This repository is the source of *Blood: A Pinned Guide*. The book is pinned to Blood `v0.0.21`
at commit `37743b769c9addf5c6ed0357caede6d6e8979992`.

## Before you send a change

The gate must pass before you send a change:

```sh
./task check
```

`./task check` runs `./task verify` and `./task build`. `./task verify` compiles and runs every
sample with the pinned toolchain. It prints `SUMMARY n/n passed, 0 failed`. Anything else is a
failure.

A chapter change updates `en.md` and `id.md` in the same change. Both files carry the same
frontmatter keys and the same section order.

Do not add a machine-specific path. Use `$BLOOD_HOME`, `~/.blood`, or a path relative to the
repository root.

Do not add a secret, a token, or a private URL. Report a leaked credential as described in
[`SECURITY.md`](SECURITY.md).

## Provenance

A claim about compiler behavior is either verified at the pin or stated by the project. A verified
claim cites the run at `v0.0.21`, or a file and line at commit `37743b7`. A stated claim cites the
README or the website, and says that it was not tested. Never present a stated claim as verified.

## License

Book text is CC BY-SA 4.0 ([`LICENSE`](LICENSE)). Code and scripts are MIT
([`LICENSE-CODE`](LICENSE-CODE)).
