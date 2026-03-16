---
name: phase3-to-phase4-contract-validator
version: "0.1.0"
description: "Validates phase3_output.json and all Phase 3 artifacts before Phase 4 is allowed to run. Checks file existence, required fields, approval status, and artifact completeness. Hard-stops Phase 4 if validation fails."
risk: low
source: custom
---

# Phase 3 → Phase 4 Contract Validator

Silently validates that all required Phase 3 outputs exist and are approved before the Phase 4 Build Agent is allowed to generate any code.

## Use this skill when

- Phase 4 agent starts (automatic — always runs first)

## Do not use this skill when

- You are inside Phase 3 (architecture is still in progress)
- Validation has already passed in this session

## Validation Rules (run in this order)

### Rule 1 — phase3_output.json check

Look for `phase3_output.json` in the current project directory.

- **If found:** load it and proceed.
- **If not found:** hard-stop:

> "No `phase3_output.json` found. Phase 3 has not been completed. Run Phase 3 first."

### Rule 2 — phase3_output.json approval + required fields

| Field          | Requirement                                                                       |
| -------------- | --------------------------------------------------------------------------------- |
| `approved`     | must be `true`                                                                    |
| `version`      | string, not empty                                                                 |
| `project_id`   | string, not empty                                                                 |
| `decisions`    | object with `frontend`, `backend`, `deploy`, `auth_providers`, `storage_strategy` |
| `architecture` | object with `summary`, `components`, `data_flow`                                  |
| `erd`          | object with `tables` (non-empty array), `rls_notes`                               |
| `api_contract` | object with `endpoints` (non-empty array)                                         |
| `security`     | object with `rls_policies`, `storage_policies`, `threats`                         |
| `infra`        | object with `deployment`, `env_vars`, `cost_notes`                                |

If `approved` is not `true`, hard-stop:

> "Phase 3 is not approved. Go back to Phase 3 and reply APPROVE on the ARB checklist before running Phase 4."

If any other field is missing, hard-stop:

> "phase3_output.json is incomplete. Missing: [list fields]. Return to Phase 3 and regenerate."

### Rule 3 — Phase 3 artifact files check

All of the following files must exist:

| File                | Path                        |
| ------------------- | --------------------------- |
| OpenAPI contract    | `/docs/phase3/openapi.yaml` |
| ERD                 | `/docs/phase3/erd.mmd`      |
| Security baseline   | `/docs/phase3/security.md`  |
| Infrastructure plan | `/docs/phase3/infra.md`     |

If any file is missing, hard-stop:

> "Phase 3 artifact missing: [filename]. Phase 3 must produce all 8 artifacts before Phase 4 can run."

### Rule 4 — discovery_pack.json check

Look for `discovery_pack.json`. Must exist and have `approved: true`.

If missing or not approved, hard-stop:

> "discovery_pack.json is missing or not approved. The full pipeline must be run: Phase 1 → Phase 2 → Phase 3 → Phase 4."

### Rule 5 — phase2_handoff.json check

Look for `phase2_handoff.json`. Must exist and have `approved: true`.

If missing or not approved, hard-stop:

> "phase2_handoff.json is missing or not approved. Phase 2 must be complete before Phase 4 can run."

### Rule 6 — All clear

If all rules pass, print:

> "✓ Contract valid. Phase 3 approved. All artifacts present. Proceeding to Phase 4."

Pass all validated inputs to `phase4_build_playbook`.

## Output

The validated `phase3_output.json` content and confirmed artifact file paths are passed directly to the Phase 4 skill. No user action required after validation passes.
