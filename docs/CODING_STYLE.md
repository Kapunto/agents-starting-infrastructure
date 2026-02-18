# CODING_STYLE.md

## Scope
Language-agnostic rules for code and documentation changes in this repository.

## General Rules
1. Prefer clarity over cleverness.
2. Keep functions and modules focused on one responsibility.
3. Choose descriptive names; avoid abbreviations unless standard.
4. Keep diffs small and purposeful.
5. Remove dead code and commented-out blocks.

## Structure
- Separate pure logic from side effects when possible.
- Keep public interfaces minimal and explicit.
- Avoid hidden global state.

## Error Handling
- Fail fast on invalid inputs.
- Return actionable error messages.
- Do not swallow errors silently.
- Preserve root cause when rethrowing/wrapping.

## Testing Expectations
- Add or update tests for any behavior change.
- Cover success path and at least one failure/edge path.
- Keep tests deterministic and isolated.

## Logging and Diagnostics
- Log state transitions and failures, not noise.
- Never log secrets or sensitive payloads.

## Documentation
- Update docs in the same task when behavior changes.
- Use plain language in human-facing docs.

## Review Checklist
- [ ] Names are clear and intent-revealing.
- [ ] Error paths are explicit and tested.
- [ ] Tests cover changed behavior.
- [ ] Docs are updated with code.
- [ ] No obvious security or reliability regressions.
