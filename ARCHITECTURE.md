# ARCHITECTURE.md

## Purpose
This repository is an agent workflow template, not an application runtime. Its architecture is organized around how agents discover instructions, plan work, implement safely, and hand off for human validation.

## Top-Level Map
- `AGENTS.md`
  - Entry point for any coding agent.
  - Defines mandatory workflow and guardrails.
- `agent/`
  - Agent control plane for per-project harness configuration and evolution history.
- `docs/`
  - Long-lived knowledge base for standards, planning, and decisions.
- `.github/`
  - Pull request template and CI workflow.
- `scripts/agent/`
  - Automation scripts for self-validation and PR creation.
- `VALIDATION.md`
  - Shared human-agent review state for the current task.
- `README.md`
  - Human onboarding and setup instructions.

## Domain Boundaries
1. `Process Definition` (`AGENTS.md`, `docs/PLANS.md`, `VALIDATION.md`)
- Defines the closed loop: understand -> plan -> implement -> test -> validate -> iterate -> PR.

2. `Agent Control Plane` (`agent/`, `scripts/agent/`)
- Defines and evolves harness behavior for the current project.
- Includes stack profile (`agent/project.env`) and evolution log (`agent/evolution-log.md`).

3. `Engineering Standards` (`docs/DESIGN.md`, `docs/CODING_STYLE.md`, `docs/QUALITY_SCORE.md`, `docs/SECURITY.md`, `docs/RELIABILITY.md`)
- Defines quality bar, coding rules, and non-functional expectations.
- Includes scope ownership policy in `docs/SCOPES.md`.

4. `Decision Records` (`docs/design-docs/`)
- Captures durable beliefs and references so decisions are auditable.

5. `Execution Records` (`docs/exec-plans/`)
- Stores per-task plans and iteration logs.
- `active/` contains current work.
- `completed/` contains finished plans.

6. `Project Code` (`src/`, `app/`, `lib/`, and project-specific roots)
- Contains application implementation that varies per project and language.
- Must stay separated from harness infrastructure changes in planning and commits.

7. `Automation` (`scripts/agent/`, `.github/workflows/ci.yml`)
- Encodes repeatable checks and pull request preparation.

## Data Flow
1. Human provides task prompt.
2. Agent reads `AGENTS.md` and relevant docs.
3. Agent creates plan in `docs/exec-plans/active/[task-slug].md`.
4. Agent implements with small commits.
5. Agent runs `scripts/agent/validate.sh`.
6. Agent writes/updates `VALIDATION.md` and requests review.
7. Human updates `VALIDATION.md` with findings/status.
8. Agent resolves issues and appends iteration logs.
9. On approval, agent runs `scripts/agent/create-pr.sh` and archives plan.

## Change Management Rules
- Documentation-first: updates to behavior require docs updates in the same change.
- Iteration-safe: never delete prior iteration details.
- Traceability: every task must link execution plan, validation document, and PR.

## Extension Points
- Run `scripts/agent/bootstrap-project.sh` to refresh stack commands and project roots in `agent/project.env`.
- Adjust scope ownership with `AGENT_STRUCTURE_ROOTS` and `PROJECT_STRUCTURE_ROOTS` in `agent/project.env`.
- Add additional CI jobs in `.github/workflows/ci.yml` once stack is selected.
- Add external tool references in `docs/references/` (`llms.txt` style).
