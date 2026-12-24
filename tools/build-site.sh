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
versi="$(tr -d '[:space:]' < VERSION)"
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

# Footer, sidebar link, and skip link follow the edition language. Only the
# staged copy changes; _quarto.yml keeps the English values.
stage_assets() {
  lang=$1
  stage="$root/.build/$lang"
  mkdir -p "$stage/assets"

  if [ "$lang" = "id" ]; then
    sed -e 's|^    toc-title: "On this page"$|    toc-title: "Di halaman ini"|' \
        -e 's|^    left: "CC BY-SA 4.0 · code samples MIT"$|    left: "CC BY-SA 4.0 · kode contoh MIT"|' \
        -e 's|^    right: "\[PDF\](https://blood.qouver.com/en/Blood-A-Pinned-Guide.pdf) · \[Bahasa Indonesia\](https://blood.qouver.com/)"$|    right: "[PDF](https://blood.qouver.com/Blood-A-Pinned-Guide.pdf) · [English](https://blood.qouver.com/en/)"|' \
        -e 's|^      - text: "Bahasa Indonesia"$|      - text: "English"|' \
        -e 's|^        href: "https://blood.qouver.com/"$|        href: "https://blood.qouver.com/en/"|' \
        "$stage/_quarto.yml" > "$stage/_quarto.yml.tmp"
    mv "$stage/_quarto.yml.tmp" "$stage/_quarto.yml"
    cp "$root/assets/skip-link.html" "$stage/assets/skip-link.html"
  else
    cp "$root/assets/skip-link-en.html" "$stage/assets/skip-link.html"
  fi

  cp "$root/assets/ku.css" "$stage/assets/ku.css"
}

stage_assets en
stage_assets id

( cd "$root/.build/en" && "$QUARTO" render --to html )
( cd "$root/.build/id" && "$QUARTO" render --to html )

rm -rf "$root/public"
mkdir -p "$root/public/en"
cp -R "$root/.build/id/_book/." "$root/public/"
cp -R "$root/.build/en/_book/." "$root/public/en/"

# 404 page for Caddy `handle_errors`. Quarto renders each edition inside
# .build/, so nothing copies this file to the site root. Without it,
# handle_errors rewrites to a missing /404.html and visitors get an empty 404.
cp "$root/assets/404.html" "$root/public/404.html"

# Cache busting: Quarto keeps the CSS file name, so pin the version in the URL.
find "$root/public" -name '*.html' -exec perl -pi -e \
  "s|assets/ku\.css|assets/ku.css?v=${versi}|g; s|\.pdf\"|.pdf?v=${versi}\"|g" {} +

# Skip link: Quarto puts it inside <main>, after the sidebar. Move it to the
# start of <body>.
( cd "$root" && python3 tools/fix-skip-link.py )

[ -f "$root/public/index.html" ] || die "Indonesian render did not produce index.html"
[ -f "$root/public/en/index.html" ] || die "English render did not produce en/index.html"

# The site root is the Indonesian edition.
grep -q 'lang="id"' "$root/public/index.html" || die "site root is not the Indonesian edition"
grep -q 'lang="en"' "$root/public/en/index.html" || die "public/en is not the English edition"

# Every book page carries the versioned CSS and the skip link. 404.html is
# excluded: it is a standalone page with inline CSS and no sidebar.
if find "$root/public" -name '*.html' ! -name '404.html' ! -exec grep -q "assets/ku.css?v=${versi}" {} \; -print | grep -q .; then
  die "a page is missing assets/ku.css?v=${versi}"
fi
if find "$root/public" -name '*.html' ! -name '404.html' ! -exec grep -q 'class="quarto-skip-link"' {} \; -print | grep -q .; then
  die "a page is missing the skip link"
fi

[ -f "$root/public/404.html" ] || die "assets/404.html is missing from public/"

printf 'public/: %s files\n' "$(find "$root/public" -type f | wc -l | tr -d ' ')"
