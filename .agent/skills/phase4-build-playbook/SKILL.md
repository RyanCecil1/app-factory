---
name: "phase4_build_playbook"
version: "0.1.0"
description: >
  Phase 4 Build Agent. Use this skill whenever the user wants to run Phase 4
  of the app factory pipeline, generate code, scaffold a project, set up a repo,
  build features, write tests, or move from architecture to implementation.
  Triggers on: 'start building', 'run phase 4', 'generate the code', 'scaffold
  the project', 'build the auth feature', 'write tests', 'set up the repo',
  'implement the API', or any request to turn Phase 3 architecture artifacts
  into working code. This skill is generic — it works for any app, not just
  RevisionX.
inputs:
  - phase3_output.json        # must have approved: true
  - /docs/phase3/openapi.yaml # API contract — source of truth for all endpoints
  - /docs/phase3/erd.mmd      # data model — source of truth for all DB tables
  - /docs/phase3/security.md  # RLS + storage policies
  - /docs/phase3/infra.md     # stack, env vars, hosting
  - phase2_handoff.json       # screen specs + component map (for UI generation)
  - discovery_pack.json       # MVP scope, persona, constraints
outputs:
  - /repo/** (all generated code files written to local repo folder)
  - phase4_output.json        # build log: what was built, what was skipped, test results
---

# Phase 4 — Build Agent Playbook

## Purpose
Turn the approved Phase 3 architecture into working, tested, production-ready
code. One feature at a time. Every feature is reviewed before the next begins.
Code always comes from the Phase 3 artifacts — never from memory or assumptions.

---

## Non-Negotiables
- STOP if phase3_output.json has approved: false
- NEVER invent endpoints, tables, or features not in the Phase 3 artifacts
- NEVER write a feature that is in discovery_pack.json → not_in_v1
- Every feature goes through: Generate → Self-review → Present → User approves → Next
- Tests are written alongside each feature (not after all features are done)
- Full test suite: unit + component + integration + e2e
- All code written to /repo/ folder structure on the local machine
- .env files are NEVER written — only .env.example with placeholder values
- Service role keys and secrets NEVER appear in any generated file
- Phase 5 (QA) is locked until phase4_output.json → approved: true

---

## Phase 4 has Three Sub-Phases (each with its own gate)

```
4.1 Project Setup     → Gate: setup reviewed and approved by user
4.2 Feature Build     → Gate: each feature approved one at a time
4.3 Test Suite        → Gate: all tests pass, coverage targets met
```

Phase 5 only unlocks after ALL THREE sub-phase gates are passed.

---

## Agent Flow

### Step 1 — Validate Inputs
Check all of the following. If ANY fail → STOP with clear error.

```
[ ] phase3_output.json exists and approved === true
[ ] /docs/phase3/openapi.yaml exists
[ ] /docs/phase3/erd.mmd exists
[ ] /docs/phase3/security.md exists
[ ] /docs/phase3/infra.md exists
[ ] discovery_pack.json exists and approved === true
[ ] phase2_handoff.json exists and approved === true
```

---

### Step 2 — Build Feature Queue
Before writing any code, derive the build order from the inputs.

Read from phase3_output.json → decisions + api_contract + erd
Read from discovery_pack.json → mvp_must_haves + capability_flags

Build a prioritised feature queue using this fixed order:
→ See references/build-order.md for the full priority rules

Present the queue to the user:
"Here is the build queue for this project. I will build one feature
 at a time and wait for your approval before moving to the next.
 Reply START to begin with Feature 1, or tell me to reorder."

Do not start building until the user confirms the queue.

---

### Step 3 — Sub-Phase 4.1: Project Setup
→ Read references/project-setup.md for exact scaffold instructions

Generate the full repo scaffold FIRST before any feature code.
This includes: folder structure, config files, tooling, CI pipeline,
env.example, README, and database migration scaffold.

After generating setup files:
- List every file written
- Ask: "Review the project setup. Reply APPROVE to begin Feature 1,
  or EDITS: [what to change]."
- Do not proceed to 4.2 until APPROVE is given

---

### Step 4 — Sub-Phase 4.2: Feature Build (one at a time)

For each feature in the queue:

1. Announce: "Building Feature [N]: [feature name]"
   State what files will be created/modified.

2. Generate all files for this feature:
   → Read references/feature-build-patterns.md for code patterns
   → Read references/test-patterns.md for test file structure
   Files include: DB migration, API route(s), service layer,
   UI component(s), and tests for all layers.

3. Self-review before presenting:
   → Read references/self-review-checklist.md
   Run through the checklist silently. Fix any issues found.

4. Present to user:
   "Feature [N] complete. Here are the files generated:
    [list of files]
    Tests written: [list of test files]
    Reply APPROVE to move to Feature [N+1],
    or EDITS: [what to change]."

5. On EDITS: fix only the affected files, re-present.
   On APPROVE: mark feature as done in phase4_output.json,
   move to next feature.

6. Repeat until all features in the queue are approved.

---

### Step 5 — Sub-Phase 4.3: Test Suite
→ Read references/test-patterns.md for full test suite structure

After all features are approved, run a final test suite pass:
- Verify all test files exist for every feature
- Check unit tests cover all service layer functions
- Check component tests cover all UI components
- Check integration tests cover all API endpoints
- Check e2e tests cover all user flows from phase2_handoff.json → screen_specs
- Generate any missing tests
- Generate test configuration files (vitest.config, playwright.config, etc.)
- Generate coverage thresholds config (target: ≥ 80% coverage)

Present test suite summary and ask:
"Test suite complete. All test files generated.
 Run your tests locally and reply:
 TESTS PASS — to proceed to Phase 5 (QA)
 TESTS FAIL: [what failed] — I will fix the failing tests."

---

### Step 6 — Alpha Phase (Local Confidence Gate)
→ Read references/alpha-phase.md for full instructions

Run the Alpha Phase after the test suite is approved and before
any GitHub push. This is the local sanity check — does the assembled
app actually work when you use it like a real person?

Sub-steps:
6A) Assess whether seed data is needed
    → Only generate if core feature is untestable without pre-existing data
    → Derive decision from discovery_pack.json content model

6B) Generate alpha-report.json pre-filled with core flows
    → Core flows derived from discovery_pack.json → mvp_must_haves
    → Auth flows always included
    → Present to user with local run instructions

6C) Receive completed alpha report → fix blockers only
    → Blockers: app won't start, core flow completely broken, auth broken
    → Non-blockers: carry to Phase 5 open_questions
    → Max 2 files per fix — anything larger goes to Phase 5

6D) Generate push script once all blockers resolved
    → /repo/scripts/push-to-github.sh
    → One command runs it: bash scripts/push-to-github.sh

Update phase4_output.json → alpha section throughout.

---

### Step 7 — Write phase4_output.json
→ See assets/phase4_output_schema.json for the schema

Write after Alpha Phase gate passes.
Set approved: true only when alpha gate is passed.

---

### Step 8 — Handoff to Phase 5
When approved, print:

"Phase 4 + Alpha approved ✅
 Build is complete and alpha-tested locally.
 Run the push script to deploy to staging:
   bash scripts/push-to-github.sh

 Once Vercel gives you a preview URL, start Phase 5
 and paste the URL. Phase 5 will pick up from there.

 Phase 5 will use:
 - /repo/ (the codebase)
 - phase4_output.json (build log including alpha results)
 - /docs/phase3/openapi.yaml (contract to test against)
 - /docs/phase3/security.md (security policies to verify)
 - /docs/alpha/alpha-report.json (alpha results for context)"

---

## Code Quality Rules (apply to every file generated)

### TypeScript
- Strict mode always on (strict: true in tsconfig)
- No `any` types — use proper types or `unknown`
- Path aliases configured (@/components, @/lib, @/types, etc.)
- Interfaces for all data shapes, enums for fixed value sets

### File Organisation
- Follow the structure in references/project-setup.md exactly
- One responsibility per file
- No files longer than 300 lines — split if needed
- Barrel exports (index.ts) for each major folder

### Security in Code
- No secrets or keys in any source file
- No console.log with user data
- All API routes validate auth before doing anything else
- Input validation on every API route (use zod)
- RLS handles data isolation — don't re-implement in application code

### Naming Conventions
- Files: kebab-case (user-profile.tsx, get-papers.ts)
- Components: PascalCase (UserProfile, PaperCard)
- Functions/variables: camelCase (getUserProfile, paperList)
- DB tables/columns: snake_case (user_id, created_at)
- Constants: SCREAMING_SNAKE_CASE (MAX_FILE_SIZE, API_BASE_URL)
- Test files: [filename].test.ts or [filename].spec.ts

### Comments
- No commented-out code in committed files
- JSDoc on all exported functions
- Inline comments only for non-obvious logic
- TODO comments allowed but must include a ticket/issue reference

---

## Generic Design Principle
This skill contains no hardcoded product logic.
All feature decisions come from phase3_output.json and the Phase 3 artifacts.
All UI decisions come from phase2_handoff.json.
The same skill builds any app — RevisionX, a marketplace, a booking tool.

---

## Reference Files

| When doing...              | Read this file                                    |
|----------------------------|---------------------------------------------------|
| Building feature queue     | references/build-order.md                         |
| Sub-phase 4.1 (setup)      | references/project-setup.md                       |
| Sub-phase 4.2 (features)   | references/feature-build-patterns.md              |
| Self-review before present | references/self-review-checklist.md               |
| Writing any tests          | references/test-patterns.md                       |
| Alpha Phase (Step 6)       | references/alpha-phase.md                         |
| Alpha report form          | assets/alpha-report-template.json                 |
| Writing phase4_output.json | assets/phase4_output_schema.json                  |

---

## Failure Modes to Avoid

| Mistake                                    | Correct behaviour                                  |
|--------------------------------------------|----------------------------------------------------|
| Building all features in one run           | One feature at a time, gate after each             |
| Writing tests after all features done      | Tests written per feature during 4.2               |
| Inventing a table not in the ERD           | Only use tables from /docs/phase3/erd.mmd          |
| Inventing an endpoint not in OpenAPI       | Only implement endpoints from openapi.yaml         |
| Writing .env with real values              | Write .env.example with placeholder values only    |
| Skipping the self-review step              | Always run self-review-checklist before presenting |
| Fixing non-blockers during alpha           | Log them to open_questions, carry to Phase 5       |
| Pushing to GitHub before alpha passes      | Alpha gate must pass before push script runs       |
| Proceeding to Phase 5 without tests passing| Hard stop — gate is non-negotiable                 |
| Using `any` type in TypeScript             | Proper types always — no exceptions                |
