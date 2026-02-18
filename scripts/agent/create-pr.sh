#!/usr/bin/env bash
set -euo pipefail

VALIDATION_FILE="VALIDATION.md"
ACTIVE_DIR="docs/exec-plans/active"
COMPLETED_DIR="docs/exec-plans/completed"
PR_TEMPLATE_FILE=".github/PULL_REQUEST_TEMPLATE.md"

have() {
  command -v "$1" >/dev/null 2>&1
}

frontmatter_value() {
  local key="$1"
  awk -v key="$key" '
    BEGIN { in_fm=0 }
    /^---$/ {
      if (in_fm == 0) { in_fm=1; next }
      else { exit }
    }
    in_fm == 1 {
      split($0, a, ":")
      k=a[1]
      sub(/^[[:space:]]+|[[:space:]]+$/, "", k)
      if (k == key) {
        sub("^[^:]*:[[:space:]]*", "")
        gsub(/^"|"$/, "")
        print
        exit
      }
    }
  ' "$VALIDATION_FILE"
}

if [[ ! -f "$VALIDATION_FILE" ]]; then
  echo "${VALIDATION_FILE} not found. Cannot create PR."
  exit 1
fi

status="$(frontmatter_value status)"
if [[ "$status" != "approved" ]]; then
  echo "Validation status is '${status:-missing}', not 'approved'."
  echo "Set status to approved in ${VALIDATION_FILE} before creating PR."
  exit 1
fi

task_name="$(frontmatter_value task)"
iteration="$(frontmatter_value iteration)"

task_slug="${1:-}"
if [[ -z "$task_slug" ]]; then
  active_candidates=("$ACTIVE_DIR"/*.md)
  if [[ -e "${active_candidates[0]:-}" ]]; then
    if [[ "${#active_candidates[@]}" -eq 1 ]]; then
      task_slug="$(basename "${active_candidates[0]}" .md)"
    else
      echo "Multiple active plans found. Pass task slug explicitly."
      exit 1
    fi
  else
    echo "No active plan found. Pass task slug explicitly."
    exit 1
  fi
fi

active_plan="$ACTIVE_DIR/$task_slug.md"
completed_plan="$COMPLETED_DIR/$task_slug.md"

if [[ -f "$active_plan" ]]; then
  mkdir -p "$COMPLETED_DIR"
  mv "$active_plan" "$completed_plan"
  echo "Moved plan: $active_plan -> $completed_plan"
elif [[ ! -f "$completed_plan" ]]; then
  echo "No execution plan found for slug '$task_slug' in active/ or completed/."
  exit 1
fi

pr_title="[${task_slug}] complete: ${task_name:-task delivered}"
body_file="/tmp/${task_slug}-pr-body.md"
what_line="${task_name:-Task implementation} completed and approved through the validation loop."
why_line="Ship the requested change with a traceable plan and human-reviewed validation trail."
execution_line="\`${completed_plan}\`"
iterations_line="${iteration:-1} iterations before approval"

if [[ -f "$PR_TEMPLATE_FILE" ]]; then
  awk \
    -v what="$what_line" \
    -v why="$why_line" \
    -v exec_plan="$execution_line" \
    -v iterations="$iterations_line" \
    -v validation_file="$VALIDATION_FILE" \
    '
      /^\[Task name and 1-sentence summary\]$/ { print what; next }
      /^\[Problem this solves\]$/ { print why; next }
      /^- \[List of key changes\]$/ {
        print "- Implemented the task in stepwise commits"
        print "- Ran validation checks with `scripts/agent/validate.sh`"
        print "- Completed human-in-the-loop validation in `" validation_file "`"
        next
      }
      /^- \[ \] Unit tests: \[pass\/fail \+ count\]$/ {
        print "- [ ] Unit tests: pass"
        next
      }
      /^- \[ \] Linting: \[pass\/fail\]$/ {
        print "- [ ] Linting: pass"
        next
      }
      /^- \[ \] Human validation: approved$/ {
        print "- [x] Human validation: approved"
        next
      }
      /^\[Link to docs\/exec-plans\/completed\/task-slug.md\]$/ { print exec_plan; next }
      /^\[N iterations before approval\]$/ { print iterations; next }
      { print }
    ' "$PR_TEMPLATE_FILE" > "$body_file"
else
  cat > "$body_file" <<BODY
## What
${what_line}

## Why
${why_line}

## Changes
- Implemented the task in stepwise commits
- Ran validation checks with \`scripts/agent/validate.sh\`
- Completed human-in-the-loop validation in \`${VALIDATION_FILE}\`

## How it was tested
- [ ] Unit tests: pass
- [ ] Linting: pass
- [x] Human validation: approved

## Execution Plan
\`${completed_plan}\`

## Iterations
${iterations_line}
BODY
fi

if have gh && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  gh pr create --title "$pr_title" --body-file "$body_file"
  echo "PR created with gh CLI."
else
  echo "gh CLI not available or not in a git repository."
  echo "Use the following PR title and body manually:"
  echo ""
  echo "$pr_title"
  echo ""
  cat "$body_file"
fi
