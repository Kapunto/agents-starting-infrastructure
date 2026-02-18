# QUALITY_SCORE.md

## Purpose
Define a shared quality rubric for agent-produced changes.

## Scoring Model
Score each dimension from 0 to 3.
- 0 = unacceptable
- 1 = needs major work
- 2 = acceptable
- 3 = strong

## Dimensions
1. Correctness
- Behavior matches requirements and edge cases are handled.

2. Maintainability
- Code is readable, modular, and easy to extend.

3. Test Coverage
- Changes include meaningful tests and passing results.

4. Security
- No obvious vulnerabilities or secret handling issues.

5. Reliability
- Failure modes are handled and system remains predictable.

6. Traceability
- Plan, commits, validation document, and PR are linked and coherent.

## Quality Gates
- Minimum per-dimension score: 2
- Minimum overall average: 2.2
- Any dimension below 2 blocks approval.

## Usage
- Agent performs self-assessment before `ready-for-review`.
- Human uses this rubric during validation to request changes.
