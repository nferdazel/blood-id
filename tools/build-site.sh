#!/usr/bin/env bash
# Render both editions of the book and put one site directory in public/:
#   public/     -> Indonesian (site root)
#   public/en/  -> English
#
# Chapter sources stay in chapters/NN-slug/{en,id}.md. The editorial frontmatter
# is not valid Quarto YAML, so each language is staged into .build/<lang> with
# the frontmatter stripped. Sources are not changed.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

QUARTO=${QUARTO:-quarto}
pin_quarto="1.10.19"

die() { echo "$*" >&2; exit 1; }

quarto_path="$(command -v "$QUARTO" 2>/dev/null || true)"
[ -n "$quarto_path" ] || die "requires '$QUARTO' on PATH, or set QUARTO=/path/to/quarto"
quarto_version="$("$QUARTO" --version 2>/dev/null | head -n 1)"
[ "$quarto_version" = "$pin_quarto" ] || \
  die "Quarto $pin_quarto is required, found: ${quarto_version:-unreadable}"

. "$root/tools/stage-book.sh"

require_pairs

stage_book en
stage_book id

( cd "$root/.build/en" && "$QUARTO" render )
( cd "$root/.build/id" && "$QUARTO" render )

rm -rf "$root/public"
mkdir -p "$root/public/en"
cp -R "$root/.build/id/_book/." "$root/public/"
cp -R "$root/.build/en/_book/." "$root/public/en/"

[ -f "$root/public/index.html" ] || die "Indonesian render did not produce index.html"
[ -f "$root/public/en/index.html" ] || die "English render did not produce en/index.html"

printf 'public/: %s files\n' "$(find "$root/public" -type f | wc -l | tr -d ' ')"
