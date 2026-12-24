# AGENTS.md: blood-id

Guide for AI agents that work in this repository.

## What this repository is

A bilingual book (Indonesian and English) that teaches the Blood language. The book is pinned to one Blood toolchain release. Every claim about compiler behavior must hold at that pin.

- Pin: Blood `v0.0.21`, commit `37743b769c9addf5c6ed0357caede6d6e8979992`.
- Model: the same as the sibling book repositories. One fixed toolchain, and every sample runs against it.

## Read first

1. `docs/DECISIONS.md` lists the decisions already made. Do not reopen them.
2. `docs/tasks/` holds the tasks. Work only on the task you are given, in the order given.

## Hard rules

1. Do not commit, push, tag, or rewrite git history unless the owner asks for it in the current session.
2. Do not create GitHub repositories or git remotes.
3. Do not edit shell profiles such as `~/.zshrc`. Do not use `sudo`. Do not connect to any server over SSH.
4. Do not install packages with brew, apt, pip, or npm. If a tool is missing, report it.
5. Do not edit vendored files. `task.d/gate.sh` and `ops/scripts/contract-check.sh` are copies from another repository. If they fail, fix this repository, or report the failure.
6. Do not change the pin. A pin change needs an owner-approved entry in `docs/DECISIONS.md`.
7. Do not write machine-specific paths, such as a path that starts with the owner's home directory, into tracked files. Use `$BLOOD_HOME` or `~/.blood`.
8. Do not invent Blood syntax or behavior. Check it with the pinned `blood` binary, or cite the source at commit `37743b7`. Mark anything you cannot verify as open.
9. Code, identifiers, comments, samples, and commit messages are in English. Indonesian is allowed in `docs/` and in the `id.md` chapter files.
10. Keep changes small. Do not add a dependency without asking.

## Claim provenance

Every claim in a chapter carries one of two labels:

- **Verified at the pin:** we ran it with `v0.0.21`, or the pinned source at commit `37743b7` shows it. Only this label can be taught as fact.
- **Stated by the project:** the README or the website says it, and we did not test it. Name the source. Do not use it to justify a rule that the reader must follow.

A release record counts as verified at the pin when it names the commit, for example the `target_commitish` field of the GitHub release `v0.0.21`.

## Gates

- `./task gate` must exit 0 before you report that the repository is in order.
- `./task verify` compiles and runs every sample with the pinned toolchain.

Report the exact output and the exit code. Do not claim a pass that you did not see.

## Writing style

- No em dash character (U+2014) in any text. Use a period, a comma, a colon, or parentheses.
- English prose uses short sentences. Procedure sentences have at most 20 words. Descriptive sentences have at most 25 words.
- One instruction per sentence. Active voice where the actor is known.
- Use the same word for the same thing. Do not use filler, buzzwords, or claims that you cannot source.
- No chatbot phrases in the deliverable, such as "Great question" or "I hope this helps".

## Report format

End every task with:
1. Files changed or created, as a list of paths.
2. Command outputs and exit codes, copied exactly.
3. What is still open.
4. Decisions that the owner must make.
