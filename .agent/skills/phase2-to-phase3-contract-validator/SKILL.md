---
name: phase2-to-phase3-contract-validator
version: "0.1.0"
description: "Validates phase2_handoff.json and discovery_pack.json before Phase 3 is allowed to run. Checks file existence, required fields, approval status, and schema compliance. Hard-stops Phase 3 if validation fails."
risk: low
source: custom
---

# Phase 2 → Phase 3 Contract Validator

Silently validates that all required inputs exist and are approved before the Phase 3 Architecture Agent is allowed to generate anything.

## Use this skill when

- Phase 3 agent starts (automatic — always runs first)

## Do not use this skill when

- You are inside Phase 2 (design is still in progress)
- Validation has already passed in this session

## Validation Rules (run in this order)

### Rule 1 — discovery_pack.json check

Look for `discovery_pack.json` in the current project directory.

- **If found:** load it and proceed.
- **If not found:** ask the user:

> "No `discovery_pack.json` found in this project. If you have one from another session, paste it below. Otherwise return to Phase 1 to generate it."

Wait for paste. Run remaining rules on pasted content.

### Rule 2 — discovery_pack.json required fields

The following fields must exist and must not be empty:

| Field               | Requirement                |
| ------------------- | -------------------------- |
| `problem_statement` | string, not empty          |
| `persona`           | string, not empty          |
| `mvp_must_haves`    | array with at least 1 item |
| `not_in_v1`         | array (may be empty)       |
| `constraints`       | present, not empty         |
| `risks`             | present, not empty         |
| `approved`          | must be `true`             |

If `approved` is not `true`, hard-stop:

> "Phase 1 is not approved. Go back to Phase 1 and reply APPROVE before running Phase 3."

If any other field is missing, hard-stop:

> "discovery_pack.json is incomplete. Missing: [list fields]. Return to Phase 1 and regenerate."

### Rule 3 — phase2_handoff.json check

Look for `phase2_handoff.json` in the current project directory.

- **If found:** load it and proceed.
- **If not found:** ask the user:

> "No `phase2_handoff.json` found in this project. If you have one from another session, paste it below. Otherwise return to Phase 2."

### Rule 4 — phase2_handoff.json required fields

Validate against the contract in `assets/phase2_handoff_contract.json`.

Required fields:

| Field           | Requirement                |
| --------------- | -------------------------- |
| `approved`      | must be `true`             |
| `project_id`    | string, not empty          |
| `theme_bundle`  | string, not empty          |
| `screen_specs`  | array with at least 1 item |
| `sitemap`       | array, present             |
| `component_map` | array, present             |

If `approved` is not `true`, hard-stop:

> "Phase 2 is not approved. Go back to Phase 2 and reply APPROVE before running Phase 3."

If any other field is missing, hard-stop:

> "phase2_handoff.json is incomplete. Missing: [list fields]. Return to Phase 2 and regenerate."

### Rule 5 — phase3_input.json check

Look for `phase3_input.json` in the current project directory.

- **If found:** load it and proceed.
- **If not found:** hard-stop:

> "No `phase3_input.json` found. This file contains your project-specific stack, auth, and domain config. See `assets/phase3_input_example.json` in the phase3-architect-playbook skill for the template. Create one for your project and re-run."

Required fields:

| Field            | Requirement                                 |
| ---------------- | ------------------------------------------- |
| `stack`          | object with `frontend`, `backend`, `deploy` |
| `auth.providers` | array with at least 1 item                  |

If any field is missing, hard-stop:

> "phase3_input.json is incomplete. Missing: [list fields]. See the example template and fill in the required values."

### Rule 6 — All clear

If all rules pass, print:

> "✓ Contract valid. Phase 1 approved. Phase 2 approved. Phase 3 inputs loaded. Proceeding."

Pass all three validated files to `phase3_architect_playbook` as input.

## Output

The validated content from `discovery_pack.json`, `phase2_handoff.json`, and `phase3_input.json` is passed directly to the Phase 3 skill. No user action required after validation passes.
