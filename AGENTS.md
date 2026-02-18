# AGENTS.md

You are working in an agent-first repository. This file is your map.

## Your Job
Read this file first. Navigate to the relevant docs. Write a plan. Then implement.

## Start Here Every Time
1. Read `AGENTS.md`.
2. Read `docs/PLANS.md`.
3. Read `agent/README.md` and load `agent/project.env` context.
4. If this is a new project or stack changed, run `scripts/agent/bootstrap-project.sh`.
5. Read `docs/SCOPES.md` for boundary rules.
6. Read only the docs relevant to the task.
7. Create or update an execution plan in `docs/exec-plans/active/`.
8. Implement in small auditable steps.
9. Run validation commands.
10. Write or update `VALIDATION.md`.

## Repo Map
- `ARCHITECTURE.md` - top-level structure and ownership boundaries
- `docs/DESIGN.md` - design principles and decision rules
- `docs/PLANS.md` - execution plan format and lifecycle
- `docs/SCOPES.md` - boundary rules for agent-structure vs project-code
- `docs/CODING_STYLE.md` - language-agnostic coding style expectations
- `docs/QUALITY_SCORE.md` - quality rubric and release bar
- `docs/SECURITY.md` - security baseline and unsafe patterns
- `docs/RELIABILITY.md` - reliability and operability standards
- `docs/design-docs/index.md` - design-doc catalog and verification status
- `docs/design-docs/core-beliefs.md` - agent-first operating beliefs
- `docs/exec-plans/active/` - current plans under implementation
- `docs/exec-plans/completed/` - archived plans for completed tasks
- `docs/exec-plans/tech-debt-tracker.md` - known debt and mitigation plan
- `agent/README.md` - control plane docs and evolution workflow
- `agent/project.env` - project-specific stack profile and commands
- `agent/evolution-log.md` - append-only harness evolution history
- `scripts/agent/bootstrap-project.sh` - detect stack and refresh `agent/project.env`
- `scripts/agent/scope-check.sh` - classify file paths as agent-structure vs project-code
- `scripts/agent/validate.sh` - run tests and linters
- `scripts/agent/create-pr.sh` - create PR after approval
- `.github/PULL_REQUEST_TEMPLATE.md` - PR body contract
- `.github/workflows/ci.yml` - CI entrypoint
- `VALIDATION.md` - shared human-agent validation loop document

## The Required Loop
1. Understand the task and write a plan in `docs/exec-plans/active/[task-slug].md`.
2. Set plan status to `planning`, then move to `implementing` before code changes.
3. Commit each logical step with this format:
   - `[task-slug] step-N: description`
4. Run `scripts/agent/validate.sh` after meaningful changes.
5. Fix failures before asking for review.
6. Write `VALIDATION.md` with:
   - what was built
   - exact numbered test steps
   - expected outcomes
   - current status
7. Wait for human review.
8. Re-read `VALIDATION.md`:
   - if status is `changes-requested`: resolve issues one-by-one, append iteration notes, set status back to `awaiting-review`
   - if status is `approved`: run `scripts/agent/create-pr.sh`

## Commit Convention
- Implementation step: `[task-slug] step-N: short description`
- Iteration step: `[task-slug] iter-M-step-N: short description`
- Validation checkpoint: `[task-slug] validate: tests passing, lint clean`
- Ready for human review: `[task-slug] ready-for-review: validation guide updated`

## Plan Rules
- Never start coding without an execution plan in `docs/exec-plans/active/`.
- In `Files to Modify`, classify each file as `[agent-structure]` or `[project-code]`.
- Keep file lists explicit; each file needs a reason.
- Update the plan when assumptions change.
- Append iteration history; do not overwrite prior iterations.

## Validation Rules
- `VALIDATION.md` is the single source of truth for review state.
- Preserve full history across iterations.
- Use plain language for human test steps.
- Do not set status to `approved` yourself.

## Safety and Scope Rules
- Avoid unrelated refactors while implementing a task.
- If you find out-of-scope issues, log them in `docs/exec-plans/tech-debt-tracker.md`.
- Prefer reversible changes and small commits.
- If requirements are ambiguous, note assumptions in the plan before coding.
- Use `scripts/agent/scope-check.sh` when path ownership is unclear.

## What to Never Do
- Never code before writing a plan.
- Never make one giant commit for all changes.
- Never skip tests or linting.
- Never overwrite iteration history.
- Never assume design intent without checking `docs/DESIGN.md`.
- Never create a PR without `approved` status in `VALIDATION.md`.

## Completion Checklist
Before declaring done, verify all are true:
- [ ] Execution plan exists and is up to date.
- [ ] `agent/project.env` is current for the project stack.
- [ ] Implementation commits follow naming convention.
- [ ] `scripts/agent/validate.sh` completed successfully.
- [ ] `VALIDATION.md` contains human-runnable steps and expected outcomes.
- [ ] Status is `awaiting-review` (or `approved` before PR creation).
- [ ] Execution plan moved to `docs/exec-plans/completed/` when fully done.
