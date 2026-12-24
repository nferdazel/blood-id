#!/usr/bin/env bash
# Verify every book sample compiles and runs on the pinned Blood toolchain.
#
# Toolchain install (fixed path, outside the system temp directory):
#   $BLOOD_HOME (default: ~/.blood)
# Pinned release: v0.0.21, commit 37743b769c9addf5c6ed0357caede6d6e8979992
#
# Usage: tools/verify-samples.sh
# Exit: 0 all samples pass, 1 a sample failed or no sample exists, 2 toolchain problem.

set -u

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BLOOD_HOME="${BLOOD_HOME:-$HOME/.blood}"
BLOOD="$BLOOD_HOME/bin/blood"
PIN_VERSION="0.0.21"

if [ ! -x "$BLOOD" ]; then
  echo "FAIL toolchain missing: $BLOOD (default ~/.blood/bin/blood)"
  exit 2
fi

version="$("$BLOOD" --version 2>&1 | head -n 1)"
case "$version" in
  *"$PIN_VERSION"*)
    ;;
  *)
    echo "FAIL toolchain version: expected $PIN_VERSION, got: $version"
    exit 2
    ;;
esac

files=()
while IFS= read -r file; do
  files+=("$file")
done < <(find "$ROOT/samples" -mindepth 2 -maxdepth 2 -type f -print 2>/dev/null | sort)

if [ "${#files[@]}" -eq 0 ]; then
  echo 'FAIL no sample files under samples/*/'
  exit 1
fi

pass=0
fail=0

for file in "${files[@]}"; do
  rel="${file#"$ROOT"/}"
  output="$(cd "$ROOT" && "$BLOOD" run "$rel" 2>&1)"
  code=$?

  if [ "$code" -eq 0 ]; then
    echo "PASS $rel exit=$code"
    pass=$((pass + 1))
  else
    echo "FAIL $rel exit=$code"
    printf '%s\n' "$output" | tail -n 40 | sed 's/^/     /'
    fail=$((fail + 1))
  fi
done

echo "SUMMARY $pass/${#files[@]} passed, $fail failed"
[ "$fail" -eq 0 ]
