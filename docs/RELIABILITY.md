# RELIABILITY.md

## Objective
Ensure predictable behavior under normal and failure conditions.

## Standards
1. Deterministic behavior
- Avoid time/order-dependent behavior unless intentional and documented.

2. Graceful failure
- Fail with clear errors and preserve data integrity.

3. Idempotency where relevant
- Repeated operations should avoid duplicate side effects when possible.

4. Timeouts and retries
- External calls should use sane timeouts.
- Retries must be bounded and safe.

5. Backward compatibility
- Prefer additive changes; document breaking changes explicitly.

## Operational Readiness
- Add health checks where relevant.
- Include logs needed for debugging production issues.
- Document rollback strategy for risky changes.

## Reliability Checklist
- [ ] Failure modes identified and tested.
- [ ] External calls use timeout strategy.
- [ ] Critical paths have sufficient diagnostics.
- [ ] Breaking behavior changes are documented.
