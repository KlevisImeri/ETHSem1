#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
watch_options=()
if [[ "${1:-}" == "--watch" ]]; then
    watch_options=(-pvc -view=none)
    shift
fi

exec latexmk -pdf -interaction=nonstopmode -halt-on-error "${watch_options[@]}" "${1:-3_scheduling_jobs_with_quadratic_load_cost_dynamic_programming_failed_attempt.tex}"
