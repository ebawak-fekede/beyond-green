#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
mkdir -p "$root/docs/build"
typst compile --root "$root" "$root/docs/src/main.typ" "$root/docs/build/research.pdf"
printf 'Built %s\n' "$root/docs/build/research.pdf"
