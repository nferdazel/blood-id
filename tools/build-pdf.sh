#!/usr/bin/env bash
# Build both editions of the book as PDF with the Typst output of Quarto:
#   public/book-id.pdf     -> Indonesian
#   public/en/book-en.pdf  -> English
#
# The PDF files are build artifacts and stay under public/, which is git-ignored.
# Chapter sources stay in chapters/NN-slug/{en,id}.md. Each language is staged
# into .build/<lang>, as in tools/build-site.sh.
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

for lang in en id; do
  stage_book "$lang"

  # Add the Typst cover device to the staged project only. The tracked
  # _quarto.yml is not changed.
  cp "$root/tools/cover-device.typ" "$root/.build/$lang/cover-device.typ"
  awk '
    /^format:[[:space:]]*$/ && !done {
      print
      print "  typst:"
      print "    include-in-header: cover-device.typ"
      done = 1
      next
    }
    { print }
  ' "$root/.build/$lang/_quarto.yml" > "$root/.build/$lang/_quarto.yml.tmp"
  mv "$root/.build/$lang/_quarto.yml.tmp" "$root/.build/$lang/_quarto.yml"

  ( cd "$root/.build/$lang" && "$QUARTO" render --to typst )
done

find_pdf() {
  lang=$1
  dir="$root/.build/$lang/_book"
  count=0
  found=""
  for f in "$dir"/*.pdf; do
    [ -f "$f" ] || continue
    count=$((count + 1))
    found=$f
  done
  [ "$count" -eq 1 ] || die "expected one PDF in .build/$lang/_book, found $count"
  printf '%s\n' "$found"
}

en_pdf="$(find_pdf en)"
id_pdf="$(find_pdf id)"

mkdir -p "$root/public/en"
cp "$id_pdf" "$root/public/book-id.pdf"
cp "$en_pdf" "$root/public/en/book-en.pdf"

# The page count is informational. Skip it when poppler is not installed,
# so a host without pdfinfo (the VPS) still builds the PDFs.
if command -v pdfinfo >/dev/null 2>&1; then
  for pdf in "$root/public/book-id.pdf" "$root/public/en/book-en.pdf"; do
    pages="$(pdfinfo "$pdf" | awk -F': *' '/^Pages:/ { print $2 }')"
    printf '%s: %s pages\n' "$pdf" "$pages"
  done
else
  echo "pdfinfo not found: page count skipped"
fi
