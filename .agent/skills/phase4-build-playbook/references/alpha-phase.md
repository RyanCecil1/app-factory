# Alpha Phase Reference

Use this file when executing the Alpha Phase (Step 6 of Phase 4 agent flow).
The Alpha Phase runs after the test suite passes and before the GitHub push.
Its only job: confirm the app is runnable and coherent enough to show to others.

---

## Purpose and Scope

Alpha is a local confidence gate. Not a second build. Not a repeat of testing.

**In scope:**
- Getting the app running locally without errors
- Seed data generation (only if core feature is untestable without it)
- A fast human walkthrough of core flows
- Fixing blockers only — nothing cosmetic, nothing minor
- Generating the push script for GitHub

**Not in scope:**
- Lighthouse audits (need a deployed URL — Phase 5)
- Security header scans (Phase 5)
- Re-running the full test suite (already done in Sub-phase 4.3)
- Exhaustive screen-by-screen review (Phase 5 beta)
- Performance analysis (Phase 5)

If something found in alpha would take more than two files to fix,
it goes to the Phase 5 fix loop — not here.

---

## Step 6A — Assess Seed Data Need

Before generating the alpha report form, make one decision:
does this app need seed data to be testable at all?

**Generate seed data if ALL of these are true:**
1. `discovery_pack.json → content_model.has_global_content === true`
   OR the MVP's core feature requires pre-existing data to function
2. There is no user flow that creates the required data from scratch
3. Without the data, the first screen the user sees is completely empty
   with nothing to interact with

**Do NOT generate seed data if:**
- The core flow involves the user creating content (marketplace listing,
  writing a note, booking a slot, uploading a file)
- The app is testable by signing up and performing actions

**If seed data is needed**, generate:
`supabase/seed.sql` — realistic but obviously fake data

```sql
-- Alpha Seed Data — [PROJECT_NAME]
-- Run this in Supabase SQL Editor for local/staging testing only
-- DO NOT run in production

-- [Derive table and column names from /docs/phase3/erd.mmd]
-- [Derive data shape from discovery_pack.json domain_rules]
-- Insert 3-5 rows per core entity — enough to test, not overwhelming

-- Example pattern:
INSERT INTO [core_entity_table] (id, [columns], is_global, created_at)
VALUES
  (uuid_generate_v4(), [realistic fake values], true, NOW()),
  (uuid_generate_v4(), [realistic fake values], true, NOW()),
  (uuid_generate_v4(), [realistic fake values], true, NOW());
```

Rules for seed data:
- Realistic but obviously fake (no real names, real emails, real content)
- Enough rows to test pagination if the UI shows lists (minimum 5-8 rows)
- Cover different states if relevant (e.g. published + draft, active + expired)
- Never use real user IDs — use uuid_generate_v4()
- Add a comment at the top: "Alpha/staging seed data — DO NOT run in production"

---

## Step 6B — Generate Alpha Report Form

Generate `/docs/alpha/alpha-report.json` pre-filled with:
- Project name and date
- Core flows derived from `discovery_pack.json → mvp_must_haves`
- Screens derived from `phase2_handoff.json → screen_specs`
  (only screens that cover core flows — not every screen)

→ See `assets/alpha-report-template.json` for the exact form structure

Present to user:
"The Alpha Phase is ready. Before we push to GitHub, let's run the
 app locally and verify it works end to end.

 [If seed data was generated:]
 First, run the seed data in your Supabase SQL Editor:
 File: supabase/seed.sql

 Then start the app:
   npm run dev
   Open: http://localhost:3000

 Work through the alpha-report.json form in /docs/alpha/
 Test each core flow listed and fill in the status fields.
 This should take 10-15 minutes.

 Reply with your completed alpha-report.json (or paste the results)
 when done."

---

## Step 6C — Analyse Alpha Report + Fix Blockers

When user returns the completed form:

1. Read every item with status: "fail" or "blocked"

2. Classify each:

   BLOCKER (fix in Alpha Phase):
   - App won't start (npm run dev fails)
   - Migration errors preventing DB connection
   - Core flow completely broken (can't complete the primary user journey)
   - Auth completely broken (can't sign in or sign up at all)
   - Blank white screen on a core page
   - Console error that prevents the page rendering

   NON-BLOCKER (log and carry to Phase 5):
   - UI looks slightly wrong but is functional
   - Minor text errors or copy issues
   - A secondary feature not working (only core flows matter in alpha)
   - Slow load time (Phase 5 Lighthouse will catch this)
   - Anything requiring more than 2 files to fix

3. For each BLOCKER:
   - State: "Fixing blocker: [description]"
   - Generate the fix (1-2 files maximum)
   - State: "Fixed. File changed: [filename]"
   - Ask user to re-test that specific flow only (not the whole form)

4. For each NON-BLOCKER:
   - Add to `phase4_output.json → open_questions` with note "Found in alpha — carry to Phase 5"
   - Do not attempt to fix

5. When all blockers are resolved (or none exist):
   - Update `phase4_output.json → alpha.status` to "passed"
   - Proceed to Step 6D

---

## Step 6D — Generate Push Script

Generate `/repo/scripts/push-to-github.sh`:

```bash
#!/bin/bash
# Alpha gate passed — push to GitHub to trigger Vercel deployment
# Run from the root of your /repo/ directory
# Usage: bash scripts/push-to-github.sh

set -e  # Exit on any error

echo "🚀 Pushing [PROJECT_NAME] to GitHub..."

# Initialise git if not already done
if [ ! -d ".git" ]; then
  git init
  echo "✅ Git initialised"
fi

# Stage all files
git add .

# Commit with timestamp
COMMIT_MSG="feat: alpha-approved build — $(date '+%Y-%m-%d %H:%M')"
git commit -m "$COMMIT_MSG"

echo "✅ Changes committed: $COMMIT_MSG"

# Check if remote exists, add if not
if ! git remote get-url origin > /dev/null 2>&1; then
  echo ""
  echo "⚠️  No GitHub remote found."
  echo "Create a GitHub repo and run:"
  echo "  git remote add origin https://github.com/[your-username]/[repo-name].git"
  echo "Then re-run this script."
  exit 1
fi

# Push to develop branch
git branch -M develop 2>/dev/null || git checkout -b develop 2>/dev/null || true
git push -u origin develop

echo ""
echo "✅ Pushed to GitHub (develop branch)"
echo "📦 Vercel will now auto-deploy a preview."
echo "   Check your Vercel dashboard for the preview URL."
echo "   Once live, start Phase 5 and paste the URL to the agent."
```

Make the script executable note:
```
Run: chmod +x scripts/push-to-github.sh
Then: bash scripts/push-to-github.sh
```

Present final Alpha Phase summary:
"Alpha Phase complete ✅

 Core flows tested: [N passed / N total]
 Blockers found and fixed: [N]
 Non-blockers carried to Phase 5: [list briefly]

 To push to GitHub and trigger Vercel deployment:
   bash scripts/push-to-github.sh

 Once Vercel gives you a preview URL, start Phase 5
 and paste the URL. Phase 5 will pick up from there."

---

## Alpha Phase Gate Summary

Alpha passes when:
- App starts locally without errors
- At least one complete core user flow works end to end
- No blockers remain (all either fixed or confirmed non-applicable)

Alpha fails (return to Phase 4) when:
- The app cannot be made to start after fix attempts
- Every core flow is broken and fixes require architectural changes
- Database migrations cannot be run (schema issue in Phase 3 ERD)

In the failure case, present a specific issue list to the user
and ask: "These issues require returning to Phase 4 to resolve.
Shall I prepare a Phase 4 re-entry brief?"
