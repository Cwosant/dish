#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

LANGUAGE="${1:-default}"

case "$LANGUAGE" in
  c|rust|python|go|default)
    ;;
  *)
    echo "Unknown environment: $LANGUAGE"
    echo "Available: c, rust, python, go, default"
    exit 1
    ;;
esac

exec nix develop "$PROJECT_DIR#$LANGUAGE" \
  --command zsh -i
