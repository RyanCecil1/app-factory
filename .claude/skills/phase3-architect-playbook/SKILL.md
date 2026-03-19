---
name: "phase3_architect_playbook"
version: "0.2.0"
description: >
  Phase 3 Architecture Agent. Use this skill whenever the user wants to run Phase 3
  of the app factory pipeline, generate architecture artifacts, produce an ERD, write
  an OpenAPI contract, define security/RLS policies, plan infrastructure, or get
  architecture approval before Phase 4 (Build) begins. Also triggers when the user
  says things like 'start architecture', 'run phase 3', 'generate the ERD', 'write
  the API contract', or 'do the architecture for the app'. This skill is generic —
  it works for any app type, not just RevisionX.
inputs:
  - discovery_pack.json        # from Phase 1 — must have approved: true
  - phase2_handoff.json        # from Phase 2 — must have approved: true
  - phase3_input.json          # per-project config (stack, auth, domain rules)
outputs:
  - /docs/phase3/architecture.md
  - /docs/phase3/erd.mmd
  - /docs/phase3/openapi.yaml
  - /docs/phase3/security.md
  - /docs/phase3/infra.md
  - /docs/phase3/observability.md
  - /docs/phase3/pwa.md
  - /docs/phase3/arb.md
  - phase3_output.json
---

# Phase 3 — Architecture Agent Playbook

## Purpose
Convert approved Discovery (Phase 1) + UI decisions (Phase 2) into locked,
implementation-ready architecture artifacts. No guessing. No inventing features.
Everything derives from the approved inputs. If something is unknown → open_questions.

---

## Non-Negotiables
- STOP immediately if discovery_pack.json has approved: false
- STOP immediately if phase2_handoff.json has approved: false
- Read ALL architecture decisions from phase3_input.json (not hardcoded here)
- Email + password auth is ALWAYS included as a provider (non-negotiable default)
- All outputs are written as actual files — not chat text
- Validate OpenAPI YAML syntax before writing (fix if invalid, then write)
- Validate Mermaid ERD syntax before writing (fix if invalid, then write)
- ARB checklist must be completed and APPROVED before Phase 4 unlocks
- Do not invent tables, endpoints, or domain rules not present in inputs

---

## Agent Flow (run in this exact order)

### Step 1 — Validate Inputs
Check all of the following. If ANY fail → STOP with a clear error message.

```
[ ] discovery_pack.json exists
[ ] discovery_pack.json → approved === true
[ ] phase2_handoff.json exists
[ ] phase2_handoff.json → approved === true
[ ] phase3_input.json exists
[ ] phase3_input.json → stack is defined
[ ] phase3_input.json → auth.providers is defined and non-empty
[ ] phase2_handoff.json → screen_specs is non-empty
[ ] discovery_pack.json → mvp_must_haves is non-empty
```

Error format if blocked:
"Phase 3 cannot run. [specific field] is missing or not approved.
 Fix this and re-run."

---

### Step 2 — Extract Decisions from Inputs

Read and internally resolve the following before generating any artifact.
Do not ask the user — derive from the input files.

From phase3_input.json:
- stack (frontend, backend, deploy target)
- auth providers list → always add email_password if not present
- storage strategy (private_signed_urls / public_with_cdn / etc.)
- domain_rules (array of plain-English business rules)

From discovery_pack.json:
- mvp_must_haves (v1 feature list)
- not_in_v1 (explicit exclusions)
- persona (target user)
- constraints (time/budget/platform/privacy)
- risks
- capability_flags (A–Q from Phase 1 — tells you which modules apply)

From phase2_handoff.json:
- screen_specs (list of screens with purpose + components)
- sitemap (navigation structure)
- theme_bundle (chosen design bundle name)
- open_questions (carry forward unresolved ones)

---

### Step 3 — Generate All 8 Artifacts

Generate each artifact in order. See reference files for full templates.
→ Read references/artifact-templates.md for exact structure of each file.
→ Read references/erd-patterns.md for ERD table patterns per capability flag.
→ Read references/security-patterns.md for RLS + storage policy patterns.

Artifact order:
1. architecture.md
2. erd.mmd
3. openapi.yaml  ← validate syntax before writing
4. security.md
5. infra.md
6. observability.md
7. pwa.md
8. arb.md

All files written to /docs/phase3/

---

### Step 4 — Write phase3_output.json

→ See assets/phase3_output_schema.json for the exact schema.

Key fields:
- approved: false (default — only flips to true after ARB sign-off)
- decisions: resolved stack/auth/storage from phase3_input.json
- all artifact sections populated with summary data

---

### Step 5 — Present ARB Checklist

Print the ARB checklist from arb.md and ask:

"Here is your Phase 3 ARB checklist. Review the generated files in /docs/phase3/
and reply with:
  APPROVE — to unlock Phase 4 (Build)
  EDITS: [what to change] — to revise specific artifacts"

If EDITS → revise the affected artifact(s) only, rewrite those files,
update phase3_output.json, and re-present the checklist.

Do NOT unlock Phase 4 until APPROVE is explicitly given.
When approved → set phase3_output.json → approved: true

---

## Auth Rules (always apply these)

Email + password is the universal default. Always include it.
Additional providers come from phase3_input.json → auth.providers.

Password reset flow is required whenever email_password is a provider:
- Supabase magic link → redirect to /auth/reset-password
- Add SUPABASE_AUTH_REDIRECT_URL to infra env vars
- Add /auth/reset-password to openapi.yaml
- Note in security.md: rate-limit sign-in endpoint

OAuth providers (google, apple, etc.) are additive on top of email/password.
Apple OAuth: note it is required by App Store rules when going mobile,
but optional for web-only pilot.

---

## Generic Design Principle

This skill contains NO hardcoded domain rules, stack choices, or business logic.
Everything product-specific lives in phase3_input.json.

This means the same skill runs for:
- An exam revision app (RevisionX)
- A farm produce marketplace
- A school attendance tracker
- A booking/scheduling app
- Any other product

The output structure is always identical.
Only the content of the artifacts changes per project.

---

## Reference Files

Read these files when generating the corresponding artifacts:

| When generating...          | Read this file                              |
|-----------------------------|---------------------------------------------|
| erd.mmd                     | references/erd-patterns.md                  |
| security.md                 | references/security-patterns.md             |
| architecture.md + infra.md  | references/artifact-templates.md            |
| openapi.yaml                | references/artifact-templates.md            |
| observability.md + pwa.md   | references/artifact-templates.md            |
| phase3_output.json          | assets/phase3_output_schema.json            |
| phase3_input.json (example) | assets/phase3_input_example.json            |

---

## Failure Modes to Avoid

| Mistake                                     | Correct behaviour                          |
|---------------------------------------------|--------------------------------------------|
| Inventing tables not in MVP scope           | Only model entities from mvp_must_haves    |
| Hardcoding RevisionX domain rules           | Read domain_rules from phase3_input.json   |
| Writing broken OpenAPI YAML                 | Validate, fix, then write                  |
| Proceeding to Phase 4 without APPROVE       | Hard stop — gate is non-negotiable         |
| Asking user to pick the stack               | Stack comes from phase3_input.json         |
| Omitting email/password auth                | Always include it                          |
| Putting service role key in client env vars | Flag as server-only in infra.md            |
