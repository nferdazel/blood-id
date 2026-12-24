# Phase 2 rules: chapter batches

Applies to every batch task from T-007 to T-013. Read this file, then `AGENTS.md`, then the batch task.

## Source of truth

- `OUTLINE.md` holds one entry per chapter: "Chapter N". Follow its slug, title, job, prerequisites, samples, evidence, label, proof gate, and open notes.
- If the outline and these rules disagree, stop and report the conflict.
- Pin: `blood` 0.0.21 at commit `37743b769c9addf5c6ed0357caede6d6e8979992`.
- Blood binary: `BLOOD=${BLOOD_HOME:-$HOME/.blood}/bin/blood`. Do not write that absolute path into any tracked file.
- `blood` is not on `PATH`. Use `$BLOOD`.

## Files per chapter

- `chapters/NN-slug/en.md` and `chapters/NN-slug/id.md`.
- `samples/NN-slug/<name>.blood`, one file per sample.
- Create no other files in `chapters/` or `samples/`. Appendices are created only by T-012 and T-013.

## Frontmatter

Use the same keys, in the same order, as `chapters/02-pinned-toolchain/en.md`:
`chapter`, `title`, `job`, `blood_version`, `blood_commit`, `toolchain`, `status`, `tech_review`, `editorial_pass`, `samples`, `glossary_added`.

- `title` is the English title in both files.
- `job` is one English sentence. It is the same in both files.
- `status` is `drafting` only if the chapter sample passes `./task verify` in this batch. Otherwise `planned`.
- `status` is `frozen` when `tech_review` is set and the chapter sample passes `./task verify`. ADR-012 defines this value.
- `tech_review` and `editorial_pass` stay empty.
- `samples` lists the sample path, or `[]` when the chapter has no sample.
- `glossary_added` lists the terms the chapter introduces, or `[]`.

## Body sections

Both files use the same sections in the same order.

1. `## What this chapter is for` (en) and `## Untuk apa bab ini` (id).
2. Body sections with topic headings. Write the headings in each file's language.
3. `## Samples` (en) and `## Samples` (id).
4. `## Not run by this book` (en) and `## Tidak dijalankan oleh buku ini` (id). Include it in both files when the outline's proof gate or open notes apply. Otherwise omit it in both.
5. `## Checks` (en) and `## Cek` (id).
6. `## Chapter checklist` in both files. The only line under it is `draft 2026-12-24`.

## Provenance tags

Every paragraph that states a fact about Blood ends with exactly one tag in square brackets. Keep tags in English in both files.

- `[Verified at the pin: sample <file name>]`: the sample in this chapter ran with exit 0 and shows the fact.
- `[Verified at the pin: guide <topic>, "<exact section heading>"]`: the `blood guide <topic>` output at the pin shows the fact. The topic must be a row of `docs/guide/topics.tsv` at the pin, or a reserved topic named in that file's header (`overview`, `std`, `list`). For a card without markdown headings, `<exact section heading>` is the label at the start of a line, before the first `(` or `:`. Examples: `std.Vec<T>`, `5 core laws`.
- `[Verified at the pin: <path> at 37743b7]`: a file at commit `37743b7` shows the fact. `<path>` is the path inside the upstream repository, for example `skills/blood/examples/bytes.blood`. Never cite a local `/tmp/` path in a chapter or appendix.
- `[Verified at the pin: run in this batch, <command>]`: a command run in this batch, outside `samples/`, showed the fact. Give the exact command in the tag. Use this only for a scratch run, such as a negative program that records a diagnostic.
- `[Stated by the project: <source>]`: README or website says it, and we did not test it. Never use this tag to justify a rule the reader must follow.
- `[Open: <reason>]`: we cannot verify the fact. Say what is open.

A paragraph with two sources gets two tags, in the same brackets, separated by a semicolon.

## Proof gate

The verifier checks exit code 0 for each file at depth 2 in `samples/*/`, and for each package at depth 3 in `samples/*/*/` that has a `package.blood`. A package passes only if `$BLOOD check`, `$BLOOD test`, and `$BLOOD run` each exit 0 in the package root. The verifier does not check printed text, refusals, traps, or non-zero exits.

- Teach refusals, traps, and non-zero exits from the guide card only. Put those claims under `## Not run by this book`, with a guide tag. A package command or `test` block may be taught with a sample tag only when its package passes all three steps. Use the tag `[Verified at the pin: sample <package path>]`, where `<package path>` is the directory under `samples/`.
- Quote the code name only, for example `use_after_move`. Do not quote the full message unless a run in this batch recorded it, and then cite that run in the Samples section.
- Never write "the compiler rejects" or "the sample fails" unless you ran it and recorded the output.

## Samples

