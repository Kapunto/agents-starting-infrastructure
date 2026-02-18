---
task: template-bootstrap
status: awaiting-review
iteration: 2
last-updated: 2026-02-18
---

# Validation: AI Agent Harness Template Repository

## What was built
A complete agent-first repository template was scaffolded with docs, process contracts, CI, and helper scripts. It now includes an `agent/` control plane that auto-detects project stack commands and separates harness files from project implementation files.

## How to test

1. Verify required structure exists.
   -> Expected: folders and files from the PRD are present (including docs, scripts, .github, and root docs).
   -> Result: [human fills this in]

2. Generate project profile.
   -> Command: `scripts/agent/bootstrap-project.sh`
   -> Expected: `agent/project.env` is updated with detected stack info and command defaults.
   -> Result: [human fills this in]

3. Run validation script.
   -> Command: `scripts/agent/validate.sh`
   -> Expected: script uses values from `agent/project.env` (or env overrides) and reports pass/fail clearly.
   -> Result: [human fills this in]

4. Check scope classification.
   -> Command: `scripts/agent/scope-check.sh AGENTS.md src/main.ts docs/PLANS.md`
   -> Expected: agent files are marked `agent-structure`; app paths are marked `project-code`.
   -> Result: [human fills this in]

5. Verify PR gate behavior.
   -> Command: `scripts/agent/create-pr.sh`
   -> Expected: script refuses PR creation unless `status` in this file is `approved`.
   -> Result: [human fills this in]

6. Check docs usability.
   -> Expected: AGENTS instructions point to focused docs, and plan/validation templates are clear enough for immediate use.
   -> Result: [human fills this in]

## Issues Found
*Fill in any problems below. Be specific - the agent will address each one.*

- [ ] Issue 1: [describe the problem]
- [ ] Issue 2: [describe the problem]

## Status
<!-- Change to 'approved' when satisfied, 'changes-requested' when issues are noted -->
`awaiting-review`

---

## Iteration Log

### Iteration 1
**Agent summary of changes:**
Scaffolded the complete template repository based on PRD requirements, including docs, plan/validation process, PR template, CI workflow, and stack-agnostic scripts.

**Issues addressed:**
- Issue 1: n/a
- Issue 2: n/a

**Re-test results:**
- Step 1: Structure created
- Step 2: Validation script syntax checked
- Step 3: PR gate logic implemented

### Iteration 2
**Agent summary of changes:**
Added a project-adaptive mechanism: `agent/project.env`, `agent/evolution-log.md`, stack bootstrap script, scope classification script, and documentation updates that enforce separation of agent-structure versus project-code work.

**Issues addressed:**
- Issue 1: Added explicit scope boundaries and classification tooling.
- Issue 2: Added automatic profile generation for stack-dependent test/lint commands.

**Re-test results:**
- Step 1: Bootstrap profile generation works.
- Step 2: Scope classification returns expected categories.
- Step 3: Validation script still passes with profile/default flow.

---
<!-- Agent appends new iterations below - does not overwrite above -->
