# Release Checklist Template

Use this file in Step 6 to generate /docs/phase5/release-checklist.md.
Fill in all [PLACEHOLDERS] from the project's phase3_output.json and phase5 results.
Every item must be checked before GO LIVE is accepted.

---

## Template for /docs/phase5/release-checklist.md

```markdown
# Go-Live Checklist — [PROJECT_NAME]
Generated: [DATE]
Staging URL: [STAGING_URL]
Production URL: [PRODUCTION_URL or TBD]

---

## Phase Gates (all must be approved)
[ ] Phase 1 (Discovery) — approved: [date]
[ ] Phase 2 (UI Design) — approved: [date]
[ ] Phase 3 (Architecture) — approved: [date]
[ ] Phase 4 (Build) — approved: [date]
[ ] Phase 5 QA — all checks pass (see results below)

---

## Code Quality
[ ] All tests pass (0 failures)
[ ] Test coverage ≥ 80% (lines, functions, branches, statements)
[ ] TypeScript: 0 errors (npm run type-check)
[ ] ESLint: 0 errors (npm run lint)
[ ] 0 high or critical npm vulnerabilities (npm audit)

## Performance
[ ] Lighthouse Performance ≥ 90 (mobile)
[ ] Lighthouse Performance ≥ 90 (desktop)
[ ] Lighthouse Accessibility ≥ 90
[ ] Lighthouse Best Practices ≥ 90
[ ] Lighthouse SEO ≥ 90
[ ] No console errors on any screen

## Security
[ ] All required security headers present (X-Frame-Options, X-Content-Type-Options,
    Referrer-Policy, Content-Security-Policy)
[ ] No high/critical vulnerabilities in dependencies
[ ] Service role key is NOT in any client-facing file or env var
[ ] All private file storage uses signed URLs (no public bucket access)
[ ] RLS policies verified — User B cannot access User A's data
[ ] Password reset flow works end-to-end
[ ] Unauthenticated requests return 401 on all protected routes

## Functionality (Manual QA)
[ ] All screens from Phase 2 design pass manual review
[ ] Auth flows work: sign-up, sign-in, sign-out, password reset
[ ] OAuth flows work: [list providers from phase3_output.json]
[ ] Onboarding flow completes correctly
[ ] Core domain features work end-to-end
[ ] Error states display correctly (network error, not found, forbidden)
[ ] Loading states display correctly
[ ] Empty states display correctly
[ ] App works on mobile viewport
[ ] App works on desktop viewport

## Infrastructure
[ ] Production environment variables set in Vercel dashboard
[ ] SUPABASE_AUTH_REDIRECT_URL updated to production domain
[ ] Production database migrations run
[ ] Supabase Auth URL Configuration updated to production domain
[ ] GitHub Secrets (VERCEL_TOKEN, VERCEL_ORG_ID, VERCEL_PROJECT_ID) set

## Monitoring
[ ] Sentry project created and DSN added to env vars
[ ] Sentry capturing errors in both frontend and API routes (verified on staging)
[ ] Key events firing correctly: [list from /docs/phase3/observability.md]
[ ] Uptime monitoring configured (Vercel analytics or external)

## Rollback Plan
[ ] Rollback plan written and reviewed: /docs/phase5/rollback-plan.md
[ ] Previous stable deployment identified (for instant rollback in Vercel)
[ ] Database rollback procedure documented (if migrations were run)

## Documentation
[ ] README.md is up to date
[ ] .env.example reflects all current env vars
[ ] Runbook written: /docs/phase5/runbook.md
[ ] API docs accessible (openapi.yaml in /docs/phase3/)

---

## Known Issues Accepted for Launch
[List any out-of-scope issues the user chose to accept]
- [Issue description] — [mitigation or planned fix sprint]

---

## Sign-Off
Approved by: ________________
Date: ________________
Production URL: ________________
```

---

## Rollback Plan Template

Generate /docs/phase5/rollback-plan.md using this template.
Write this BEFORE the production deploy.

```markdown
# Rollback Plan — [PROJECT_NAME]

## When to roll back
Roll back immediately if any of the following occur after production deploy:
- Error rate spikes above [X]% (set based on observability.md metrics)
- Authentication is broken for new users
- Data loss or corruption is detected
- Critical security vulnerability is discovered in production

## How to roll back (Vercel)

### Instant rollback (< 2 minutes)
1. Go to vercel.com → [Project] → Deployments
2. Find the last known-good deployment
3. Click the three-dot menu → Promote to Production
4. Vercel instantly re-routes traffic — no rebuild needed

### Via GitHub
1. git revert HEAD (or git reset --hard [last-good-commit])
2. git push origin main
3. Vercel auto-deploys the reverted code

## Database rollback
[Only applicable if migrations were run]
- Migrations are append-only — do NOT run destructive SQL in production
- If a migration caused an issue: write a new forward migration to fix it
- Emergency: contact Supabase support for point-in-time recovery

## Who to notify
- [List stakeholders from discovery_pack.json if available]
- Update status page or notify users if downtime > 5 minutes

## Post-rollback
1. Confirm production is stable on the previous version
2. Document what caused the rollback in /docs/phase5/runbook.md
3. Fix the issue in a feature branch
4. Run full Phase 5 QA cycle before re-deploying
```

---

## Runbook Template

Generate /docs/phase5/runbook.md using this template.

```markdown
# Runbook — [PROJECT_NAME]

## Deployments

### Standard deploy (staging)
Automatic — push to `develop` branch triggers Vercel preview deploy.
Monitor: github.com → [repo] → Actions

### Standard deploy (production)
Merge `develop` into `main` → Vercel auto-deploys to production.
Verify: vercel.com → [Project] → Deployments

### Emergency hotfix
1. Branch from main: git checkout -b hotfix/[description] main
2. Fix the issue
3. Run: npm run test && npm run type-check
4. Merge directly to main (skip develop)
5. Monitor Vercel for successful deploy
6. Backport to develop: git cherry-pick [commit]

## Monitoring

### Error tracking
- Dashboard: [Sentry project URL]
- Alert channel: [set up in Sentry]
- On-call: [name/contact]

### Key metrics to watch after deploy
[List from /docs/phase3/observability.md → metrics]

## Incident Response

### Severity levels
- P0 (Critical): App is down or data loss — rollback immediately
- P1 (High): Core feature broken for all users — hotfix within 2 hours
- P2 (Medium): Feature broken for some users — fix within 24 hours
- P3 (Low): Minor issue — add to next sprint

### P0/P1 Response Steps
1. Assess severity
2. If P0: rollback immediately (see rollback plan)
3. Notify stakeholders
4. Investigate root cause
5. Fix in hotfix branch
6. Deploy fix
7. Write post-mortem

## Environment Variable Rotation
If a secret is compromised:
1. Rotate in Supabase dashboard immediately
2. Update in Vercel environment variables
3. Redeploy (Vercel re-reads env vars on deploy)
4. Invalidate any active sessions if auth keys were compromised
```
