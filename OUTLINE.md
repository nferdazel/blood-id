# Blood: A Pinned Guide, outline

- Pin: blood 0.0.25 @ commit 427981f4d5a53da52eaa1f70b75170bd23c2de46 (release v0.0.25). Edition 0.1.0 used 0.0.21 (ADR-014).
- Sample runner: samples run through `blood run FILE.blood` via `tools/verify-samples.sh` at `$BLOOD_HOME` (default `~/.blood`)
- Language policy: one id/en pair per chapter. `en` is the manuscript of record and `id` is the mirror. The `id.md` heading is the Indonesian title. The `title:` frontmatter stays English in both files.
- Reader: an experienced programmer who has never used Blood. This is not a learn-to-program book.

# Blood Book Outline: phase 2 plan

## A. Status and scope

**Status:** adopted into the repository on 2026-12-24 as the phase 2 plan. The owner defaults in section E apply, except E4, which stays open.

**What this outline covers:** the chapter sequence for the whole book at pin `v0.0.25`, commit `427981f`. Edition 0.1.0 at `v0.0.21` stays as shipped (ADR-014). Chapters 1 and 2 keep the 0.1.0 structure. It proposes chapters 3 to 20 and four appendices.

**What it does not cover:**

- Releases after `v0.0.25`.
- Compiler internals.
- Five topics that the pinned guide covers but that this book defers (see section D): concurrency, native and terminal UI, FFI and WebAssembly, performance tooling, and `pkg/verify`.
- Blood's first-party packages (`csv`, `http`, `regex`, and the rest). Using one needs `blood pkg add`, which fetches over the network.
- Any claim that rests only on the README or the website.

**Pattern copied:** `<sibling repo>/OUTLINE.md` (job, prerequisites, status, proof gate, appendices under `chapters/aN-slug/`), `<sibling repo>/CHAPTER_TEMPLATE.md` (six sections, frontmatter, definition of done), and the bilingual pair from the sibling book repositories. One change: the frontmatter keys are `blood_version` and `blood_commit`, as chapters 1 and 2 already use.

**Ordering rule:** a chapter uses only concepts from the chapters listed as its prerequisites.

**Evidence rule used below:** the 13 guide cards in the binary match `docs/guide/*.md` at commit `37743b7` byte for byte. The one exception is `packages`, where the binary inlines `pkg/README.md` in place of an `<!-- include: pkg/README.md -->` line. `docs/guide/README.md` at the pin documents that include. So a guide card counts as pinned source. No chapter sample below has been run yet. Every chapter stays `planned` until its sample passes `./task verify`.

## B and C. Proposed chapters

Each entry gives: slug, English title, Indonesian title, job, prerequisites, planned samples, evidence, provenance label, and a proof gate where the core job is a refusal, a trap, or a mode the verifier cannot run today.

"Verified at the pin (source)" means a guide card or a file at `37743b7` shows the behavior. It does not mean we ran it. The sample run is still required before freeze.

### Part I: Orientation (exists, unchanged)

#### Chapter 1: What Blood Is
- **Slug:** `01-what-blood-is`
- **Indonesian title:** Apa Itu Blood
- **Job:** Explain what Blood is, what the pin means, and what this book does not cover.
- **Prerequisites:** none
- **Samples:** none
- **Evidence:** `README.md:14`, `README.md:17` at `37743b7`; release record `v0.0.21`.
- **Status:** planned. Chapter 1 has no sample, so its status is not drafting (PHASE2-RULES.md, section "Frontmatter"). See question E4 for the hash section.

#### Chapter 2: The Pinned Toolchain
- **Slug:** `02-pinned-toolchain`
- **Indonesian title:** Toolchain yang Disematkan
- **Job:** Install the pinned Blood toolchain, and show how `./task verify` proves the samples.
- **Prerequisites:** 1
- **Samples:** `samples/02-pinned-toolchain/hello.blood` (passes, phase 1 report)
- **Status:** drafting (draft 2026-12-24). Unchanged.

### Part II: The Core Language

#### Chapter 3: Files, Namespaces, and Names
- **Slug:** `03-files-namespaces-names`
- **Indonesian title:** Berkas, Namespace, dan Nama
- **Job:** Place code in a `namespace`, reach other items by dot path without imports, and declare mutable `let` bindings.
- **Prerequisites:** 2
- **Samples:** `samples/03-files-namespaces-names/names.blood`
- **Evidence:** `blood guide language` (first paragraph, "Definitions & visibility", `let` is mutable); `blood guide naming` (casing); `blood guide style` (visibility); `blood guide traps` ("No imports", `//` and `///` only, `syntax_error` for `/* */`).
- **Label:** Verified at the pin (source).
- **Open:** the guide disagrees on default visibility (risk F-D2). The chapter teaches "mark exports `pub`" as the style rule only, until a sample settles what a bare item does.

