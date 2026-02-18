# Core Beliefs

## Why This Exists
High-performing agent workflows are an environment design problem. This repository encodes that environment so execution quality does not depend on verbal context.

## Beliefs
1. Context beats prompting
- Reliable outcomes come from discoverable repository artifacts, not clever one-off prompts.

2. Plans are products
- A plan is not scratch space; it is a durable artifact that reduces wasted implementation.

3. Small commits are a control system
- Stepwise commits make review, rollback, and diagnosis tractable.

4. Human approval is a safety boundary
- Agents can implement and self-check; humans decide readiness.

5. Shared documents beat hidden chat state
- `VALIDATION.md` stores the full review loop in one auditable place.

6. Preserve history
- Iteration logs reveal why prior attempts failed and prevent repeated mistakes.

7. Tooling should be replaceable
- Workflow contract is stable even as model vendors and stack tools change.

## Non-Negotiables
- No coding before a plan exists.
- No final handoff without validation instructions.
- No auto-approval by agents.
- No hidden assumptions; write them down.

## Practical Implications
- Prefer plain language in review docs.
- Use templates to reduce ambiguity.
- Keep AGENTS instructions concise and navigational.
