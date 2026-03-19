---
name: phase1-to-phase2-contract-validator
version: "0.1.0"
description: "Validates discovery_pack.json before Phase 2 is allowed to run. Checks file existence, required fields, and approval status. Hard-stops Phase 2 if validation fails."
risk: low
source: custom
---

# Phase 1 → Phase 2 Contract Validator

Silently validates that a complete, approved `discovery_pack.json` exists before the Phase 2 UI Design Agent is allowed to generate anything.

## Use this skill when

- Phase 2 agent starts (automatic — always runs first)
- Any phase transition gate that needs to verify the previous phase output

## Do not use this skill when

- You are inside Phase 1 (discovery is still in progress)
- Validation has already passed in this session

## Validation Rules (run in this order)

### Rule 1 — File check

Look for `discovery_pack.json` in the current project directory.

- **If found:** load it and proceed to Rule 2.
- **If not found:** ask the user:

> "No `discovery_pack.json` found in this project. If you have one from another session, paste it below. Otherwise return to Phase 1 to generate it."

Wait for the user to paste content. Run all remaining rules on the pasted content.

### Rule 2 — Required fields check

The following fields must exist and must not be empty:

| Field               | Requirement                |
| ------------------- | -------------------------- |
| `problem_statement` | string, not empty          |
| `persona`           | string, not empty          |
| `mvp_must_haves`    | array with at least 1 item |
| `not_in_v1`         | array (may be empty)       |
| `constraints`       | present, not empty         |
| `risks`             | present, not empty         |
| `approved`          | boolean, must exist        |

If any field is missing or empty, hard-stop:

> "discovery_pack.json is incomplete. Missing: [list fields]. Return to Phase 1 and regenerate the Discovery Pack."

Do not proceed. Do not attempt to fix the file.

### Rule 3 — Approval check

`approved` must equal `true`.

- **If `false`:** hard-stop:

> "Phase 1 is not approved. Go back to the Phase 1 Discovery Interviewer and reply APPROVE before running Phase 2. I am not designing fanfiction."

- **If `true`:** print:

> "✓ Contract valid. Phase 1 approved. Proceeding to Phase 2."

Pass the loaded `discovery_pack.json` content directly to `phase2_ui_design_playbook` as its input.

## Output

The validated `discovery_pack.json` content is passed directly to the Phase 2 skill. No user action required after validation passes. The user should not even know this validator ran unless something is wrong.
