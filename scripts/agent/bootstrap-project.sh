#!/usr/bin/env bash
set -euo pipefail

PROFILE_DIR="agent"
PROFILE_FILE="${PROFILE_DIR}/project.env"
EVOLUTION_LOG="${PROFILE_DIR}/evolution-log.md"
PRESERVE_EXISTING=1

usage() {
  cat <<USAGE
Usage: scripts/agent/bootstrap-project.sh [--force]

Detect project stack and write agent/project.env used by agent scripts.

Options:
  --force    overwrite existing command/root values from agent/project.env
  -h, --help show this help
USAGE
}

have() {
  command -v "$1" >/dev/null 2>&1
}

add_unique() {
  local value="$1"
  shift
  local -n target_ref="$1"
  local current

  [[ -n "$value" ]] || return 0

  for current in "${target_ref[@]:-}"; do
    if [[ "$current" == "$value" ]]; then
      return 0
    fi
  done

  target_ref+=("$value")
}

join_csv() {
  local -n values_ref="$1"
  local result=""
  local item

  for item in "${values_ref[@]:-}"; do
    if [[ -z "$result" ]]; then
      result="$item"
    else
      result="$result,$item"
    fi
  done

  printf '%s' "$result"
}

join_with_and() {
  local -n values_ref="$1"
  local result=""
  local item

  for item in "${values_ref[@]:-}"; do
    if [[ -z "$result" ]]; then
      result="$item"
    else
      result="$result && $item"
    fi
  done

  printf '%s' "$result"
}

pick_existing_or_detected() {
  local existing="$1"
  local detected="$2"

  if [[ "$PRESERVE_EXISTING" -eq 1 && -n "$existing" ]]; then
    printf '%s' "$existing"
  else
    printf '%s' "$detected"
  fi
}

for arg in "$@"; do
  case "$arg" in
    --force)
      PRESERVE_EXISTING=0
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $arg"
      usage
      exit 1
      ;;
  esac
done

mkdir -p "$PROFILE_DIR"

existing_test_cmd=""
existing_lint_cmd=""
existing_typecheck_cmd=""
existing_format_cmd=""
existing_project_roots=""
existing_test_roots=""
existing_stack=""
existing_languages=""

if [[ -f "$PROFILE_FILE" ]]; then
  # shellcheck source=/dev/null
  source "$PROFILE_FILE"
  existing_test_cmd="${AGENT_TEST_CMD:-}"
  existing_lint_cmd="${AGENT_LINT_CMD:-}"
  existing_typecheck_cmd="${AGENT_TYPECHECK_CMD:-}"
  existing_format_cmd="${AGENT_FORMAT_CMD:-}"
  existing_project_roots="${PROJECT_STRUCTURE_ROOTS:-}"
  existing_test_roots="${PROJECT_TEST_ROOTS:-}"
  existing_stack="${PROJECT_STACK:-}"
  existing_languages="${PROJECT_LANGUAGES:-}"
fi

declare -a stacks=()
declare -a languages=()
declare -a test_cmds=()
declare -a lint_cmds=()
declare -a typecheck_cmds=()
declare -a format_cmds=()
declare -a project_roots=()
declare -a test_roots=()

# Node / TypeScript
if [[ -f package.json ]]; then
  add_unique "node" stacks
  add_unique "javascript" languages

  if [[ -f tsconfig.json ]]; then
    add_unique "typescript" languages
  fi

  if have npm; then
    test_cmds+=("npm run -s test --if-present")
    lint_cmds+=("npm run -s lint --if-present")
    typecheck_cmds+=("npm run -s typecheck --if-present")
    format_cmds+=("npm run -s format --if-present")
  elif have pnpm; then
    test_cmds+=("pnpm run test --if-present")
    lint_cmds+=("pnpm run lint --if-present")
    typecheck_cmds+=("pnpm run typecheck --if-present")
    format_cmds+=("pnpm run format --if-present")
  elif have yarn; then
    test_cmds+=("yarn run test")
    lint_cmds+=("yarn run lint")
    typecheck_cmds+=("yarn run typecheck")
    format_cmds+=("yarn run format")
  fi
fi

# Python
if [[ -f pyproject.toml || -f requirements.txt || -f requirements-dev.txt ]]; then
  add_unique "python" stacks
  add_unique "python" languages

  if have uv && [[ -f pyproject.toml ]]; then
    test_cmds+=("uv run pytest")
    lint_cmds+=("uv run ruff check .")
    typecheck_cmds+=("uv run mypy .")
  elif have poetry && [[ -f pyproject.toml ]]; then
    test_cmds+=("poetry run pytest")
    lint_cmds+=("poetry run ruff check .")
    typecheck_cmds+=("poetry run mypy .")
  else
    test_cmds+=("pytest")
    if have ruff; then
      lint_cmds+=("ruff check .")
    elif have flake8; then
      lint_cmds+=("flake8")
    fi
    typecheck_cmds+=("mypy .")
  fi
fi

# Go
if [[ -f go.mod ]]; then
  add_unique "go" stacks
  add_unique "go" languages
  test_cmds+=("go test ./...")
  lint_cmds+=("go vet ./...")
  format_cmds+=("gofmt -w .")
