#!/usr/bin/env bash
set -euo pipefail
echo "engine/run.sh delegates to bin/codex to preserve a single execution spine" >&2
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
exec "$ROOT_DIR/bin/codex" "$@"
