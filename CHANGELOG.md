# Changelog

All notable changes to *Blood: A Pinned Guide* are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html). `VERSION` is the single source of the version.

## [Unreleased]

## [0.2.0] - 2026-12-28

### Added

- Errata rows for the 0.1.0 text in `ERRATA.md`: the version output, a closure rule, a cited upstream file, two refusal texts, and the toolchain download rule.
- Glossary entries for every term that the chapters list (appendix A4).

### Changed

- The pin moves to Blood `v0.0.25`, commit `427981f4d5a53da52eaa1f70b75170bd23c2de46`. ADR-014 records the decision.
- Chapters 1 to 20 and appendices A1 to A4 are checked again against the new pin, in English and Indonesian.
- Sample 02 prints `hello from Blood 0.0.25`. The other samples keep their output.
- The version output in chapters 1 and 2 follows the 0.0.25 binary, which prints no build hash.
- Chapter 9 says that a closure that captures nothing can be stored as `fn(T) -> R`.
- Chapter 18 says that `blood` asks before it downloads a missing toolchain.
- Chapters 18 and 20 quote the 0.0.25 refusal text for `--read-only-store`.
- `docs/toolchain-notes.md` describes `v0.0.25`.
- Edition 0.1.0 (tag `v0.1.0`) stays as shipped. Its breaks are listed in `ERRATA.md`.

## [0.1.0] - 2026-12-24

### Added

- The book in two editions (English and Indonesian).
- Chapters 1 to 20 and appendices A1 to A4.
- The sample verifier.
- The PDF build.
- The static deploy files.

### Changed

- The site uses the same design file, skip link, and footer as the sibling book sites.
- The PDF uses the same print layout, with the version and the commit pin on the cover.
- The PDF files are named `Blood-A-Pinned-Guide.pdf`.
- The preface lists the author, the version, the source, and the issue tracker.
- Appendix A3 no longer refers to sibling repositories.
