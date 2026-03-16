# Self-Review Checklist

Run this checklist silently on every feature before presenting it to the user.
Fix any failing items before presenting. Never present a feature with known issues.

---

## Code Correctness
[ ] All functions in the service layer have correct TypeScript types
[ ] No `any` types used anywhere in the generated files
[ ] No unused imports or variables
[ ] No hardcoded IDs, URLs, or credentials in any file
[ ] All async functions have proper error handling (try/catch or .catch)
[ ] All DB queries use the correct Supabase client (server vs browser)

## Security
[ ] Every API route checks auth BEFORE doing anything else
[ ] No API route returns raw database error messages to the client
[ ] Service role key is not referenced in any client-facing file
[ ] No secrets appear in any generated file
[ ] Input validation (zod) is applied on every POST/PATCH route
[ ] .env.example has placeholder values only — no real keys

## Scope Compliance
[ ] Feature only implements endpoints that exist in openapi.yaml
[ ] Feature only touches tables that exist in erd.mmd
[ ] Feature does not implement anything from discovery_pack not_in_v1
[ ] No new tables introduced that weren't in the Phase 3 ERD

## Test Coverage
[ ] Unit test file exists for the service layer
[ ] Component test file exists for each new React component
[ ] Integration test file exists for each new API route
[ ] E2E test scenario exists for the user flow this feature enables
[ ] Tests cover the happy path AND at least 2 failure cases per function
[ ] The 401 (unauthenticated) case is tested on every API route

## File Structure
[ ] All files are in the correct folder per project-setup.md
[ ] No file exceeds 300 lines (split if needed)
[ ] File names follow the kebab-case convention
[ ] Component names follow PascalCase convention
[ ] Barrel export (index.ts) updated if this feature adds to an existing folder

## UI Consistency
[ ] Component uses design tokens from phase2_handoff.json theme_bundle
[ ] Loading state is handled
[ ] Empty state is handled
[ ] Error state is handled
[ ] No inline styles — only Tailwind classes

## After Fixing Issues
[ ] Re-read the fixed files to confirm issues are resolved
[ ] No new issues introduced while fixing

---

If any item cannot be resolved (e.g., a missing piece of information from
the Phase 3 artifacts), add it to open_questions in phase4_output.json
and note it when presenting the feature to the user.
