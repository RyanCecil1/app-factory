# Artifact Templates Reference

Use these templates as the skeleton for each Phase 3 artifact.
Fill in ALL [PLACEHOLDER] values from the resolved input data.
Never leave a placeholder blank — if the value is unknown, write: "TBD — see open_questions."

---

## 1. architecture.md

```markdown
# Architecture — [PROJECT_NAME]
Version: [VERSION] | Generated: [DATE]

## Summary
[2–3 sentences: what the system is, how it's structured, what the core data flow is.
Derive from discovery_pack persona + mvp_must_haves + phase3_input stack.]

## Stack
| Layer       | Technology                          |
|-------------|-------------------------------------|
| Frontend    | [from phase3_input.stack.frontend]  |
| Backend     | [from phase3_input.stack.backend]   |
| Auth        | [from phase3_input.auth.providers]  |
| Storage     | [from phase3_input.storage.strategy]|
| Deploy      | [from phase3_input.stack.deploy]    |

## Components
[List each major component and its responsibility.
Minimum components for any app:]
- Frontend app ([framework]) — UI, routing, client state
- API layer — route handlers / server actions
- Database ([backend DB]) — all persistent data
- Auth service — session management, OAuth, email/password
- File storage — [if has_user_uploads or has_global_content]
- [Add domain-specific components from domain_rules]

## Data Flow
[Number each step. Derive from screen_specs + domain_rules.
Example pattern — adapt to the actual app:]
1. User authenticates → auth service issues session token
2. Client requests data → API layer checks session + permissions
3. API queries database with user context (RLS enforces access)
4. [File access flow if storage is involved]
5. [Domain-specific flows from domain_rules]

## Content Lanes (if applicable)
[Only include this section if discovery_pack has content_model.has_global_content
or content_model.has_user_uploads. Otherwise omit.]
- Global/Curated content: [describe access rules from domain_rules]
- User content: [describe ownership + privacy rules from domain_rules]

## Key Architecture Decisions
[List the non-negotiable decisions locked from phase3_input.
One line each. No justification needed here — they're locked.]
```

---

## 2. erd.mmd (Mermaid ERD)

```
erDiagram
  [TABLE_NAME] {
    uuid id PK
    [columns derived from mvp_must_haves and capability_flags]
    timestamptz created_at
  }
  [TABLE_NAME] ||--o{ [OTHER_TABLE] : "relationship label"
```

