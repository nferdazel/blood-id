# Security policy

## What this repository is

This repository holds a book in two editions, Blood sample files, shell scripts, and one GitHub
Actions workflow. It has no service, no API, no database, and no user data. It holds no
credential.

## What to report

A leaked credential is a security report. Report it privately with GitHub's **Report a
vulnerability** (Security tab, Advisories). Do not open a public issue first.

Also report these items privately:

- a secret, token, or private path committed by mistake
- a sample, script, or workflow step that does more than it says
- a link in the book that points to malware or a look-alike site

Include the commit, the file, the command you ran, and the result.

## What belongs somewhere else

A compiler bug at the pin belongs to the Blood project at commit `37743b7`. A statement that is
wrong at the pin, a broken sample, or a typo is an ordinary issue.

## How the repository is protected

- Workflows are read-only by default (`permissions: contents: read`).
- Every action is pinned by commit SHA. Dependabot proposes the updates.
- `./task verify` runs every sample on the pinned toolchain. `./task gate` checks the shell scripts, the workflow contract, and secrets. It does not run the samples.
- No secret is stored in the repository.
