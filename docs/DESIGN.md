# DESIGN.md

## Intent
This template optimizes for reliable human-agent collaboration. Design choices prioritize traceability, small reversible steps, and fast feedback over speed-at-all-costs.

## Core Principles
1. Plan before code
- Every task starts with an execution plan committed to the repo.
- No implementation begins before the plan exists.

2. Progressive disclosure
- Keep top-level instructions concise; place details in focused docs.
- Agents should navigate intentionally, not pattern-match huge monoliths.

3. Small auditable increments
- One logical change per commit.
- Clear commit messages with task and step context.

4. Validation as a first-class artifact
- Human review instructions live in `VALIDATION.md`.
- Iteration history is preserved for debugging and accountability.

5. Single source of truth per concern
- Standards in `docs/`.
- Task plan in `docs/exec-plans/active/`.
- Review state in `VALIDATION.md`.

6. Stack-agnostic by default
- No framework-specific assumptions in core workflow.
- Validation and CI are extensible through environment variables and project commands.

## Decision Heuristics
When tradeoffs appear, use this order:
1. Correctness and security
2. Observability and debuggability
3. Simplicity and maintainability
4. Performance
5. Development speed

## Documentation Rules
- Any workflow or behavior change must include doc updates in the same task.
- Prefer append-only logs for execution and validation history.
- Use plain language for human-facing validation instructions.

## Anti-Patterns
- Giant AGENTS files with mixed stale and active rules.
- Coding without a committed plan.
- Large undifferentiated commits.
- Hidden review context in chat history instead of repository artifacts.

## Definition of Done (Template Tasks)
A workflow task is done when:
- Execution plan exists, is current, and has iteration log updates.
- Code and docs changes are committed in logical steps.
- Validation script passes (or known exceptions are documented).
- `VALIDATION.md` is complete and status is appropriate.
- Plan is archived in `docs/exec-plans/completed/` once approved.
