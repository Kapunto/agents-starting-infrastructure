# SCOPES.md

## Purpose
Define the boundary between harness infrastructure and project implementation.

## Scope Types
1. `agent-structure`
- Files that control workflow, quality gates, planning, validation, and review automation.
- Typical paths: `agent/`, `docs/`, `scripts/agent/`, `.github/`, `AGENTS.md`, `ARCHITECTURE.md`, `README.md`, `VALIDATION.md`.

2. `project-code`
- Files that implement product behavior and are specific to project stack/language.
- Typical paths: `src/`, `app/`, `lib/`, `backend/`, `frontend/`, `api/`, `services/`, `test/`, `tests/`.

3. `unclassified`
- Files not mapped by current root lists. These require explicit decision.

## Source of Truth
- `agent/project.env` defines:
  - `AGENT_STRUCTURE_ROOTS`
  - `PROJECT_STRUCTURE_ROOTS`
- Refresh and evolve this profile with `scripts/agent/bootstrap-project.sh`.

## Required Practices
- Classify planned files in execution plans.
- Avoid mixing large harness and product changes in one commit without clear rationale.
- Use `scripts/agent/scope-check.sh <paths...>` before committing when in doubt.

## Evolving Scopes
When project layout changes:
1. Run `scripts/agent/bootstrap-project.sh --force`.
2. Review and refine `agent/project.env` roots.
3. Record notable updates in `agent/evolution-log.md`.
