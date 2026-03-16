# Automated Checks Reference

Use this file in Step 3 to analyse results and classify findings.
These are the pass/fail thresholds for every automated check.

---

## Check 1 — Test Suite + Coverage

### Command
```bash
npm run test:coverage
```

### Pass Thresholds (from vitest.config.ts — set in Phase 4)
| Metric     | Minimum | WARN below | FAIL below |
|------------|---------|------------|------------|
| Lines      | 80%     | 85%        | 80%        |
| Functions  | 80%     | 85%        | 80%        |
| Branches   | 80%     | 85%        | 80%        |
| Statements | 80%     | 85%        | 80%        |

### Classification
- All tests pass + all coverage ≥ 80% → PASS
- All tests pass + any coverage between 75–79% → WARN
- Any test fails → FAIL (in-scope fix)
- Any coverage < 75% → FAIL (in-scope fix — write missing tests)

### What to look for in output
- FAIL lines: note the exact test name and file
- Coverage report: note which files are below threshold
- Any timeout errors: may indicate async test issues

---

## Check 2 — Dependency Audit

### Command
```bash
npm audit --audit-level=high
```

### Pass Thresholds
| Severity | Action                                     |
|----------|--------------------------------------------|
| Critical | FAIL — must fix before release             |
| High     | FAIL — must fix before release             |
| Moderate | WARN — fix if easy, log if not             |
| Low      | INFO — log only                            |

### In-scope fix
Run `npm audit fix` for auto-fixable issues.
For non-auto-fixable: update the specific package version manually.
If the package has no fix available: log as known issue with CVE number.

### Classification
- 0 high/critical → PASS
- High/critical vulnerabilities → FAIL (in-scope fix)
- Only moderate/low → WARN

---

## Check 3 — TypeScript Strict Check

### Command
```bash
npm run type-check
```
(runs `tsc --noEmit`)

### Pass Thresholds
- 0 errors → PASS
- Any errors → FAIL (in-scope fix)

### What to look for
- `any` type usage that slipped through
- Missing return types on exported functions
- Incorrect type assignments between layers
- All FAIL — fix in Phase 5

---

## Check 4 — Lighthouse Audit

### Command (CLI)
```bash
npx lighthouse [STAGING_URL] \
  --output=json \
  --output-path=./lighthouse-report.json \
  --chrome-flags="--headless" \
  --only-categories=performance,accessibility,best-practices,seo
```

### Alternative (no CLI)
Use PageSpeed Insights: https://pagespeed.web.dev
Enter the staging URL, run for both Mobile and Desktop.
Copy the scores for each category.

### Pass Thresholds
| Category        | Target | WARN below | FAIL below |
|-----------------|--------|------------|------------|
| Performance     | ≥ 90   | 85         | 75         |
| Accessibility   | ≥ 90   | 85         | 75         |
| Best Practices  | ≥ 90   | 85         | 75         |
| SEO             | ≥ 90   | 85         | 80         |

### Common Lighthouse Failures and In-Scope Fixes

**Performance**
- Large images not optimised → use Next.js Image component
- Render-blocking resources → move scripts to bottom or add async/defer
- Missing next/font usage → wrap font in next/font
- Large JS bundle → check for unused imports, add dynamic imports

**Accessibility**
- Missing alt text on images → add descriptive alt attributes
- Low contrast ratio → adjust text/background colours using theme tokens
- Missing form labels → add htmlFor + id pairs on all form elements
- Missing ARIA roles → add role attributes to interactive elements
- Missing document title → add metadata export to page.tsx files

**Best Practices**
- Console errors → fix the errors (check browser console on staging)
- Mixed content (HTTP resources on HTTPS page) → update all URLs to HTTPS
- Missing HTTPS → should not happen on Vercel but check

**SEO**
- Missing meta description → add description to metadata export
- Missing Open Graph tags → add openGraph to metadata export
- Non-crawlable links → ensure Next.js Link components are used

