#!/usr/bin/env bash
# Shared staging helpers for the book build. Source this file, then call the
# functions. The caller sets root (the repository root) and die.
#
# Chapter sources stay in chapters/NN-slug/{en,id}.md. The editorial frontmatter
# is not valid Quarto YAML, so each language is staged into .build/<lang> with
# the frontmatter stripped. Sources are not changed.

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

  mkdir -p "$stage/assets/typst"
  cp "$root/assets/typst/typst-show.typ" "$stage/assets/typst/typst-show.typ"

  # The Typst template reads the version from _variables.yml in its own project.
  printf 'version: "%s"\n' "$(tr -d '[:space:]' < "$root/VERSION")" > "$stage/_variables.yml"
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