#### Chapter 4: Numbers and Checked Arithmetic
- **Slug:** `04-numbers-checked-arithmetic`
- **Indonesian title:** Angka dan Aritmetika Terperiksa
- **Job:** Use the integer and float types, give literals a type, and know that `+ - *` trap on overflow while conversions wrap.
- **Prerequisites:** 3
- **Samples:** `samples/04-numbers-checked-arithmetic/numbers.blood`
- **Evidence:** `blood guide language` (type list, no `as`, `x.to_u64()`); `blood guide traps` (`untyped_literal`, "Runtime traps", "Integer conversions never trap"); `blood guide perf` (`@overflow(wrap)`, release builds keep overflow checks); `skills/blood/examples/ints.blood` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Proof gate:** the trap half cannot be a passing sample. The verifier passes exit 0 only, and the traps card says a built program exits 101 on a trap. The sample shows wrapping conversion and `@overflow(wrap)`. The trap is taught from the traps card until the verifier can expect a non-zero exit.

#### Chapter 5: Strings and Interpolation
- **Slug:** `05-strings-interpolation`
- **Indonesian title:** String dan Interpolasi
- **Job:** Build `str` values with `"$name"` and `"${expr}"`, append with `push`, and call the everyday `str` methods.
- **Prerequisites:** 4
- **Samples:** `samples/05-strings-interpolation/strings.blood`
- **Evidence:** `blood guide language` ("Strings" bullet: interpolation, `$$`, raw `r#".."#`, no `+`); `blood guide std` (`str` and `std.text` signatures); `blood guide traps` ("No `String`/`Substring`").
- **Label:** Verified at the pin (source).
- **Note:** slicing `s[a..b]` is a view. It waits for chapter 11.

#### Chapter 6: Branches and Loops as Expressions
- **Slug:** `06-branches-loops`
- **Indonesian title:** Percabangan dan Perulangan sebagai Ekspresi
- **Job:** Use `if` and `match` as expressions, iterate with `for` over ranges, and carry loop state through `loop (..)` with `continue(..)` and `break value`.
- **Prerequisites:** 4
- **Samples:** `samples/06-branches-loops/loops.blood`
- **Evidence:** `blood guide language` ("Loops"); `docs/guide/examples.blood` namespace `docs.guide.language` at `37743b7`; `blood guide traps` (`loop_arity_mismatch`, "No guaranteed tail calls").
- **Label:** Verified at the pin (source).
- **Note:** `for x in mut xs` and `for x in move xs` wait for chapter 10.

#### Chapter 7: Structs, Enums, and Derives
- **Slug:** `07-structs-enums-derives`
- **Indonesian title:** Struct, Enum, dan Derive
- **Job:** Model data with structs that carry field defaults and enums that carry payloads, and get `Copy` and `Eq` from `@derive`.
- **Prerequisites:** 6
- **Samples:** `samples/07-structs-enums-derives/shapes.blood`
- **Evidence:** `blood guide language` ("Types & ownership" struct and enum bullets, refined `type ... where`); `blood guide overview` (the `Point`/`Shape` package); `blood guide style` ("Which states are possible?"); `skills/blood/examples/tour.blood` at `37743b7`.
- **Label:** Verified at the pin (source).

#### Chapter 8: Pattern Matching
- **Slug:** `08-pattern-matching`
- **Indonesian title:** Pencocokan Pola
- **Job:** Take values apart with exhaustive `match`, `if x is`, and `let ... else`, and know which patterns do not exist.
- **Prerequisites:** 7
- **Samples:** `samples/08-pattern-matching/matching.blood`
- **Evidence:** `blood guide language` ("Pattern matching": exhaustive, no range or slice patterns, guards only read).
- **Label:** Verified at the pin (source).
- **Proof gate:** "`match` is exhaustive" is a refusal. The refusal text is not in the guide. Record the exact diagnostic from a `blood check` run before the chapter quotes it.

#### Chapter 9: Functions, Methods, and Closures
- **Slug:** `09-functions-methods-closures`
- **Indonesian title:** Fungsi, Method, dan Closure
- **Job:** Define functions with tail returns, write `T.f` methods, pass inline closures, and state `requires`/`ensures` as runtime checks.
- **Prerequisites:** 8
- **Samples:** `samples/09-functions-methods-closures/functions.blood`
- **Evidence:** `blood guide language` ("Functions, failures, closures", method rule); `blood guide traps` (second-class closures cannot name failures); `.github/SECURITY.md:31` at `37743b7` (contracts are checked while the program runs, not proofs).
- **Label:** Verified at the pin (source).
- **Open:** two spellings of a function type (risk F-D3).

### Part III: Ownership and Failure