### Next.js Metadata Pattern (fix missing SEO tags)
```typescript
// In any page.tsx
export const metadata = {
  title: '[Page title] | [App name]',
  description: '[Derive from discovery_pack.json problem_statement]',
  openGraph: {
    title: '[Page title]',
    description: '[Description]',
    type: 'website',
  },
}
```

---

## Check 5 — Security Header Scan

### Commands
```bash
# Check response headers
curl -I [STAGING_URL]

# Check for known vulnerable JS libraries
npx is-website-vulnerable [STAGING_URL]
```

### Required Headers (FAIL if missing)

| Header                    | Expected value                          | Fix location              |
|---------------------------|-----------------------------------------|---------------------------|
| X-Frame-Options           | DENY or SAMEORIGIN                      | next.config.ts headers    |
| X-Content-Type-Options    | nosniff                                 | next.config.ts headers    |
| Referrer-Policy           | strict-origin-when-cross-origin         | next.config.ts headers    |
| Strict-Transport-Security | max-age=63072000; includeSubDomains     | Vercel auto-adds on HTTPS |
| Content-Security-Policy   | See CSP section below                   | next.config.ts headers    |

### next.config.ts Security Headers Fix
If headers are missing, generate this in next.config.ts:

```typescript
import type { NextConfig } from 'next'

const securityHeaders = [
  { key: 'X-Frame-Options', value: 'DENY' },
  { key: 'X-Content-Type-Options', value: 'nosniff' },
  { key: 'Referrer-Policy', value: 'strict-origin-when-cross-origin' },
  {
    key: 'Content-Security-Policy',
    value: [
      "default-src 'self'",
      "script-src 'self' 'unsafe-inline' 'unsafe-eval'", // tighten after launch
      "style-src 'self' 'unsafe-inline'",
      "img-src 'self' data: blob: https:",
      `connect-src 'self' ${process.env.NEXT_PUBLIC_SUPABASE_URL} https:`,
      "font-src 'self'",
      "frame-ancestors 'none'",
    ].join('; '),
  },
  {
    key: 'Permissions-Policy',
    value: 'camera=(), microphone=(), geolocation=()',
  },
]

const nextConfig: NextConfig = {
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: securityHeaders,
      },
    ]
  },
}

export default nextConfig
```

### Classification
- All required headers present → PASS
- Any required header missing → FAIL (in-scope fix — add to next.config.ts)
- Vulnerable JS library found → FAIL (in-scope fix — update package)

---

## Check 6 — RLS Verification (Manual but recorded)

This check is part of the manual QA form but has objective pass/fail criteria.
Include these specific RLS tests in the qa-report.json form.

Derive specific tests from /docs/phase3/security.md.

Universal tests (always include):
1. User A creates a record → User B cannot read it (expect 404 or empty result)
2. User B attempts to update User A's record → expect 403 or RLS block
3. Unauthenticated request to a protected endpoint → expect 401
4. User accesses a resource from wrong curriculum/org/tenant → expect 404

### Classification
- All RLS tests pass → PASS
- Any RLS bypass found → FAIL (in-scope fix — update the RLS policy SQL)

---

## Result Summary Format

After analysing all check results, present this summary before the fix loop:

```
AUTOMATED CHECK RESULTS — [PROJECT_NAME]

✅ PASS   Test suite: [X] tests, coverage [Y]%
✅ PASS   Dependency audit: 0 high/critical vulnerabilities
❌ FAIL   TypeScript: [N] errors in [files]
⚠️  WARN   Lighthouse Performance: 82 (target: 90)
✅ PASS   Lighthouse Accessibility: 94
✅ PASS   Lighthouse Best Practices: 92
⚠️  WARN   Lighthouse SEO: 88 (target: 90)
❌ FAIL   Security headers: X-Frame-Options missing

IN-SCOPE FIXES REQUIRED:
1. [description of fix]
2. [description of fix]

OUT-OF-SCOPE ITEMS (require decision):
- None

Proceeding to generate the manual QA form.
I will fix the in-scope items after you complete the manual checklist.
```

Fix all in-scope items in one batch after the manual checklist is returned,
not before — this avoids multiple redeploy cycles.
