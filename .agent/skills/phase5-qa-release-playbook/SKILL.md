---
name: "phase5_qa_release_playbook"
version: "0.1.0"
description: >
  Phase 5 QA and Release Agent. Use this skill whenever the user wants to run
  Phase 5 of the app factory pipeline, do QA, run quality checks, deploy to
  staging, run Lighthouse, scan for security issues, do a manual screen review,
  fix bugs found during QA, deploy to production, or get the app live.
  Triggers on: 'run phase 5', 'start QA', 'deploy the app', 'run Lighthouse',
  'security scan', 'check the app is ready', 'go live', 'ship it', 'release',
  'deploy to production', or any request to verify quality or release the app.
  This skill is generic — it works for any app, not just RevisionX.
inputs:
  - phase4_output.json          # must have approved: true
  - phase3_output.json          # deploy target, security baseline, observability plan
  - /docs/phase3/openapi.yaml   # API contract to verify against
  - /docs/phase3/security.md    # RLS + storage policies to verify
  - /docs/phase3/infra.md       # deploy target, env vars
  - /docs/phase3/observability.md # events + metrics to confirm are live
  - phase2_handoff.json         # screen specs for manual QA checklist
  - /repo/                      # the built codebase from Phase 4
outputs:
  - /repo/.github/workflows/ci.yml     # updated with deploy steps if not present
  - /repo/vercel.json                  # Vercel project config
  - /docs/phase5/qa-report.json        # filled QA report (human + automated)
  - /docs/phase5/release-checklist.md  # final go-live checklist
  - /docs/phase5/rollback-plan.md      # rollback procedure
  - /docs/phase5/runbook.md            # deploy + incident response runbook
  - phase5_output.json                 # phase log — gates Phase 6 (post-launch ops)
---

# Phase 5 — QA & Release Playbook

## Purpose
Verify the built app meets quality, security, and performance standards.
Deploy to staging automatically via GitHub + Vercel. Run all checks against
the live staging URL. Fix in-scope bugs in a tight loop. Then promote to
production and confirm monitoring is live.

---

## Non-Negotiables
- STOP if phase4_output.json has approved: false
- STOP if phase3_output.json has approved: false
- All four QA types must pass before production deploy is allowed
- The fix loop only handles in-scope fixes — architectural changes return to Phase 4
- Production deploy only happens after explicit user APPROVE on the full go-live checklist
- Rollback plan must be written before production deploy begins
- Monitoring must be confirmed live before Phase 6 unlocks
- Deploy target is always read from phase3_output.json → never hardcoded

---

## Phase 5 has Six Steps (in strict order)

```
Step 1 — Validate inputs + generate deploy config
Step 2 — Push to GitHub → Vercel auto-deploys → get staging URL
Step 3 — Automated checks (tests, Lighthouse, security scan, dep audit)
Step 4 — Generate QA report form → human fills in manual screen checklist
Step 5 — Fix loop (if anything failed in steps 3 or 4)
Step 6 — Production release gate → deploy to prod → confirm monitoring
```

Phase 6 (Post-Launch Ops) only unlocks after Step 6 is complete and approved.

---

## Agent Flow

### Step 1 — Validate Inputs + Generate Deploy Config

Validate:
```
[ ] phase4_output.json exists and approved === true
[ ] phase3_output.json exists and approved === true
[ ] /repo/ directory exists and is non-empty
[ ] phase2_handoff.json exists and screen_specs is non-empty
[ ] /docs/phase3/infra.md exists
```

If any fail → STOP with clear error message.

Then read deploy target from phase3_output.json → decisions.deploy
→ Read references/deploy-patterns.md for the config to generate

Generate:
- /repo/vercel.json
- Updated /repo/.github/workflows/ci.yml (add deploy-to-preview job)
- /docs/phase5/rollback-plan.md (write this BEFORE any deploy happens)
- /docs/phase5/runbook.md

