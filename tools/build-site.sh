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

awk_strip_frontmatter() {
  awk 'NR == 1 && $0 == "---" { front = 1; next }
       front == 1 && $0 == "---" { front = 0; next }
       front != 1 { print }' "$1"
}

stage_book() {
  lang=$1
  stage="$root/.build/$lang"
  rm -rf "$stage"
  mkdir -p "$stage/chapters"

  preface="$root/index.$lang.qmd"
  [ -f "$preface" ] || die "preface missing: index.$lang.qmd"
  cp "$preface" "$stage/index.qmd"

  # The Indonesian subtitle lives here only. _quarto.yml keeps the English subtitle.
  case "$lang" in
    id) subtitle='Belajar bahasanya pada satu rilis yang tetap' ;;
    *)  subtitle='Learning the language against one fixed release' ;;
  esac

  sed -e "s|/en\.md\$|/$lang.md|" \
      -e "s|^lang: en\$|lang: $lang|" \
      -e "s|^  language: en\$|  language: $lang|" \
      -e "s|^    lang: en\$|    lang: $lang|" \
      -e "s|^  subtitle: .*\$|  subtitle: \"$subtitle\"|" \
      "$root/_quarto.yml" > "$stage/_quarto.yml"

  for src in "$root"/chapters/*/"$lang".md; do
    [ -f "$src" ] || continue
    slug=$(basename -- "$(dirname -- "$src")")
    mkdir -p "$stage/chapters/$slug"
    awk_strip_frontmatter "$src" > "$stage/chapters/$slug/$lang.md"
  done
}

require_pairs() {
  missing=0
  pairs=0
  for dir in "$root"/chapters/*/; do
    [ -d "$dir" ] || continue
    slug=$(basename -- "$dir")
    if [ -f "$dir/en.md" ] && [ ! -f "$dir/id.md" ]; then
      echo "chapters/$slug has en.md but no id.md; the book is bilingual, both are required" >&2
      missing=1
    elif [ -f "$dir/id.md" ] && [ ! -f "$dir/en.md" ]; then
      echo "chapters/$slug has id.md but no en.md; the book is bilingual, both are required" >&2
      missing=1
    elif [ -f "$dir/en.md" ]; then
      pairs=$((pairs + 1))
    fi
  done
  if [ "$pairs" -eq 0 ]; then
    echo "no chapter pairs under chapters/*/; refusing to render an empty book" >&2
    missing=1
  fi
  [ "$missing" -eq 0 ] || exit 1
}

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