#### Chapter 10: Borrow, mut, and move
- **Slug:** `10-borrow-mut-move`
- **Indonesian title:** Pinjam, mut, dan move
- **Job:** Read a parameter as a borrow, mark `mut` and `move` at the definition and the call site, and copy only with `.clone()`.
- **Prerequisites:** 9
- **Samples:** `samples/10-borrow-mut-move/ownership.blood`
- **Evidence:** `blood guide ownership` ("Call sites", "Rules (refusal)" 1 to 8, "Clone ladder"); `blood guide overview` (law 1); `.github/SECURITY.md:28` at `37743b7` (the checker "still accepts some unsafe programs").
- **Label:** Verified at the pin (source) for the rules. The memory-safety promise in `README.md` is stated by the project, and SECURITY.md qualifies it. The chapter must not teach "the compiler guarantees memory safety".
- **Proof gate:** the refusal codes (`use_after_move`, `live_view`, `moved_read_param`, `cannot_mutate_immutable_borrow`) need a negative run with `blood check`. The verifier has no negative mode. The gate closes when the owner picks a negative-sample method and each quoted code is recorded from a run.

#### Chapter 11: Views and Slices
- **Slug:** `11-views-slices`
- **Indonesian title:** View dan Slice
- **Job:** Borrow part of a value with `s[a..b]` and `view T`, keep the lender alive, and turn a view into an owner with `.to_owned()` or `.clone()`.
- **Prerequisites:** 10
- **Samples:** `samples/11-views-slices/views.blood`
- **Evidence:** `blood guide ownership` (opening paragraph, "Words", rules 9, 11, 12, 14); `blood guide bytes` ("Views and slices"); `blood guide std` (`s[a..b]->view str` traps `utf8_boundary`).
- **Label:** Verified at the pin (source).
- **Proof gate:** `view_escapes` is a refusal. Same negative-sample condition as chapter 10.

#### Chapter 12: Linear Values and defer
- **Slug:** `12-linear-defer`
- **Indonesian title:** Nilai Linear dan defer
- **Job:** Consume a `linear` value exactly once, and release resources on every exit with `defer` and on failure with `errdefer`.
- **Prerequisites:** 11
- **Samples:** `samples/12-linear-defer/cleanup.blood`
- **Evidence:** `blood guide ownership` ("Linear types"); `blood guide effects` ("defer and errdefer"); `skills/blood/examples/defer.blood` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Proof gate:** `linear_not_consumed` and `jump_out_of_defer` are refusals (negative-sample condition). The upstream `defer.blood` proves its claims through `test` blocks, which the verifier does not run. The book sample must prove LIFO order from `main` output.

#### Chapter 13: Failures as Values
- **Slug:** `13-failures-as-values`
- **Indonesian title:** Kegagalan sebagai Nilai
- **Job:** Declare failures with `fails`, raise them with `fail`, and handle them with `?`, `??`, and `try`/`catch`.
- **Prerequisites:** 9
- **Samples:** `samples/13-failures-as-values/failures.blood`
- **Evidence:** `blood guide effects` ("Failures, `?`, `??`, try/catch", the `TooBig` listing); `docs/guide/examples.blood` namespace `docs.guide.effects` at `37743b7`; `blood guide std` (`Option` and `Result`).
- **Label:** Verified at the pin (source).
- **Proof gate:** the effects card says an uncaught failure prints `blood failure:` and exits 1. That cannot be a passing sample. The sample catches every failure and exits 0.

#### Chapter 14: Services and provide
- **Slug:** `14-services-provide`
- **Indonesian title:** Service dan provide
- **Job:** Declare the services a function uses with `needs`, and wire them at the root with `provide`.
- **Prerequisites:** 13
- **Samples:** `samples/14-services-provide/services.blood`
- **Evidence:** `blood guide effects` ("Signatures", "Services and provide", diagnostic code table); `blood guide overview` (law 4); `skills/blood/examples/memfs.blood` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Proof gate:** `service_wiring` and `missing_provider` are refusals (negative-sample condition). The sample uses `provide { std.sys.Clock.Fixed }` from `main`, so it needs no host access.
- **Open:** whether `main` may `provide` a test layer such as `std.sys.Clock.Fixed`. The effects card says roots include `main`. No pinned example does it from `main`.

### Part IV: Programs

#### Chapter 15: Collections: Vec, Map, and Set
- **Slug:** `15-collections`
- **Indonesian title:** Koleksi: Vec, Map, dan Set
- **Job:** Store values in `Vec`, `Map`, and `Set`, read them with `get_view` rather than cloning `get`, and iterate without `.iter()`.
- **Prerequisites:** 11, 13
- **Samples:** `samples/15-collections/collections.blood`
- **Evidence:** `blood guide std` (`std.Vec`, `std.Map`, `std.Set`, insertion order); `blood guide traps` ("Clone and ownership traps", "No `Map.iter()` or `Vec.iter()`", `std.SecureMap`); `blood guide style` (comprehension); `skills/blood/examples/top3.blood` at `37743b7`.
- **Label:** Verified at the pin (source).

