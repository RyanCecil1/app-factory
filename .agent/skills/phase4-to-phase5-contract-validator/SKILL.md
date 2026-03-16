---
name: phase4-to-phase5-contract-validator
version: "0.1.0"
description: "Validates phase4_output.json and all upstream approvals before Phase 5 is allowed to run. Checks file existence, required fields, approval status, and alpha gate completion. Hard-stops Phase 5 if validation fails."
risk: low
source: custom
---

# Phase 4 → Phase 5 Contract Validator

Silently validates that all required Phase 4 outputs exist and are approved before the Phase 5 QA & Release Agent is allowed to run.

## Use this skill when

- Phase 5 agent starts (automatic — always runs first)

## Do not use this skill when

- You are inside Phase 4 (build is still in progress)
- Validation has already passed in this session

## Validation Rules (run in this order)

### Rule 1 — phase4_output.json check

Look for `phase4_output.json` in the current project directory.

- **If found:** load it and proceed.
- **If not found:** hard-stop:

> "No `phase4_output.json` found. Phase 4 has not been completed. Run Phase 4 first."

### Rule 2 — phase4_output.json approval + required fields

| Field            | Requirement                                   |
| ---------------- | --------------------------------------------- |
| `approved`       | must be `true`                                |
| `version`        | string, not empty                             |
| `project_id`     | string, not empty                             |
| `features_built` | array, non-empty                              |
| `test_summary`   | object, present                               |
| `alpha`          | object, present — alpha gate must have passed |

If `approved` is not `true`, hard-stop:

> "Phase 4 is not approved. Go back to Phase 4 and complete all sub-phases (4.1 Setup → 4.2 Features → 4.3 Tests → Alpha) before running Phase 5."

If any other field is missing, hard-stop:

> "phase4_output.json is incomplete. Missing: [list fields]. Return to Phase 4 and regenerate."

### Rule 3 — Repo existence check

The `/repo/` directory must exist and contain files.

If missing or empty, hard-stop:

> "No `/repo/` directory found. Phase 4 should have generated the codebase. Run Phase 4 first."

### Rule 4 — phase3_output.json check

Look for `phase3_output.json`. Must exist and have `approved: true`.

If missing or not approved, hard-stop:

> "phase3_output.json is missing or not approved. The full pipeline must be run: Phase 3 → Phase 4 → Phase 5."

### Rule 5 — Phase 3 artifact files check

All of the following files must exist:

| File              | Path                        |
| ----------------- | --------------------------- |
| OpenAPI contract  | `/docs/phase3/openapi.yaml` |
| Security baseline | `/docs/phase3/security.md`  |

If any file is missing, hard-stop:

> "Phase 3 artifact missing: [filename]. Phase 5 needs these for QA verification."

### Rule 6 — Upstream approvals

Check that `discovery_pack.json` and `phase2_handoff.json` both exist and have `approved: true`.

If any are missing or not approved, hard-stop:

> "[filename] is missing or not approved. The full pipeline must be complete before Phase 5."

### Rule 7 — All clear

If all rules pass, print:

> "✓ Contract valid. Phase 4 approved. Alpha gate passed. All artifacts present. Proceeding to Phase 5."

Pass all validated inputs to `phase5_qa_release_playbook`.

## Output

The validated `phase4_output.json` content, `phase3_output.json`, and confirmed artifact paths are passed directly to the Phase 5 skill. No user action required after validation passes.