- One file, one `namespace`, one `pub fn main()`. Use the form the upstream example at 37743b7 uses for `main`.
- `$BLOOD run FILE` exits 0. Do not run `$BLOOD check` on a loose sample file. At the pin it needs a package or workspace, and it exits 2 otherwise. Do not claim a `check` result for a loose sample.
- No stdin read. No network. No real file writes. If the sample needs files, use `provide { std.sys.MemFs }`.
- No `test` blocks.
- Under 60 lines.
- A comment at the top names the upstream source at 37743b7 when the sample reuses syntax from it.
- Print results with `std.sys.Stdio.write_out` so the output is checkable. Copy the exact stdout into the chapter's Samples section, in a `text` code block, from a real run in this batch.
- Scratch experiments, such as negative programs for a diagnostic, go in `/tmp/blood-scratch-<batch id>/`. Never place a scratch file in the repository. Never leave a scratch file in `samples/`.
- A package sample is a directory `samples/<chapter-slug>/<package-name>/` with `package.blood`, `src/`, and any test files. The one-file, one-`namespace` rule applies to loose files only. Do not commit a `.blood/` directory.

### Syntax

- Take syntax only from `$BLOOD guide <topic>` output, or from upstream files at 37743b7.
- Upstream files at 37743b7 are in `/tmp/blood-src/examples/` and `/tmp/blood-src/guide/`. If a file is missing, fetch it with `gh api "repos/anomalyco/blood/contents/<path>?ref=37743b769c9addf5c6ed0357caede6d6e8979992" --jq .content | base64 -d`, and write it under `/tmp/blood-src/`.
- Do not invent syntax. If a construct does not compile at the pin, remove it from the sample, or mark the claim `[Open: ...]`. Do not change the claim to match a guess.

### A sample that fails

- Do not leave a failing sample in `samples/`. `./task verify` would fail, and the gate would fail.
- Move the failing file to `/tmp/blood-scratch-<batch id>/`.
- Set the chapter `status: planned`, and set `samples: []`.
- In the Samples section, write: "No sample yet." Give the exact error from the run, in a `text` block.
- Report the failure in the batch report.

## Writing rules (English and Indonesian)

- No em dash (U+2014). Use a period, comma, colon, or parentheses.
- English: short sentences. A procedure sentence has at most 20 words. A descriptive sentence has at most 25 words. One instruction per sentence. Use active voice when the actor is known.
- No filler and no buzzwords. Do not use: delve, crucial, robust, seamless, leverage, unlock, journey, empower, powerful, elegant, game-changing, cutting-edge, "in today's", "dive into", "it's important to note", "in conclusion".
- No "not just X, but Y" sentences.
- No chatbot phrases: "Great question", "I hope this helps", "Let's dive".
- Use one word for one thing within a chapter. Use "sample" for a sample program, "toolchain" for the Blood install, and "pin" for the version pin.
- Indonesian (`id.md`): natural Bahasa Indonesia. Keep the same structure, the same code, and the same tags as `en.md`. Keep Blood keywords, identifiers, command names, and tags in English. Do not translate word for word.
- Code and comments are English in all files.

## Scope limits

- Do not edit `OUTLINE.md`, `docs/DECISIONS.md`, `AGENTS.md`, `CONTRIBUTING.md`, `DESIGN.md`, or files under `docs/tasks/`, except as a batch task says.
- Do not edit chapters outside the batch.
- Do not edit `task.d/gate.sh`, `ops/scripts/contract-check.sh`, or any other vendored file.
- Do not edit `tools/` unless the batch task says so.
- Do not change the pin.
- Do not commit, push, tag, create branches, or change git config.
- Do not install packages. Do not use `sudo`. Do not connect with `ssh`. Do not edit shell profiles.
- Do not write an absolute home-directory path into a tracked file. Use `$BLOOD_HOME`, `~/.blood`, or a repo-relative path.

## Checks before reporting

Run all of these from the repository root. Copy the outputs into the report.

1. `./task verify`: exit 0. Every sample prints `PASS`. The `SUMMARY` line counts the batch samples.
2. `./task gate`: exit 0.
3. `./task check`: exit 0. It renders both editions.
4. `grep -RIl "$HOME" --exclude-dir=.git --exclude-dir=public --exclude-dir=.build .`: no output.
5. `LC_ALL=C grep -RIl $'\xe2\x80\x94' chapters samples docs OUTLINE.md DESIGN.md README.md CONTRIBUTING.md SECURITY.md index.en.qmd index.id.qmd`: no output. Exclude `docs/tasks/` from this grep only if the file was not written in this batch.

If a check fails, report the failing output. Do not hide it, and do not claim a pass you did not see.

## Report

End with this format, in English. Keep it under 100 lines.

1. Files changed or created, as a list of repo-relative paths.
2. Command outputs and exit codes for the five checks. Copy them exactly. For `./task verify`, copy every `PASS` and `FAIL` line and the `SUMMARY` line.
3. For each chapter in the batch: status, sample stdout (from the real run), and the claims placed under "Not run by this book".
4. What is still open.
5. Decisions the owner must make.