#### Chapter 16: Bytes and UTF-8
- **Slug:** `16-bytes-utf8`
- **Indonesian title:** Byte dan UTF-8
- **Job:** Work with `[u8]`, `Vec<u8>`, and `std.bytes.Bytes`, and cross into `str` only through UTF-8 validation.
- **Prerequisites:** 11, 13
- **Samples:** `samples/16-bytes-utf8/bytes.blood`
- **Evidence:** `blood guide bytes` (all sections except "Raw I/O"); `blood guide std` (`std.bytes.Bytes`); `skills/blood/examples/par_bytes_tests.blood` and `byte_keys.blood` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Note:** `std.os.filter` and raw I/O need `std.os.Libc`. Upstream `bytes.blood` says that needs `ffi: Ffi {}` in a package. The chapter leaves raw I/O out.

#### Chapter 17: Files, Standard Input, and Exit Codes
- **Slug:** `17-files-stdin-exit`
- **Indonesian title:** Berkas, Input Standar, dan Kode Keluar
- **Job:** Read and write files through `std.sys.Fs`, read arguments and environment, and return an exit status from `main`.
- **Prerequisites:** 14, 16
- **Samples:** `samples/17-files-stdin-exit/files.blood`
- **Evidence:** `blood guide std` (`std.sys.Fs`, `Stdio`, `Env`, `std.os.args`); `blood guide effects` (`main` returns `()` or `u8`); `blood guide overview` ("CLI" line); `skills/blood/examples/io.blood` and `top3.blood` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Proof gate:** three verifier limits. A non-zero exit fails the verifier. A stdin read can block, because the verifier does not redirect stdin. A real file write would leave files behind. The sample uses `provide { std.sys.MemFs }`, reads no stdin, and returns 0. The non-zero exit is taught from the card until the verifier can expect it.

#### Chapter 18: Packages and the Project Commands
- **Slug:** `18-packages-project-commands`
- **Indonesian title:** Paket dan Perintah Proyek
- **Job:** Create a package with `blood new`, read `package.blood`, and run `blood check`, `blood build`, and `blood run` on it.
- **Prerequisites:** 17
- **Samples:** `samples/18-packages-project-commands/demo/package.blood`, `samples/18-packages-project-commands/demo/src/demo.blood` (layout from `blood guide overview`)
- **Evidence:** `blood guide packages` ("Manifest", "Workspace and tests", "Compiler version"); `blood guide overview` (minimal package); `blood new -h`, `blood check -h`, `blood build -h`, `blood run -h`; `blood guide traps` (`check`/`test`/`build` exit 2 outside a project, `no_project`).
- **Label:** Verified at the pin (source).
- **Proof gate:** the verifier runs files at depth 2 only (`find -mindepth 2 -maxdepth 2`). A package directory at depth 3 is skipped with no warning. The chapter cannot freeze until the verifier gains a package mode. That is a tooling task for the owner to approve.
- **Out of the chapter:** `deps`, `blood pkg add`, and `caps`/`grants` in practice. They fetch over the network. The manifest fields are described from the card only.

#### Chapter 19: Tests and Test Layers
- **Slug:** `19-tests-test-layers`
- **Indonesian title:** Test dan Lapisan Test
- **Job:** Write `test` blocks with `assert`, replace host services with test layers such as `std.sys.MemFs`, and run them with `blood test`.
- **Prerequisites:** 14, 18
- **Samples:** `samples/19-tests-test-layers/demo/package.blood`, `samples/19-tests-test-layers/demo/src/demo.blood`, `samples/19-tests-test-layers/demo/src/demo_tests.blood`
- **Evidence:** `blood guide testing` ("Tests and assertions", "Test layers", flag table); `blood test -h`; `blood guide packages` (test file names and batches); `skills/blood/examples/memfs.blood` and `hello.blood` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Proof gate:** the verifier calls `blood run`, never `blood test`. The traps card says `test` exits 2 outside a project. Same package-mode condition as chapter 18, plus a `blood test` step. "No matching test exits `2`" needs its own run.
- **Out of the chapter:** `--seeds`, `--fuzz`, `--engine vm`, and `pkg/verify` (see D).

#### Chapter 20: Traps and Current Gaps
- **Slug:** `20-traps-current-gaps`
- **Indonesian title:** Jebakan dan Celah Saat Ini
- **Job:** Recognize the common refusal codes and runtime traps, and name what Blood does not have at this pin.
- **Prerequisites:** 10, 13, 18
- **Samples:** `samples/20-traps-current-gaps/gaps.blood` (shows the accepted replacements only)
- **Evidence:** `blood guide traps` (all sections); `blood guide effects` (diagnostic codes, `blood --json check`); `.github/SECURITY.md:25-35` at `37743b7`.
- **Label:** Verified at the pin (source).
- **Proof gate:** every refusal or trap that the chapter quotes needs a recorded run (negative-sample condition). Until then the chapter quotes codes, not full messages.

