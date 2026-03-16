# Build Order Reference

Use this file when building the feature queue in Step 2 of the agent flow.
The queue is derived from phase3_output.json + discovery_pack.json.
Always follow this priority order — it ensures each layer is available
before the next layer needs it.

---

## Fixed Build Priority (always apply in this order)

### Priority 1 — Foundation (always first, no exceptions)
These must exist before any feature code can work.
They are not "features" — they are the skeleton.

1. **Repo scaffold + tooling** (Sub-phase 4.1 — done before the queue)
2. **Database migrations** — create all tables from erd.mmd
3. **Type definitions** — TypeScript types for all DB entities
4. **Supabase client setup** — initialise client, typed helpers
5. **Environment config** — env validation with zod, typed process.env

### Priority 2 — Auth (always second, no exceptions)
Nothing else works without knowing who the user is.

6. **Auth: email + password sign-up**
7. **Auth: email + password sign-in**
8. **Auth: password reset flow** (magic link)
9. **Auth: OAuth providers** (google, apple — from phase3_input)
10. **Auth: session management** (middleware, route guards)
11. **Auth: onboarding flow** (any profile setup required at first login)

### Priority 3 — User Profile
12. **Profile: GET /me/profile**
13. **Profile: POST /me/profile** (create/update)
14. **Profile: onboarding gate** (redirect to onboarding if profile incomplete)

### Priority 4 — Core Domain Features
Derive this list from discovery_pack.json → mvp_must_haves.
Order them using this sub-priority:
  a. Read-only data first (LIST and GET endpoints)
  b. Create operations second
  c. Update operations third
  d. Delete operations last

For each domain entity in the ERD (excluding profiles/auth tables):
  - DB migration (if not already done in Priority 1)
  - GET /[entity] (list endpoint)
  - GET /[entity]/{id} (detail endpoint)
  - POST /[entity] (create — if in mvp_must_haves)
  - PATCH /[entity]/{id} (update — if in mvp_must_haves)
  - DELETE /[entity]/{id} (delete — if in mvp_must_haves)
  - UI: list screen
  - UI: detail/view screen
  - UI: create/edit form (if applicable)

### Priority 5 — File Storage (if applicable)
Only include if phase3_output.json → decisions.storage_strategy is set.
  - Storage bucket setup instructions (README note — not code)
  - Upload initiation endpoint
  - Signed URL minting endpoint (if private storage)
  - Upload UI component
  - File viewer component (if applicable)

### Priority 6 — User-Owned Annotations
Only include if capability_flags include bookmarks, notes, or similar.
These attach to other entities so those entities must exist first.
  - Notes: CRUD endpoints + UI
  - Bookmarks: CRUD endpoints + UI

### Priority 7 — Secondary Capabilities
Derive from capability_flags in discovery_pack.json.
Only include flags that are in mvp_must_haves (skip not_in_v1).

Order:
  - Search + filtering (D)
  - Notifications (E)
  - Admin dashboard (J) — if in scope
  - Integrations (K) — if in scope
  - Any remaining capability flags

### Priority 8 — Cross-Cutting Concerns (always last)
These are wired in after features are stable.
  - Error boundary components
  - Loading/empty/error state components
  - Toast/notification UI system
  - Analytics event firing (from observability.md event list)
  - Sentry initialisation + error capture

---

## How to Present the Queue to the User

Format the queue as a numbered list grouped by priority:

```
Phase 4 Build Queue — [PROJECT_NAME]

Foundation
  1. Database migrations (all tables)
  2. TypeScript types
  3. Supabase client setup
  4. Environment config

Auth
  5. Email + password sign-up
  6. Email + password sign-in
  7. Password reset flow
  8. Google OAuth
  9. Session middleware + route guards
  10. Onboarding flow (curriculum selection)

Profile
  11. GET /me/profile
  12. POST /me/profile

[Domain features derived from mvp_must_haves...]

[etc.]

Total: [N] features
Estimated files per feature: [3–8 depending on complexity]

Reply START to begin with Feature 1, or tell me to reorder.
```

---

## Rules for Queue Modification

The user may ask to reorder, skip, or add features.

ALLOW:
- Reordering within the same priority group
- Skipping a feature (mark as skipped in phase4_output.json)
- Adding a feature that IS in mvp_must_haves but wasn't queued

REFUSE (with explanation):
- Moving auth after domain features
- Moving DB migrations after any feature that needs the table
- Adding a feature that is in not_in_v1
- Adding a feature not present in the Phase 3 artifacts at all

If the user insists on adding a not_in_v1 feature:
"That feature is marked as out of scope in the approved Discovery Pack.
 Adding it now would require a scope change. I'd recommend noting it
 as an open question for Phase 5 or a future sprint. Want me to add
 it to open_questions in phase4_output.json instead?"
