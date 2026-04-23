#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

resolve_target() {
  local target="$1"
  if [[ "$target" = /* ]]; then
    printf '%s\n' "$target"
  else
    printf '%s/%s\n' "$ROOT_DIR" "$target"
  fi
}

create_file() {
  local target="$1"
  local content="$2"
  local path
  path="$(resolve_target "$target")"
  mkdir -p "$(dirname "$path")"
  if [[ -e "$path" ]]; then
    printf 'create_file refused: %s already exists\n' "$target" >&2
    return 1
  fi
  printf '%s' "$content" > "$path"
}

edit_file() {
  local target="$1"
  local content="$2"
  local path
  path="$(resolve_target "$target")"
  mkdir -p "$(dirname "$path")"
  printf '%s' "$content" > "$path"
}

backup_file() {
  local target="$1"
  local path
  path="$(resolve_target "$target")"
  if [[ ! -e "$path" ]]; then
    printf 'backup_file refused: %s missing\n' "$target" >&2
    return 1
  fi
  cp "$path" "$path.bak.$(date -u +%Y%m%dT%H%M%SZ)"
}

create_script() {
  local target="$1"
  local content="$2"
  create_file "$target" "$content"
  chmod +x "$(resolve_target "$target")"
}

run_tool() {
  local action="$1"
  local target="$2"
  local content="${3-}"

  case "$action" in
    create_file) create_file "$target" "$content" ;;
    edit_file) edit_file "$target" "$content" ;;
    backup_file) backup_file "$target" ;;
    create_script) create_script "$target" "$content" ;;
    *)
      printf 'unknown action: %s\n' "$action" >&2
      return 1
      ;;
  esac
}