### Back matter

The appendices live under `chapters/aN-slug/` with an `en.md`/`id.md` pair. `_quarto.yml` lists them under `book.appendices`, so the PDF letters them A to D. Each one is assembled from chapters 1 to 20 only and adds no claim.

- **Appendix A: Sample Verification Record** (`a1-sample-verification-record`, Indonesian: Catatan Verifikasi Sample). The exact command, pin, and `./task verify` output, and the chapter-to-sample map. States that the gate proves one program per chapter, not every listing.
- **Appendix B: Errata Index** (`a2-errata-index`, Indonesian: Indeks Errata). A pointer to an `ERRATA.md`. The repository has no `ERRATA.md` yet. Creating it is a later task.
- **Appendix C: Sources and References** (`a3-sources`, Indonesian: Sumber dan Referensi). The citation address at `37743b7`, the guide cards, the upstream files cited, the release record, and the licences.
- **Appendix D: Glossary** (`a4-glossary`, Indonesian: Glosarium). Terms with a special meaning (view, holder, origin, linear, service, layer, provide, trap, refusal). Mirrors a `GLOSSARY.md`, which does not exist yet.

Not proposed: a delta table like Appendix A of the sibling book repositories. Blood has no predecessor language that this book assumes.

## D. Dropped and deferred topics

**Count:** 20 chapters (2 existing, 18 new) and 4 appendices. ADR-009 records this count.

**Why 20 and not the 24 in ADR-005:** the guide has 13 topic cards. This outline maps 8 of them into chapters (`language`, `ownership`, `effects`, `bytes`, `packages`, `testing`, `traps`, plus `std`). It folds `style` and `naming` into chapters 3, 7, and 15 and the glossary, because they are conventions, not a reader job. It defers 4 cards (`concurrency`, `ui`, `ffi`, `perf`). Every remaining chapter maps to a named card section or a pinned example. A chapter that needed padding was cut.

| Topic | Decision | Reason |
| --- | --- | --- |
| Concurrency (`std.tasks`, channels, Mutex, atomics) | Deferred | The card exists, and `skills/blood/examples/concurrency.blood` exists. Both prove their claims with `test` blocks under `std.tasks.Tasks.Deterministic`, which the verifier does not run. "Tasks can race, run in parallel" is stated by the project (`README.md`). Must not enter the draft queue until a `main` sample with `std.tasks.PoolTasks` passes. See E3. |
| Native and terminal UI (`pkg/ui`, `pkg/tui`) | Dropped at this pin | Needs `Dep { name: "ui", source: .Blood, allow_ffi: true }`, a network fetch, and a window. The verifier cannot run it headless. See E3. |
| FFI, C ABI, WebAssembly | Deferred | Needs an `ffi: Ffi { ... }` manifest, package mode, and a C toolchain. WebAssembly needs `wasm-ld` (`README.md`). "Small WebAssembly" is stated by the project. See E3. |
| Performance (`blood profile`, `blood bench`, `@budget`, SIMD) | Deferred | Timing claims are machine-dependent and cannot be checked by an exit code. `@overflow(wrap)` moves into chapter 4. |
| `pkg/verify` (property tests, model checking) | Deferred | It is a `.Blood` package (`test_deps`), so it needs a fetch. The README features are stated by the project. |
| User-defined traits and `impl` | Deferred | The language card gives one paragraph. No pinned example in `skills/blood/examples/` declares a `trait` or an `impl`. Generic functions with bounds (`tour.blood:53`) can appear inside chapter 9 as one section, if a sample passes. |
| `@derive(cli.Command)`, `std.json` | Deferred | One example each. They depend on `cli` and `std.json` surface that the guide lists only as signatures. |
| Arenas (`std.mem.Arena`) | Deferred | Mentioned in ownership rule 10 and `idioms.blood`. Not enough card text to carry a chapter. |
| Incremental checks speed | Dropped | Stated by the project (`README.md`: "about 0.2 seconds"). Not a reader job. |

**Rule for every deferred row:** it enters the draft queue only after a sample that proves its core job passes at the pin. No deferred topic is promised as "coming later" in chapter text.

## E. Open questions for the owner

### E1. Indonesian subtitle and edition title