fi

# Rust
if [[ -f Cargo.toml ]]; then
  add_unique "rust" stacks
  add_unique "rust" languages
  test_cmds+=("cargo test")
  lint_cmds+=("cargo clippy --all-targets --all-features -- -D warnings")
  typecheck_cmds+=("cargo check --all-targets")
  format_cmds+=("cargo fmt --all --check")
fi

# Common project roots and test roots
for candidate in src app lib backend frontend api services cmd internal pkg; do
  if [[ -d "$candidate" ]]; then
    add_unique "$candidate" project_roots
  fi
done

for candidate in test tests __tests__ spec specs integration e2e; do
  if [[ -d "$candidate" ]]; then
    add_unique "$candidate" test_roots
  fi
done

if [[ "${#project_roots[@]}" -eq 0 && "${#stacks[@]}" -gt 0 ]]; then
  add_unique "." project_roots
fi

if [[ "${#test_roots[@]}" -eq 0 ]]; then
  add_unique "tests" test_roots
fi

if [[ "${#stacks[@]}" -eq 0 ]]; then
  detected_stack="unknown"
else
  detected_stack="$(join_csv stacks)"
fi

if [[ "${#languages[@]}" -eq 0 ]]; then
  detected_languages="unknown"
else
  detected_languages="$(join_csv languages)"
fi

detected_test_cmd="$(join_with_and test_cmds)"
detected_lint_cmd="$(join_with_and lint_cmds)"
detected_typecheck_cmd="$(join_with_and typecheck_cmds)"
detected_format_cmd="$(join_with_and format_cmds)"
detected_project_roots="$(join_csv project_roots)"
detected_test_roots="$(join_csv test_roots)"

final_stack="$(pick_existing_or_detected "$existing_stack" "$detected_stack")"
final_languages="$(pick_existing_or_detected "$existing_languages" "$detected_languages")"
final_test_cmd="$(pick_existing_or_detected "$existing_test_cmd" "$detected_test_cmd")"
final_lint_cmd="$(pick_existing_or_detected "$existing_lint_cmd" "$detected_lint_cmd")"
final_typecheck_cmd="$(pick_existing_or_detected "$existing_typecheck_cmd" "$detected_typecheck_cmd")"
final_format_cmd="$(pick_existing_or_detected "$existing_format_cmd" "$detected_format_cmd")"
final_project_roots="$(pick_existing_or_detected "$existing_project_roots" "$detected_project_roots")"
final_test_roots="$(pick_existing_or_detected "$existing_test_roots" "$detected_test_roots")"

timestamp="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

tmp_file="${PROFILE_FILE}.tmp"
{
  echo "# Managed by scripts/agent/bootstrap-project.sh"
  echo "# This file configures project-specific defaults for the harness."
  echo "# Environment variables from the shell override these values at runtime."
  printf 'AGENT_PROFILE_VERSION=%q\n' "1"
  printf 'AGENT_PROFILE_UPDATED_AT=%q\n' "$timestamp"
  printf 'AGENT_PROFILE_UPDATED_BY=%q\n' "scripts/agent/bootstrap-project.sh"
  printf 'PROJECT_STACK=%q\n' "$final_stack"
  printf 'PROJECT_LANGUAGES=%q\n' "$final_languages"
  printf 'PROJECT_STRUCTURE_ROOTS=%q\n' "$final_project_roots"
  printf 'PROJECT_TEST_ROOTS=%q\n' "$final_test_roots"
  printf 'AGENT_STRUCTURE_ROOTS=%q\n' "agent,docs,scripts/agent,.github,AGENTS.md,ARCHITECTURE.md,README.md,VALIDATION.md"
  printf 'AGENT_TEST_CMD=%q\n' "$final_test_cmd"
  printf 'AGENT_LINT_CMD=%q\n' "$final_lint_cmd"
  printf 'AGENT_TYPECHECK_CMD=%q\n' "$final_typecheck_cmd"
  printf 'AGENT_FORMAT_CMD=%q\n' "$final_format_cmd"
} > "$tmp_file"

mv "$tmp_file" "$PROFILE_FILE"

if [[ ! -f "$EVOLUTION_LOG" ]]; then
  cat > "$EVOLUTION_LOG" <<LOG
# Agent Evolution Log

| Timestamp (UTC) | Event | Details |
|---|---|---|
LOG
fi

printf '| %s | profile-refresh | stack=%s; languages=%s; preserve_existing=%s |\n' \
  "$timestamp" "$final_stack" "$final_languages" "$PRESERVE_EXISTING" >> "$EVOLUTION_LOG"

echo "Updated ${PROFILE_FILE}"
echo "- PROJECT_STACK=${final_stack}"
echo "- PROJECT_LANGUAGES=${final_languages}"
if [[ -n "$final_test_cmd" ]]; then
  echo "- AGENT_TEST_CMD=${final_test_cmd}"
else
  echo "- AGENT_TEST_CMD=<not detected; set manually>"
fi
if [[ -n "$final_lint_cmd" ]]; then
  echo "- AGENT_LINT_CMD=${final_lint_cmd}"
else
  echo "- AGENT_LINT_CMD=<not detected; set manually>"
fi
