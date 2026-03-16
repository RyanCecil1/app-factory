# Deploy Patterns Reference

Use this file in Step 1 (generate deploy config) and Step 6 (production release).
Deploy target is always read from phase3_output.json → decisions.deploy.
Never hardcode a deploy target in this skill.

---

## Supported Deploy Targets

Read phase3_output.json → decisions.deploy and match to the section below.

| decisions.deploy value              | Section to use         |
|-------------------------------------|------------------------|
| "Vercel (frontend) + Supabase hosted" | → Vercel + Supabase  |
| Contains "Vercel"                   | → Vercel + Supabase    |
| Contains "Netlify"                  | → Netlify (adapt)      |
| Contains "Railway"                  | → Railway (adapt)      |
| Other                               | → Generic section      |

---

## Vercel + Supabase (primary target)

### vercel.json
Generate this file at /repo/vercel.json

```json
{
  "framework": "nextjs",
  "buildCommand": "npm run build",
  "devCommand": "npm run dev",
  "installCommand": "npm ci",
  "regions": ["iad1"],
  "env": {
    "NEXT_PUBLIC_SUPABASE_URL": "@supabase_url",
    "NEXT_PUBLIC_SUPABASE_ANON_KEY": "@supabase_anon_key"
  }
}
```

Note: Sensitive env vars (SUPABASE_SERVICE_ROLE_KEY, SUPABASE_AUTH_REDIRECT_URL)
are added manually in the Vercel dashboard — never in vercel.json.

---

### Updated CI Pipeline (add deploy job)

Update /repo/.github/workflows/ci.yml to add a preview deploy job.
Merge with the existing CI file from Phase 4 — do not replace it.

Add this job after the existing `ci` job:

```yaml
  deploy-preview:
    needs: ci
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/develop'

    steps:
      - uses: actions/checkout@v4

      - name: Deploy to Vercel Preview
        uses: amondnet/vercel-action@v25
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
          working-directory: ./

      - name: Comment preview URL on commit
        run: echo "Preview deployed to ${{ steps.deploy.outputs.preview-url }}"

  deploy-production:
    needs: ci
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'

    steps:
      - uses: actions/checkout@v4

      - name: Deploy to Vercel Production
        uses: amondnet/vercel-action@v25
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
          vercel-args: '--prod'
          working-directory: ./
```

Required GitHub Secrets to add (tell the user to add these in repo Settings → Secrets):
- VERCEL_TOKEN (from vercel.com → Account Settings → Tokens)
- VERCEL_ORG_ID (from vercel.com → Team Settings → General)
- VERCEL_PROJECT_ID (from vercel.com → Project Settings → General)

---

### One-Time Setup Instructions (present in Step 1)

Generate these as a numbered checklist for the user:

```
ONE-TIME SETUP (do this once per project)

[ ] 1. Create a new GitHub repository
       - Go to github.com → New repository
       - Name: [project_id from phase3_output.json]
       - Visibility: Private recommended
       - Do NOT initialise with README (we have one)

[ ] 2. Push your local repo to GitHub
       cd /path/to/your/repo
       git init
       git add .
       git commit -m "feat: initial scaffold from Phase 4"
       git branch -M develop
       git remote add origin https://github.com/[your-username]/[repo-name].git
       git push -u origin develop

[ ] 3. Connect to Vercel
       - Go to vercel.com → Add New Project
       - Import your GitHub repository
       - Framework Preset: Next.js (auto-detected)
       - Root Directory: ./
       - Click Deploy (this first deploy may fail — that's ok, we'll add env vars next)

[ ] 4. Add environment variables in Vercel
       Go to: vercel.com → [Project] → Settings → Environment Variables
       Add these for ALL environments (Production, Preview, Development):

       CLIENT-SAFE (add as plain text):
       [list from /docs/phase3/infra.md → env_vars.client_safe]

       SERVER-ONLY (add as Sensitive/Secret):
       [list from /docs/phase3/infra.md → env_vars.server_only]

[ ] 5. Add GitHub Secrets for CI deploy
       Go to: github.com → [repo] → Settings → Secrets and variables → Actions
       Add:
       - VERCEL_TOKEN
       - VERCEL_ORG_ID
       - VERCEL_PROJECT_ID
       (Find these values in your Vercel dashboard)

[ ] 6. Run database migrations
       - Go to your Supabase project → SQL Editor
       - Run the contents of: supabase/migrations/00001_initial_schema.sql
       - Run any subsequent migration files in order

[ ] 7. Trigger a new deploy
       git push origin develop
       (This will trigger CI → deploy-preview → you'll get a URL in Vercel dashboard)

Reply DEPLOYED and paste your preview URL when Vercel shows it as live.
```

---

### Staging → Production Promotion (Step 6)

When the user says GO LIVE, generate these instructions:

```
PRODUCTION RELEASE

[ ] 1. Create a production branch
       git checkout -b main
       git push origin main

       OR merge develop into main:
       git checkout main
       git merge develop
       git push origin main

[ ] 2. Vercel auto-deploys to production
       Watch: vercel.com → [Project] → Deployments
       Wait for the deployment to show "Ready"

[ ] 3. Set production environment variables
       If your staging and production Supabase projects are different:
       Go to Vercel → Settings → Environment Variables
       Add Production-only overrides for:
       [list from /docs/phase3/infra.md — flag any that differ between staging/prod]

[ ] 4. Update SUPABASE_AUTH_REDIRECT_URL
       Change from: http://localhost:3000 (or staging URL)
       Change to: https://[your-production-domain]
       In: Vercel env vars AND Supabase dashboard → Authentication → URL Configuration

[ ] 5. Run production database migrations
       If using a separate production Supabase project:
       Run all migration files against the production DB

[ ] 6. Verify production URL is live
       Visit: [production URL from Vercel]
       Confirm: sign-in page loads, no console errors

Reply CONFIRMED when production is live.
```

---

## Other Deploy Targets (generic pattern)

If phase3_output.json → decisions.deploy contains a target not listed above,
adapt the following generic pattern:

1. Generate a deploy config file appropriate for that platform
2. Generate CI/CD pipeline steps for that platform
3. Generate one-time setup instructions (same structure as Vercel section above)
4. Generate staging → production promotion instructions

Always ensure:
- Environment variables are categorised as client-safe vs server-only
- Staging and production are separate environments
- A preview/staging URL is available before automated checks run
- Production deploy requires explicit user approval (never automatic)
