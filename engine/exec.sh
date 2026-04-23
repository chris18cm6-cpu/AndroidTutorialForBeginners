#!/usr/bin/env bash
set -euo pipefail
echo "engine/exec.sh delegates to bin/codex-exec (single dispatcher)" >&2
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
exec "$ROOT_DIR/bin/codex-exec" "$@"