- **Option A:** keep the main title `Blood: A Pinned Guide` in both editions. Indonesian subtitle: "Belajar bahasanya pada satu rilis yang tetap". This matches `DESIGN.md:45` and the rule in the sibling book repositories.
- **Option B:** an Indonesian edition title, for example "Blood: Panduan Berpin", with a subtitle "Belajar Blood pada satu rilis yang tetap". This needs a change to `DESIGN.md:45`.
- **Option C:** keep the main title. Use the subtitle "Belajar Blood pada rilis v0.0.21". It names the pin, and it goes stale on a pin change.
- **Recommendation:** A. It needs no design change and keeps the series rule.
- **Status:** applied, option A.

### E2. Cover device

- **Option A:** the device from the sibling book repositories with this book's commit: one hairline per character of `37743b769c9addf5c6ed0357caede6d6e8979992`, with the seventh tick taller in the accent color and `37743b7` beneath. The device means "the pin", and the ticks differ because the commit differs.
- **Option B:** a release device: the version string `0.0.21` set in the title serif, with one accent hairline under it. It names the release, which is what the book pins.
- **Option C:** no device. Type and palette only, as `DESIGN.md` says today.
- **Recommendation:** A. It reuses a proven layout, and `DESIGN.md` asks for a device. B is the alternative if the owner wants the two covers to look different at a glance.
- **Status:** default option A. Applied in phase 4, the PDF step.

### E3. ui, ffi, and concurrency at this pin

- **Option A:** all three out of this edition. List them in chapter 1 under "What this book leaves out".
- **Option B:** ui and ffi out. Concurrency becomes a gated chapter 21 ("Scoped Tasks"), limited to `scope`, `fork`, `all`, and `race` with a `main` sample under `provide { std.tasks.PoolTasks }`. It makes no claim of parallel speed.
- **Option C:** all three in, each gated.
- **Recommendation:** A now, with B as the first candidate after the verifier supports package mode. ui needs a window and a fetch. ffi needs a C toolchain and package mode.
- **Status:** applied, option A.

### E4. The build hash `#6a1e4800`

New evidence from the pinned source. `compiler/drive/cli.blood:699-722` at `37743b7` renders the version line as `blood <version> (<short image hash>, store vintage <short hash>)`. The comment says "the image hash names this build". `compiler/emit/stage_ids.blood:472-499` computes that identity from embedded stage hashes or from a BLAKE3 digest of the stabilized executable. So the first field is a build identity, not a git commit. That explains the HTTP 422.

- **Option A:** close the question. Rewrite the chapter 1 section and the ADR-001 note: the hash names the binary build (verified at the pin, source). The release SHA-256 check stays the proof that the archive matches the release.
- **Option B:** as A, and also record the full identity with `blood --json --version`. Note: the source says the identity is "kept in the machine-wide cache", so this command may write outside `/tmp`. This draft did not run it.
- **Option C:** keep it open until upstream confirms in writing.
- **Recommendation:** A. It needs an owner-approved edit to ADR-001 and chapter 1. Which branch produced `6a1e4800` (embedded stage hashes or image digest) stays open.
- **Status:** Closed by owner approval. Answer in ADR-001 and chapter 1. The branch that produced the identity is still open.

## F. Risks

### F-V. Claims not verified by a run

No chapter sample for chapters 3 to 20 has been run. Every label above is "Verified at the pin (source)" only. In addition:

1. **Verifier modes (chapters 4, 8, 10, 11, 12, 13, 14, 17, 18, 19, 20).** `tools/verify-samples.sh` passes on exit 0 only, runs `blood run` only, finds files at depth 2 only, and does not redirect stdin. Refusals, traps, non-zero exits, packages, and `test` blocks cannot be proven today. Open: the method for negative samples and package samples.
2. **`blood run` on a file with a `test` block.** Open. Phase 1 removed the upstream `test` block from `hello.blood`. Nobody checked whether `blood run` accepts a file that keeps one.
3. **Refusal message text.** The guide gives codes such as `use_after_move`. It does not give the full message. Open until a run records it.
4. **`main` providing a test layer** (chapters 14, 17). Open.
5. **Exit 101 on a trap, exit 1 on an uncaught failure** (`blood guide traps`, `blood guide effects`). Not run. Open.
6. **Ownership checker gaps.** `.github/SECURITY.md:28` says the checker "still accepts some unsafe programs". Which programs is open. The book cannot teach any ownership rule as complete.
7. **`blood check FILE.blood` outside a package.** The traps card says `check` exits 2 outside a project. Whether a file path changes that is open.
8. **Upstream CI compiles the guide code.** `docs/guide/examples.blood:1-3` says "CI compiles it". That is stated by the project. We did not run it.

### F-D. Places where guide texts or source disagree

