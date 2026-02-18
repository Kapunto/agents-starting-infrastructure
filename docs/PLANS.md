# PLANS.md

## Why Plans Exist
Execution plans are required repository artifacts. They make agent intent reviewable before code is written and preserve implementation context across sessions.

## Location and Naming
- Active plan path: `docs/exec-plans/active/[task-slug].md`
- Completed plan path: `docs/exec-plans/completed/[task-slug].md`
- Use lowercase kebab-case for `task-slug`.

## Required Plan Format
Use this exact structure.

```markdown
---
task: [task-name]
task-slug: [task-slug]
status: planning | implementing | validating | awaiting-review | completed
created: YYYY-MM-DD
iteration: 1
---

## Task Understanding
[What the agent understood the task to be - in plain language]

## Interpretation Check
[Any ambiguities noted, assumptions made]

## Approach
[How the agent plans to solve it - high level]

## Files to Modify
- [ ] `[agent-structure|project-code]` `path/to/file.ext` - reason

## Test Strategy
[How the agent will validate the change]

## Iteration Log

### Iteration 1
**Status:** [implementing | completed | rejected]
**Feedback received:** -
**Changes made:** -
**Test result:** -
```

## Lifecycle Rules
1. Create the plan before code changes.
2. Start with status `planning`.
3. Change status to `implementing` once work begins.
4. Change status to `validating` while running checks.
5. Change status to `awaiting-review` when handing off to human.
6. Change status to `completed` only after human approval.
7. Move file from `active/` to `completed/` on completion.

## Iteration Rules
- Increment `iteration` in front matter for each review cycle.
- Append a new iteration section; never delete old entries.
- Record concrete outcomes (tests run, failures fixed, decisions made).

## Scope Classification Rules
- Classify every planned file as `agent-structure` or `project-code`.
- Use `scripts/agent/scope-check.sh <path ...>` if ownership is unclear.
- Follow path ownership policy in `docs/SCOPES.md`.
- Keep harness updates and product updates explicit in both plan and commits.

## Quality Bar for Plans
A plan is review-ready when it includes:
- Clear plain-language understanding of the task.
- Explicit assumptions and ambiguities.
- Specific files and reasons.
- Validation strategy with commands and expected outcomes.

## Example Commands Section (Optional)
You may add this section when helpful:

```markdown
## Planned Commands
- `scripts/agent/validate.sh`
- `[stack-specific test command]`
```

## Failure Handling
If implementation diverges from plan:
1. Update the plan before continuing.
2. Note what changed and why in the current iteration log.
3. Re-run tests and capture new results.
