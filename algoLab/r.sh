#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p output
watch_options=()
if [[ "${1:-}" == "--watch" ]]; then
    watch_options=(-pvc -view=none)
    shift
fi

exec latexmk -pdf -interaction=nonstopmode -halt-on-error "${watch_options[@]}" -outdir=output "${1:-as.tex}"
