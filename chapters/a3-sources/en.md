---
chapter: C
title: Sources and References
job: Name the citation address, the guide cards, the upstream files, the release record, and the licences this book cites.
blood_version: 0.0.21
blood_commit: 37743b769c9addf5c6ed0357caede6d6e8979992
toolchain: $BLOOD_HOME
status: drafting
tech_review: "kori/deepseek/deepseek-v4-1-flash, 2026-12-24"
editorial_pass:
samples: []
glossary_added: []
---

# Sources and References

## What this appendix lists

This appendix names the sources that the chapters cite. It lists the citation address, the guide cards, the upstream files, the release record, and the licences. The appendix adds no claim about Blood.

## Citation address

The upstream repository is `anomalyco/blood` at commit `37743b769c9addf5c6ed0357caede6d6e8979992`. The address of a cited file is `https://github.com/anomalyco/blood/blob/37743b769c9addf5c6ed0357caede6d6e8979992/<path>`. [Verified at the pin: release record v0.0.21 target_commitish]

## Guide cards used

The book cites 10 of the 13 guide cards in `docs/guide/topics.tsv` at the pin. It also cites the reserved topics `overview` and `std`, which the pinned binary serves. The cards `concurrency`, `ui`, and `ffi` are not cited.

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

Each topic is in `docs/guide/topics.tsv` at the pin. [Verified at the pin: docs/guide/topics.tsv at 37743b7]

The book also cites the dynamic cards `overview` and `std`. [Verified at the pin: run in this batch, $BLOOD guide list]

## Upstream files cited

The chapters and appendices cite these files at commit `37743b7`:

- `.github/SECURITY.md`: the security policy. [Verified at the pin: .github/SECURITY.md at 37743b7]
- `README.md`: the project description. [Verified at the pin: README.md at 37743b7]
- `compiler/drive/cli.blood`: the CLI version identity. [Verified at the pin: compiler/drive/cli.blood at 37743b7]
- `compiler/emit/stage_ids.blood`: the embedded stage id branches. [Verified at the pin: compiler/emit/stage_ids.blood at 37743b7]
- `docs/guide/bytes.md`: the bytes card. [Verified at the pin: docs/guide/bytes.md at 37743b7]
- `docs/guide/effects.md`: the effects card. [Verified at the pin: docs/guide/effects.md at 37743b7]
- `docs/guide/examples.blood`: the guide examples. [Verified at the pin: docs/guide/examples.blood at 37743b7]
- `docs/guide/language.md`: the language card. [Verified at the pin: docs/guide/language.md at 37743b7]
- `docs/guide/ownership.md`: the ownership card. [Verified at the pin: docs/guide/ownership.md at 37743b7]
- `docs/guide/packages.md`: the packages card. [Verified at the pin: docs/guide/packages.md at 37743b7]
- `docs/guide/style.md`: the style card. [Verified at the pin: docs/guide/style.md at 37743b7]
- `docs/guide/testing.md`: the testing card. [Verified at the pin: docs/guide/testing.md at 37743b7]
- `docs/guide/topics.tsv`: its header names `overview`, `std`, and `list` as reserved topics that `blood guide` serves directly. [Verified at the pin: docs/guide/topics.tsv at 37743b7]
- `docs/guide/traps.md`: the traps card. [Verified at the pin: docs/guide/traps.md at 37743b7]
- `skills/blood/examples/bytes.blood`: the upstream bytes example. [Verified at the pin: skills/blood/examples/bytes.blood at 37743b7]
- `skills/blood/examples/defer.blood`: the upstream defer example. [Verified at the pin: skills/blood/examples/defer.blood at 37743b7]
- `skills/blood/examples/hello.blood`: the upstream hello example. [Verified at the pin: skills/blood/examples/hello.blood at 37743b7]
- `skills/blood/examples/idioms.blood`: the upstream idioms example. [Verified at the pin: skills/blood/examples/idioms.blood at 37743b7]
- `skills/blood/examples/ints.blood`: the upstream integers example. [Verified at the pin: skills/blood/examples/ints.blood at 37743b7]
- `skills/blood/examples/io.blood`: the upstream input and output example. [Verified at the pin: skills/blood/examples/io.blood at 37743b7]
- `skills/blood/examples/memfs.blood`: the upstream memory filesystem example. [Verified at the pin: skills/blood/examples/memfs.blood at 37743b7]
- `skills/blood/examples/par_bytes_tests.blood`: the upstream byte tests example. [Verified at the pin: skills/blood/examples/par_bytes_tests.blood at 37743b7]
- `skills/blood/examples/top3.blood`: the upstream collections example. [Verified at the pin: skills/blood/examples/top3.blood at 37743b7]
- `skills/blood/examples/tour.blood`: the upstream language tour example. [Verified at the pin: skills/blood/examples/tour.blood at 37743b7]
- `tools/install/install.sh`: the installer at the pin. [Verified at the pin: tools/install/install.sh at 37743b7]

The `std` and `overview` guide files are not present at the pin. The pinned binary serves those two topics as `blood guide std` and `blood guide overview`. [Verified at the pin: run in this batch, for topic in std overview; do gh api "repos/anomalyco/blood/contents/docs/guide/$topic.md?ref=37743b769c9addf5c6ed0357caede6d6e8979992" --jq .path; done]

## Release record

The release record for `v0.0.21` names commit `37743b769c9addf5c6ed0357caede6d6e8979992` as its `target_commitish`. [Verified at the pin: release record v0.0.21 target_commitish]

Run:

```sh
gh api repos/anomalyco/blood/releases/tags/v0.0.21 --jq '{target_commitish, published_at, tag_name}'
```

The output is:

```text
{"published_at":"2026-12-23T22:05:32Z","tag_name":"v0.0.21","target_commitish":"37743b769c9addf5c6ed0357caede6d6e8979992"}
```

## Licences

The text of this book uses CC BY-SA 4.0. The samples and tools use MIT. The `LICENSE` and `LICENSE-CODE` files in this repository hold the full licence texts, and this appendix does not copy them. The repository file `docs/DECISIONS.md` (ADR-003) records this choice. Its reason is that `nim-id` and `nimony-id` use the same choice.

## Samples

This appendix has no sample.

## Checks

1. From the repository root, run `./task verify`. Expected: every sample passes and exit code 0.
2. Run the release command above. Expected: `target_commitish` equals `37743b769c9addf5c6ed0357caede6d6e8979992`.

## Chapter checklist

draft 2026-12-24