1. **F-D1 Semicolons.** `blood guide language` says "omit `;`". `blood guide overview` prints `namespace app;`, and the effects card uses `let _ = checked(200)?; 0`. Open: whether `;` is optional or an error after `namespace`.
2. **F-D2 Default visibility.** `blood guide language` says "`pub` exports an item or field". `blood guide style` says "Bare items are public today". Open.
3. **F-D3 Function type syntax.** `blood guide language` writes function types as `A -> B` and `(A, B) -> R`. `skills/blood/examples/idioms.blood:87` writes `fn(T) -> u64`, and `blood guide ffi` writes `fn(A) -> R`. Open: whether both spellings are accepted in a parameter.
4. **F-D4 Struct field separators.** The language card writes `{ sku: str, qty: u64 = 1 }` on one line. `idioms.blood` uses one field per line with no comma. `skills/blood/examples/cli/main.blood` uses one field per line with a trailing comma. Possibly all accepted. Open.
5. **F-D5 Memory safety.** `README.md` lists "Memory safety" as a feature. `.github/SECURITY.md:28` says the checker accepts some unsafe programs. The book cites both and teaches no guarantee.
6. **F-D6 `packages` card.** The binary card differs from `docs/guide/packages.md` at the pin by 135 diff lines. Cause: the include line. `docs/guide/README.md` documents it. Not a content disagreement.

### F-P. Process risks

- Phases 1 and 2 ran `blood --version`. The source says the identity is "kept in the machine-wide cache" (`compiler/emit/stage_ids.blood` at 37743b7). The cache path is open.
- The outline count (20) differs from ADR-005 ("24 bab penuh"). The owner must accept the new count, or the ADR stays as written.

## G. Files read and commands run

### Files read

- `AGENTS.md`
- `docs/DECISIONS.md`
- `docs/phase1-report.md`
- `OUTLINE.md`
- `DESIGN.md`
- `chapters/01-what-blood-is/en.md`
- `chapters/02-pinned-toolchain/en.md`
- `docs/toolchain-notes.md`
- `tools/verify-samples.sh`
- `_quarto.yml` (first 40 lines)
- `VERSION`
- `<sibling repo>/OUTLINE.md`
- `<sibling repo>/CHAPTER_TEMPLATE.md`
- `<sibling repo>/DEVIATIONS.md`
- `<sibling repo>/DESIGN.md` (lines 1 to 20, and a grep for "cover")
- `<sibling repo>/_quarto.yml`, `<sibling repo>/index.id.qmd` (grep for "title")
- `<sibling repo>/README.md`
- Upstream at `37743b7`, saved under `/tmp/blood-src/`: `README.md`, `.github/SECURITY.md`, `docs/guide/{README.md,topics.tsv,examples.blood,language.md,ownership.md,effects.md,bytes.md,packages.md,concurrency.md,testing.md,ui.md,perf.md,ffi.md,style.md,naming.md,traps.md}`, `skills/blood/examples/{byte_keys,bytes,concurrency,defer,filter,hello,idioms,ints,io,memfs,par_bytes_tests,smoke,top3,tour}.blood`, `skills/blood/examples/cli/main.blood`, `compiler/drive/cli.blood`, `compiler/emit/stage_ids.blood`.

### Commands run (exact)