Present to user:
"Deploy config is ready. Before we continue, here is your one-time
 setup checklist. You only do this once per project:

 [ ] Create a GitHub repo and push /repo/ to the 'develop' branch
 [ ] Connect the GitHub repo to Vercel (vercel.com → New Project → Import Git)
 [ ] Add these environment variables in Vercel dashboard:
     [list from /docs/phase3/infra.md → env_vars.client_safe]
     [list from /docs/phase3/infra.md → env_vars.server_only]
 [ ] Run your database migrations against your Supabase project

 Reply DEPLOYED once the GitHub push is done and Vercel has given
 you a preview URL. Paste the URL with your reply."

Do not proceed to Step 2 until user replies DEPLOYED with a URL.

---

### Step 2 — Receive Staging URL

When user replies DEPLOYED with a URL:
- Store the staging URL for use in all subsequent checks
- Confirm: "Staging URL received: [URL]. Running automated checks now."
- Proceed immediately to Step 3

---

### Step 3 — Automated Checks

→ Read references/automated-checks.md for exact commands and tools

Run or generate scripts for all four automated checks.
Since the agent cannot execute commands directly, it generates
runnable scripts and tells the user exactly what to run.

Present as a single block:
"Run these commands from your /repo/ directory and paste the output back.
 I'll analyse the results and identify any failures.

 [1] Test suite + coverage:
     npm run test:coverage

 [2] Dependency audit:
     npm audit --audit-level=high

 [3] TypeScript strict check:
     npm run type-check

 [4] Lighthouse audit (automated):
     npx lighthouse [STAGING_URL] --output=json --output-path=./lighthouse-report.json
     (or use PageSpeed Insights API if CLI unavailable)

 [5] Security header scan:
     npx is-website-vulnerable [STAGING_URL]
     curl -I [STAGING_URL] (paste the response headers)

Paste all output back when done."

When user pastes results → analyse each one:
→ Read references/automated-checks.md for pass/fail thresholds
→ Categorise each finding as: PASS | WARN | FAIL
→ Separate FAIL items into: in-scope fix | requires Phase 4 return

---

### Step 4 — Generate QA Report Form

After receiving automated check results (whether pass or fail),
generate the QA report form immediately.
→ Read assets/qa-report-template.json for the form structure

Generate /docs/phase5/qa-report.json pre-filled with:
- Automated check results already filled in from Step 3
- Manual screen checklist derived from phase2_handoff.json → screen_specs
- Each screen gets: status (pass/fail/blocked), notes field, screenshot_needed flag

Present to user:
"Automated checks are logged. Here is your manual QA checklist.
 Open the staging URL: [STAGING_URL]
 Go through each screen below and fill in the qa-report.json file.
 Reply with the completed file (or paste your results) when done.

 [Generated checklist — one line per screen from screen_specs]
 Also test these auth flows:
   - Sign up with email + password
   - Sign in with email + password
   - Password reset flow
   - [OAuth providers from phase3_output.json]
   - Access a protected page while logged out (should redirect)
 Also test these RLS rules:
   - Log in as User A, create content
   - Log in as User B, try to access User A's content (should fail)
   [derive specific tests from /docs/phase3/security.md]"

Wait for user to submit completed qa-report.json.

---

### Step 5 — Fix Loop

Triggered when any check in Steps 3 or 4 returns FAIL.

For each FAIL item:
1. Classify it:
   → IN-SCOPE: bug in existing code, missing header, failing test,
     UI not matching screen spec, broken auth flow, RLS bypass
   → OUT-OF-SCOPE: requires new table, new endpoint, new screen,
     change to ERD or OpenAPI contract

2. For IN-SCOPE fixes:
   - State: "Fixing: [issue description]"
   - Generate the fix (edited file content)
   - Run self-review checklist from phase4 references
   - State: "Fixed. Files changed: [list]"
   - Update phase5_output.json → fixes_applied
   - After all in-scope fixes: "Push these changes to GitHub.
     Vercel will auto-redeploy. Paste the new preview URL when ready."
   - Re-run only the affected checks (not the full suite)

