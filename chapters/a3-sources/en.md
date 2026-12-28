---
chapter: C
title: Sources and References
job: Name the citation address, the guide cards, the upstream files, the release record, and the licences this book cites.
blood_version: 0.0.25
blood_commit: 427981f4d5a53da52eaa1f70b75170bd23c2de46
toolchain: $BLOOD_HOME
status: frozen
tech_review: "claude subagent sonnet (T-033 writer and reviewer), 2026-12-28"
editorial_pass:
samples: []
glossary_added: []
---

# Sources and References

## What this appendix lists

This appendix names the sources that the chapters cite. It lists the citation address, the guide cards, the upstream files, the release record, and the licences. The appendix adds no claim about Blood.

## Citation address

The upstream repository is `anomalyco/blood` at commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. The address of a cited file is `https://github.com/anomalyco/blood/blob/427981f4d5a53da52eaa1f70b75170bd23c2de46/<path>`. [Verified at the pin: run in this batch, git rev-parse v0.0.25^{commit} in a clone of the upstream repository]

## Guide cards used

The book cites 10 of the 14 guide cards in `docs/guide/topics.tsv` at the pin. It also cites the reserved topics `overview` and `std`, which the pinned binary serves. The cards `concurrency`, `ui`, `ffi`, and `upgrading` are not cited.

| Topic | Card title |
| --- | --- |
| `language` | Blood Language |
| `ownership` | Ownership and Memory |
| `effects` | Effects, Errors and Diagnostics |
| `bytes` | Bytes, Slices and Text |
| `packages` | Packages and First-Party Libraries |
| `concurrency` | Concurrency and Parallelism |
| `testing` | Testing and Verification |
| `ui` | Native UI and Terminal UI |
| `perf` | Performance and Profiling |
| `ffi` | FFI, C ABI and WebAssembly |
| `style` | Style and Idioms |
| `naming` | Naming (The Blood Lexicon) |
| `traps` | Traps, Gotchas and Current Gaps |
| `upgrading` | Upgrading Blood |

Each topic is in `docs/guide/topics.tsv` at the pin. [Verified at the pin: docs/guide/topics.tsv at 427981f]

The book also cites the dynamic cards `overview` and `std`. [Verified at the pin: run in this batch, $BLOOD guide list]

## Upstream files cited

The chapters and appendices cite these files at commit `427981f`:

- `.github/SECURITY.md`: the security policy. [Verified at the pin: .github/SECURITY.md at 427981f]
- `README.md`: the project description. [Verified at the pin: README.md at 427981f]
- `compiler/drive/admit/pipeline.blood`: the `--read-only-store` refusal text. [Verified at the pin: compiler/drive/admit/pipeline.blood at 427981f]
- `compiler/drive/cli.blood`: the CLI version identity. [Verified at the pin: compiler/drive/cli.blood at 427981f]
- `docs/guide/bytes.md`: the bytes card. [Verified at the pin: docs/guide/bytes.md at 427981f]
- `docs/guide/effects.md`: the effects card. [Verified at the pin: docs/guide/effects.md at 427981f]
- `docs/guide/examples.blood`: the guide examples. [Verified at the pin: docs/guide/examples.blood at 427981f]
- `docs/guide/language.md`: the language card. [Verified at the pin: docs/guide/language.md at 427981f]
- `docs/guide/ownership.md`: the ownership card. [Verified at the pin: docs/guide/ownership.md at 427981f]
- `docs/guide/packages.md`: the packages card. [Verified at the pin: docs/guide/packages.md at 427981f]
- `docs/guide/style.md`: the style card. [Verified at the pin: docs/guide/style.md at 427981f]
- `docs/guide/testing.md`: the testing card. [Verified at the pin: docs/guide/testing.md at 427981f]
- `docs/guide/topics.tsv`: its header names `overview`, `std`, and `list` as reserved topics that `blood guide` serves directly. [Verified at the pin: docs/guide/topics.tsv at 427981f]
- `docs/guide/traps.md`: the traps card. [Verified at the pin: docs/guide/traps.md at 427981f]
- `skills/blood/examples/bytes.blood`: the upstream bytes example. [Verified at the pin: skills/blood/examples/bytes.blood at 427981f]
- `skills/blood/examples/defer.blood`: the upstream defer example. [Verified at the pin: skills/blood/examples/defer.blood at 427981f]
- `skills/blood/examples/hello.blood`: the upstream hello example. [Verified at the pin: skills/blood/examples/hello.blood at 427981f]
- `skills/blood/examples/idioms.blood`: the upstream idioms example. [Verified at the pin: skills/blood/examples/idioms.blood at 427981f]
- `skills/blood/examples/ints.blood`: the upstream integers example. [Verified at the pin: skills/blood/examples/ints.blood at 427981f]
- `skills/blood/examples/io.blood`: the upstream input and output example. [Verified at the pin: skills/blood/examples/io.blood at 427981f]
- `skills/blood/examples/memfs.blood`: the upstream memory filesystem example. [Verified at the pin: skills/blood/examples/memfs.blood at 427981f]
- `skills/blood/examples/par_bytes_tests.blood`: the upstream byte tests example. [Verified at the pin: skills/blood/examples/par_bytes_tests.blood at 427981f]
- `skills/blood/examples/top3.blood`: the upstream collections example. [Verified at the pin: skills/blood/examples/top3.blood at 427981f]
- `skills/blood/examples/tour.blood`: the upstream language tour example. [Verified at the pin: skills/blood/examples/tour.blood at 427981f]
- `tools/install/install.sh`: the installer at the pin. [Verified at the pin: tools/install/install.sh at 427981f]

The `std` and `overview` guide files are not present at the pin. The pinned binary serves those two topics as `blood guide std` and `blood guide overview`. [Verified at the pin: run in this batch, for topic in std overview; do git cat-file -e 427981f:docs/guide/$topic.md; done fails for both]

## Release record

The upstream tag `v0.0.25` resolves to commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. [Verified at the pin: run in this batch, git rev-parse v0.0.25^{commit} in a clone of the upstream repository]

The GitHub release record for `v0.0.25` names the same commit, and it was published at `2026-12-27T06:47:00Z`. [Verified at the pin: the `gh api` command below returned `target_commitish` `427981f4d5a53da52eaa1f70b75170bd23c2de46`, read on 2026-12-28]

Run:

```sh
gh api repos/anomalyco/blood/releases/tags/v0.0.25 --jq '{target_commitish, published_at, tag_name}'
```

The edition 0.1.0 text used the record of `v0.0.21`. That record named commit `37743b769c9addf5c6ed0357caede6d6e8979992` as its `target_commitish`, and it was published at `2026-12-23T22:05:32Z`. [Verified at the pin: `gh api` on the `v0.0.21` release returned the same `target_commitish` and `published_at`, read on 2026-12-28]

## Licences

The text of this book uses CC BY-SA 4.0. The samples and tools use MIT. The `LICENSE` and `LICENSE-CODE` files in this repository hold the full licence texts, and this appendix does not copy them. The repository file `docs/DECISIONS.md` (ADR-003) records this choice.

## Samples

This appendix has no sample.

## Checks

1. From the repository root, run `./task verify`. Expected: every sample passes and exit code 0.
2. Run the release command above. Expected: `target_commitish` equals `427981f4d5a53da52eaa1f70b75170bd23c2de46`.

## Chapter checklist

draft 2026-12-24