```sh
cd <repo root> && cat AGENTS.md docs/DECISIONS.md docs/phase1-report.md; ls -R . | head -80
cd <projects dir> && cat blood-id/OUTLINE.md blood-id/DESIGN.md; echo ======; cat <sibling repo>/OUTLINE.md; echo =====; cat <sibling repo>/CHAPTER_TEMPLATE.md; echo ====; cat <sibling repo>/DEVIATIONS.md
cd <projects dir> && cat <sibling repo>/README.md; echo ====; ls <sibling repo>; ls <sibling repo>/chapters; cat blood-id/chapters/01-what-blood-is/en.md blood-id/chapters/02-pinned-toolchain/en.md; cat blood-id/docs/toolchain-notes.md; ls blood-id/docs/tasks
B=~/.blood/bin/blood; $B --version; echo; $B --help; echo; $B guide list; echo ===; $B guide language
B=~/.blood/bin/blood; for t in overview std ownership effects bytes; do echo "=================== $t"; $B guide $t; done
B=~/.blood/bin/blood; for t in packages concurrency testing traps; do echo "=================== $t"; $B guide $t; done
B=~/.blood/bin/blood; for t in ui perf ffi style naming; do echo "=================== $t"; $B guide $t; done
B=~/.blood/bin/blood; for v in new check test build run lint show map; do echo "=========== $v -h"; $B $v -h 2>&1; echo "exit=$?"; done
R=37743b769c9addf5c6ed0357caede6d6e8979992; for p in skills/blood/examples docs/guide docs; do echo "=== $p"; gh api "repos/anomalyco/blood/contents/$p?ref=$R" --jq '.[] | "\(.type) \(.name) \(.size)"'; done
R=37743b769c9addf5c6ed0357caede6d6e8979992; mkdir -p /tmp/blood-src/guide /tmp/blood-src/examples /tmp/blood-bin-guide; cd /tmp/blood-src; for f in README.md topics.tsv examples.blood language.md ownership.md effects.md bytes.md packages.md concurrency.md testing.md ui.md perf.md ffi.md style.md naming.md traps.md; do gh api "repos/anomalyco/blood/contents/docs/guide/$f?ref=$R" --jq .content | base64 -d > guide/$f; done; for f in byte_keys bytes concurrency defer filter hello idioms ints io memfs par_bytes_tests smoke top3 tour; do gh api "repos/anomalyco/blood/contents/skills/blood/examples/$f.blood?ref=$R" --jq .content | base64 -d > examples/$f.blood; done; gh api "repos/anomalyco/blood/contents/skills/blood/examples/cli?ref=$R" --jq '.[] | "\(.type) \(.name)"'; gh api "repos/anomalyco/blood/contents/README.md?ref=$R" --jq .content | base64 -d > README.md; for t in language ownership effects bytes packages concurrency testing ui perf ffi style naming traps; do ~/.blood/bin/blood guide $t > /tmp/blood-bin-guide/$t.txt; diff -q <(cat guide/$t.md) /tmp/blood-bin-guide/$t.txt >/dev/null && echo "$t SAME" || echo "$t DIFF $(diff guide/$t.md /tmp/blood-bin-guide/$t.txt | grep -c '^[<>]')"; done
cd /tmp/blood-src; diff guide/packages.md /tmp/blood-bin-guide/packages.txt | head -20; echo; cat guide/README.md guide/topics.tsv; echo; sed -n 1,60p README.md
R=37743b769c9addf5c6ed0357caede6d6e8979992; cd /tmp/blood-src; gh api "repos/anomalyco/blood/contents/.github/SECURITY.md?ref=$R" --jq .content | base64 -d > SECURITY.md; grep -n -A25 -i "what blood does" SECURITY.md | head -50; echo ====; for f in examples/*.blood; do echo "--- $f"; head -8 $f; done
R=37743b769c9addf5c6ed0357caede6d6e8979992; cd /tmp/blood-src; gh api "repos/anomalyco/blood/contents/skills/blood/examples/cli/main.blood?ref=$R" --jq .content | base64 -d > examples/cli_main.blood; head -15 examples/cli_main.blood; echo ===; gh api "repos/anomalyco/blood/contents/examples?ref=$R" --jq '.[] | "\(.type) \(.name)"' | head -40; echo ===; grep -n "namespace" examples/*.blood guide/examples.blood | head -40; echo; grep -n '^test\|^pub fn main\|^fn main' examples/*.blood | head -60
cd /tmp/blood-src; grep -n '^\s*\(pub \)\?\(trait\|impl\)\b\|fn [a-z_]*<' examples/*.blood guide/examples.blood | head; echo ===; sed -n 19,60p examples/concurrency.blood; echo ===; sed -n 1,40p guide/examples.blood
cd <repo root>; cat tools/verify-samples.sh; cat _quarto.yml | head -40; ls <sibling repo>/samples | head; cat VERSION
cd <sibling repo>; grep -n -i "cover" DESIGN.md | head; grep -n "subtitle\|title" _quarto.yml index.id.qmd | head; gh api -X GET search/code -f q='"store vintage" repo:anomalyco/blood' --jq '.items[] | .path' 2>&1 | head
cd <sibling repo>; sed -n 1,20p DESIGN.md; R=37743b769c9addf5c6ed0357caede6d6e8979992; gh api "repos/anomalyco/blood/contents/compiler/drive/cli.blood?ref=$R" --jq .content | base64 -d > /tmp/blood-src/cli.blood; grep -n -i "vintage\|build_hash\|version_line\|0\.0\.\|#\$\|\"#" /tmp/blood-src/cli.blood | head -20
sed -n 690,725p /tmp/blood-src/cli.blood
gh api -X GET search/code -f q='resolve_binary_identity_cached repo:anomalyco/blood' --jq '.items[] | .path' 2>&1 | head -5
R=37743b769c9addf5c6ed0357caede6d6e8979992; gh api "repos/anomalyco/blood/contents/compiler/emit/stage_ids.blood?ref=$R" --jq .content | base64 -d > /tmp/blood-src/stage_ids.blood; grep -n -B3 -A25 "fn resolve_binary_identity_cached\|struct BinaryIdentity" /tmp/blood-src/stage_ids.blood | head -90
```

Notes on these commands:

- `<repo root>` is the path to this repository, and `<projects dir>` is the directory that contains it and its sibling repositories.
- Two `gh api search/code` calls searched the default branch, not the pin. They only located file paths. Every file cited above was then fetched with `?ref=37743b7`.
- No command wrote inside the repository. Files were written under `/tmp/blood-src/`, `/tmp/blood-bin-guide/`, and this file. See F-P for the `--version` cache question.
- No `blood run`, `check`, `build`, `test`, or `new` was run.