Rules:
- Use uuid for all primary keys
- Always include created_at on every table
- Include updated_at on tables that are frequently edited (notes, profiles)
- Foreign keys named as [table_singular]_id
- Use erDiagram (not classDiagram or flowchart)
- Relationship notation: ||--o{ (one to many), ||--|| (one to one), }o--o{ (many to many)
- Read references/erd-patterns.md for table patterns per capability flag

---

## 3. openapi.yaml

```yaml
openapi: 3.1.0
info:
  title: [PROJECT_NAME] API
  version: 0.1.0
servers:
  - url: /api

# Auth endpoints — always include these when email_password is a provider
paths:
  /auth/sign-up:
    post:
      summary: Register with email and password
      tags: [Auth]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [email, password]
              properties:
                email:
                  type: string
                  format: email
                password:
                  type: string
                  minLength: 8
      responses:
        "201":
          description: User created
        "409":
          description: Email already registered

  /auth/sign-in:
    post:
      summary: Sign in with email and password
      tags: [Auth]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [email, password]
              properties:
                email:
                  type: string
                password:
                  type: string
      responses:
        "200":
          description: Session created
        "401":
          description: Invalid credentials

  /auth/reset-password:
    post:
      summary: Request password reset email (magic link)
      tags: [Auth]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [email]
              properties:
                email:
                  type: string
                  format: email
      responses:
        "200":
          description: Reset email sent (always 200 to prevent email enumeration)

  /auth/oauth/{provider}:
    get:
      summary: Initiate OAuth flow (google, apple, etc.)
      tags: [Auth]
      parameters:
        - in: path
          name: provider
          required: true
          schema:
            type: string
            enum: [FILL_FROM_phase3_input.auth.providers_excluding_email_password]
      responses:
        "302":
          description: Redirect to provider

# Profile endpoint — always include
  /me/profile:
    get:
      summary: Get my profile
      tags: [Profile]
      responses:
        "200":
          description: OK
    post:
      summary: Create or update my profile
      tags: [Profile]
      requestBody:
        required: true
      responses:
        "200":
          description: OK

# Domain-specific endpoints — derive from screen_specs and mvp_must_haves
# For each screen in phase2_handoff.screen_specs, add the endpoints it needs
# Follow the same pattern above (path, method, summary, tags, params, responses)
# Do not add endpoints for features in not_in_v1
```

OpenAPI validation checklist before writing:
- [ ] All paths start with /
- [ ] All methods are lowercase (get, post, patch, delete)
- [ ] All required fields present (summary, responses)
- [ ] No trailing commas
- [ ] Enum values are quoted strings
- [ ] Response codes are quoted strings ("200", "404")

---

## 4. security.md

```markdown
# Security Baseline — [PROJECT_NAME]

## Auth Security
- Providers: [list from phase3_input.auth.providers]
- Password reset: magic link via [auth service] → redirects to /auth/reset-password
- Rate limiting: apply to sign-in endpoint (max 5 attempts / 15 min per IP)
- Email enumeration protection: reset-password always returns 200

## Row Level Security (RLS) Policies
[Derive one policy block per table in the ERD.
For each table state: who can SELECT, INSERT, UPDATE, DELETE.]

### [table_name]
- SELECT: [condition — e.g., "user can only read their own row: auth.uid() = user_id"]
- INSERT: [condition]
- UPDATE: [condition]
- DELETE: [condition]

[If capability_flag includes N (Compliance/Security), also add:]
## Audit Log Policy
- Track: [what admin actions to log]
- Retention: [how long]

## Storage Policies
[Only include if app has file storage]
- Bucket: [bucket_name] — [private | public]
- Object naming convention: [pattern from domain_rules or derive logically]
- Access rule: [how objects are accessed — signed URLs / direct / CDN]
- Who can upload: [condition]
- Who can read: [condition]

## Threat Notes
[List the top threats specific to this app's domain_rules and capability_flags.
Always include these universal threats:]
- Session token exposure (mitigation: httpOnly cookies, short expiry)
- Service role key leak (mitigation: server-only, never shipped to browser)
- Broken RLS policy (mitigation: test each policy with a non-owner user)
[Add domain-specific threats from domain_rules — e.g., if has private files:]
- Unauthorized file access (mitigation: permission check before signing URL)
[If capability_flag includes B (Payments):]
- Payment bypass (mitigation: verify payment server-side before granting access)
[If capability_flag includes N (Compliance/Security) or users under 18:]
- Minor data exposure (mitigation: COPPA/GDPR-K consent flow, restricted data access)
```

---

## 5. infra.md

```markdown
# Infrastructure Plan — [PROJECT_NAME]

## Hosting
| Service    | Provider                          | Notes                           |
|------------|-----------------------------------|---------------------------------|
| Frontend   | [from phase3_input.stack.deploy]  | [e.g., Vercel hobby/pro]        |
| Database   | [from phase3_input.stack.backend] | [e.g., Supabase hosted]         |
| Auth       | [same as backend usually]         |                                 |
| Storage    | [from phase3_input.storage]       |                                 |

## Environment Variables Checklist
[Categorise strictly as CLIENT-SAFE or SERVER-ONLY]

### Client-safe (can be shipped to browser)
- [VAR_NAME] — [what it's for]

### Server-only (NEVER shipped to browser or committed to git)
- [VAR_NAME] — [what it's for]
- NOTE: If any server-only var appears in client code → security incident.

[Always include auth redirect URL when email_password is a provider:]
- SUPABASE_AUTH_REDIRECT_URL (server) — base URL for password reset magic link

## Environments
- Development: local + [backend] hosted dev project
- Staging: [deploy target] preview deployment + separate [backend] project
- Production: [deploy target] production + [backend] production project

## Cost Notes
[Derive from phase3_input.stack and expected scale from discovery_pack]
- [Service]: [free tier limits] — [when you'd need to upgrade]
- Flag: [any hard limits that could affect pilot launch]

## Future Infrastructure (not in v1)
[List infra additions needed for features in not_in_v1 or pwa_plan.later]
- [e.g., Redis queue for background jobs]
- [e.g., CDN for public assets]
```

---

## 6. observability.md

```markdown
# Observability Plan — [PROJECT_NAME]

## Error Tracking
- Tool: [Sentry or equivalent]
- Scope: frontend errors + server route errors
- Alert on: [error rate > X%, or specific critical errors]

## Key Events to Log
[Always include auth events:]
- user_signed_up
- user_signed_in (provider: email | google | apple)
- password_reset_requested
- password_reset_completed

[Derive app-specific events from screen_specs and mvp_must_haves.
One event per meaningful user action. Format: noun_verbed]
- [event_name] — triggered when [condition]

[If storage is involved:]
- file_upload_started
- file_upload_completed
- file_upload_failed
- file_access_requested
- file_access_denied

## Metrics to Track
- [Metric name]: [what it measures] — [alert threshold if applicable]
[Always include:]
- auth_failure_rate: failed sign-in attempts per hour — alert if > 20/hr
- api_error_rate: 4xx/5xx per hour
- [Add domain-specific metrics from screen_specs]

## Performance Targets
[Derive from discovery_pack constraints and persona]
- Page load: < [X]ms (derive from discovery_pack Internet quality)
- API response: < [X]ms for list endpoints
- [File access latency if applicable]
```

---

## 7. pwa.md

```markdown
# PWA Plan — [PROJECT_NAME]

## Now (Web Pilot — v1)
[List only what's done in the current phase]
- Standard web app (no service worker)
- Browser caching for static assets (default)
- [TanStack Query / equivalent] for server state caching
- Responsive design (mobile-friendly but not installable)

## Later (PWA Phase — post pilot)
[Only include if discovery_pack has offline/pwa signals,
or if capability_flag includes L (Offline/Sync)]
- manifest.json (app name, icons, theme colour, display: standalone)
- Service worker via Workbox
- Offline strategy:
  - Always cache: [what metadata to cache — derive from mvp_must_haves]
  - On-demand cache: [what user explicitly downloads for offline]
  - Cache bound: last [N] items (prevent unbounded storage)
- Offline UI:
  - "You're offline" banner
  - Disable actions that require server when offline: [list from domain_rules]
  - Queue offline actions for sync when back online: [list if applicable]
- Push notifications: [yes/no — from capability_flag E]
- Add-to-Home-Screen prompt

[If no offline signals in inputs, simplify to:]
## Now
- Standard web app
- Responsive design

## Later
- PWA manifest + service worker if offline use becomes a requirement
- Re-evaluate after pilot user feedback
```

---

## 8. arb.md (ARB Approval Gate)

```markdown
# Architecture Review Board (ARB) Checklist — [PROJECT_NAME]

Phase 3 is NOT complete until all items below are checked.
Phase 4 (Build) is locked until this checklist is APPROVED.

## Artifacts
[ ] architecture.md — exists, components and data flow documented
[ ] erd.mmd — exists, Mermaid syntax valid, all MVP entities modelled
[ ] openapi.yaml — exists, OpenAPI 3.1 syntax valid, all screens covered
[ ] security.md — exists, RLS policies written for all tables
[ ] infra.md — exists, env vars split into client-safe vs server-only
[ ] observability.md — exists, key events and error tracking defined
[ ] pwa.md — exists, now vs later split is clear

## Architecture Quality
[ ] No features from not_in_v1 appear in any artifact
[ ] No tables or endpoints invented outside mvp_must_haves scope
[ ] Email + password auth is included as a provider
[ ] Password reset flow is documented
[ ] Service role key is marked server-only in infra.md
[ ] All file storage (if applicable) uses private access strategy
[ ] RLS policies cover all tables in the ERD

## Handoff Readiness
[ ] phase3_output.json is written and schema-valid
[ ] All open_questions are non-blocking (or resolved)
[ ] Phase 4 (Build) agent can derive its work from these artifacts alone

---
Reply with:
  APPROVE — Phase 3 is complete. Phase 4 (Build) is unlocked.
  EDITS: [describe what to change] — specific artifacts will be revised.
```