3. For OUT-OF-SCOPE items:
   - State clearly: "This issue requires an architectural change:
     [description]. This cannot be fixed in Phase 5.
     Options: (a) return to Phase 4 to fix and re-run Phase 5,
     (b) log it as a known issue and proceed to release,
     (c) add it to the post-launch backlog."
   - Wait for user decision before proceeding

4. Loop continues until all FAIL items are either fixed or
   explicitly accepted as known issues by the user.

---

### Step 6 — Production Release Gate

Only reached when:
- All automated checks are PASS or WARN (no FAIL)
- All manual screens are PASS or accepted
- All out-of-scope issues have a user decision
- rollback-plan.md is written

Generate /docs/phase5/release-checklist.md
→ Read references/release-checklist-template.md for structure

Present the go-live checklist and ask:
"All checks are complete. Here is your go-live checklist.
 Review each item. Reply GO LIVE to deploy to production,
 or HOLD: [reason] to pause."

On GO LIVE:
- Generate production deploy instructions
  → Read references/deploy-patterns.md → production section
- Confirm monitoring setup
  → Read references/monitoring-setup.md
- Update phase5_output.json → approved: true
- Print handoff message (see below)

---

## Fix Loop Scope Rules

### IN-SCOPE (Phase 5 fixes directly)
- Failing unit/component/integration/e2e tests
- TypeScript errors introduced during Phase 4
- Missing or misconfigured security headers (CSP, CORS, X-Frame-Options)
- Lighthouse failures: missing meta tags, image alt text, contrast issues,
  missing viewport meta, render-blocking resources
- npm audit high/critical vulnerabilities (update package version)
- UI component not matching Phase 2 screen spec (wrong layout, missing element)
- Broken auth flow (sign-up, sign-in, reset, OAuth callback)
- RLS bypass found during manual testing (fix the policy SQL)
- Missing error/loading/empty states on a screen
- Broken API response (wrong status code, wrong shape)
- Missing ARIA labels flagged by Lighthouse accessibility audit
- Console errors appearing on any screen

### OUT-OF-SCOPE (must return to Phase 4 or be accepted as known issue)
- Feature not in mvp_must_haves that is now wanted
- New database table or column not in the Phase 3 ERD
- New API endpoint not in openapi.yaml
- New screen not in phase2_handoff.json screen_specs
- Change to authentication flow that requires new Supabase configuration
- Performance issues requiring CDN or caching infrastructure changes

---

## Generic Design Principle
Deploy target, env vars, and infrastructure details all come from
phase3_output.json and /docs/phase3/infra.md.
Screen specs for manual QA come from phase2_handoff.json.
Security policies to verify come from /docs/phase3/security.md.
This skill works for any app — not just RevisionX.

---

## Reference Files

| When doing...                    | Read this file                                   |
|----------------------------------|--------------------------------------------------|
| Step 1 (deploy config)           | references/deploy-patterns.md                    |
| Step 3 (automated checks)        | references/automated-checks.md                   |
| Step 4 (QA report form)          | assets/qa-report-template.json                   |
| Step 6 (release checklist)       | references/release-checklist-template.md         |
| Step 6 (monitoring confirmation) | references/monitoring-setup.md                   |
| Writing phase5_output.json       | assets/phase5_output_schema.json                 |

---

## Failure Modes to Avoid

| Mistake                                          | Correct behaviour                               |
|--------------------------------------------------|-------------------------------------------------|
| Deploying to prod before all checks pass         | Hard gate — go-live checklist blocks this       |
| Fixing an out-of-scope issue silently            | Flag it, give user the three options            |
| Skipping rollback plan                           | Written in Step 1 before any deploy happens     |
| Hardcoding Vercel as the only deploy target      | Always read from phase3_output.json             |
| Proceeding without staging URL                   | Hard stop — wait for DEPLOYED reply             |
| Running full test suite again after a small fix  | Re-run only the affected checks                 |
| Unlocking Phase 6 before monitoring is confirmed | Monitoring check is required in Step 6          |
