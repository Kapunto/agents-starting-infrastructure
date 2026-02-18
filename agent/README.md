# Agent Control Plane

This directory contains harness state and configuration that the agent may evolve per project.

## Why this exists
It separates workflow infrastructure from application implementation code.

- Agent structure files define how work is planned, validated, and reviewed.
- Project code files define the actual product behavior.

## Files
- `agent/project.env`
  - Project-specific command and scope profile used by `scripts/agent/*.sh`.
  - Generated/updated by `scripts/agent/bootstrap-project.sh`.
- `agent/evolution-log.md`
  - Append-only history of profile refreshes and harness evolution.

## Update Workflow
1. Run `scripts/agent/bootstrap-project.sh` at project start.
2. Re-run when stack, commands, or repository layout changes.
3. Use `scripts/agent/scope-check.sh <path ...>` to classify changes as:
   - `agent-structure`
   - `project-code`
   - `unclassified`

## Rule
Do not mix infrastructure changes and product implementation changes in one opaque commit.
