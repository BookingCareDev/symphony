#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <path-to-WORKFLOW.md> [symphony args...]" >&2
}

if [[ $# -lt 1 ]]; then
  usage
  exit 64
fi

workflow_path="$1"
shift

case "$workflow_path" in
  /*) ;;
  *) workflow_path="$PWD/$workflow_path" ;;
esac

if [[ ! -f "$workflow_path" ]]; then
  echo "Workflow file not found: $workflow_path" >&2
  exit 66
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$script_dir"

if command -v mise >/dev/null 2>&1; then
  exec mise exec -- ./bin/symphony --i-understand-that-this-will-be-running-without-the-usual-guardrails "$workflow_path" "$@"
else
  exec ./bin/symphony --i-understand-that-this-will-be-running-without-the-usual-guardrails "$workflow_path" "$@"
fi
