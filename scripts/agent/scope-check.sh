#!/usr/bin/env bash
set -euo pipefail

PROFILE_FILE="agent/project.env"

agent_roots_default="agent,docs,scripts/agent,.github,AGENTS.md,ARCHITECTURE.md,README.md,VALIDATION.md"
project_roots_default="src,app,lib,backend,frontend,api,services,cmd,internal,pkg,test,tests,__tests__,spec,specs,integration,e2e"

if [[ -f "$PROFILE_FILE" ]]; then
  # shellcheck source=/dev/null
  source "$PROFILE_FILE"
fi

agent_roots="${AGENT_STRUCTURE_ROOTS:-$agent_roots_default}"
project_roots="${PROJECT_STRUCTURE_ROOTS:-$project_roots_default}"

split_csv() {
  local input="$1"
  local -n out_ref="$2"
  local item
  out_ref=()

  IFS=',' read -r -a out_ref <<< "$input"

  # trim whitespace around items
  for item in "${!out_ref[@]}"; do
    out_ref[$item]="$(echo "${out_ref[$item]}" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')"
  done
}

matches_root() {
  local path="$1"
  shift
  local root

  for root in "$@"; do
    [[ -n "$root" ]] || continue
    if [[ "$path" == "$root" || "$path" == "$root"/* ]]; then
      return 0
    fi
  done

  return 1
}

classify_path() {
  local path="$1"

  if matches_root "$path" "${agent_roots_arr[@]}"; then
    echo "agent-structure"
    return
  fi

  if matches_root "$path" "${project_roots_arr[@]}"; then
    echo "project-code"
    return
  fi

  echo "unclassified"
}

split_csv "$agent_roots" agent_roots_arr
split_csv "$project_roots" project_roots_arr

if [[ "$#" -eq 0 ]]; then
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    mapfile -t changed < <(git diff --name-only HEAD 2>/dev/null || true)
    if [[ "${#changed[@]}" -eq 0 ]]; then
      echo "No changed files found and no paths provided."
      exit 0
    fi
    set -- "${changed[@]}"
  else
    echo "Provide one or more file paths (or run inside a git repo with changes)."
    exit 1
  fi
fi

for path in "$@"; do
  cls="$(classify_path "$path")"
  printf '%s: %s\n' "$path" "$cls"
done
