# Security Patterns Reference

Use this file when generating security.md.
Match capability_flags and domain_rules to the policy patterns below.
Write RLS policies in plain English (not SQL) — Phase 4 will translate to SQL.

---

## Universal Security Rules (always apply)

### Auth
- Email + password always included
- Password minimum length: 8 characters
- Password reset: magic link (never send plaintext password)
- Magic link redirect: POST /auth/reset-password → SUPABASE_AUTH_REDIRECT_URL
- Rate limiting on sign-in: 5 failed attempts per 15 minutes per IP
  (Note: Supabase has basic built-in protection; flag for additional hardening)
- Email enumeration protection: /auth/reset-password always returns 200
- Session tokens: httpOnly cookies, not localStorage
- Service role key: NEVER sent to browser, NEVER committed to git

### Universal RLS Rules (for all tables)
- Every table with user-owned data needs RLS enabled
- Default RLS stance: DENY all, then explicitly ALLOW
- Test each policy with a non-owner user before shipping (prevents silent bypasses)

---

## RLS Policy Patterns by Table Type

### User Profile Table
```
SELECT: auth.uid() = user_id
INSERT: auth.uid() = user_id
UPDATE: auth.uid() = user_id
DELETE: NOT RECOMMENDED — soft delete preferred (add deleted_at column)
```

### Global/Curated Content (read-only to users)
Pattern when is_global flag exists:
```
SELECT: is_global = true (all authenticated users) OR owner_id = auth.uid()
INSERT: role = 'admin' OR service_role (curated content added by admins only)
UPDATE: service_role only
DELETE: service_role only
```
If curriculum/category filtering applies (from domain_rules):
```
SELECT: (is_global = true AND user.curriculum = content.curriculum)
        OR owner_id = auth.uid()
```

### User-Owned Content
```
SELECT: owner_id = auth.uid()
INSERT: auth.uid() is not null (authenticated users only)
         AND owner_id = auth.uid() (can only insert as yourself)
UPDATE: owner_id = auth.uid()
DELETE: owner_id = auth.uid()
```

### Child/Dependent Tables (e.g., file attached to a parent entity)
```
SELECT: parent entity is readable by auth.uid()
INSERT: parent entity is owned by auth.uid()
UPDATE: parent entity is owned by auth.uid()
DELETE: parent entity is owned by auth.uid()
```
Example: notes/bookmarks attached to a file:
```
SELECT: (join to parent) parent.owner_id = auth.uid()
         OR parent.is_global = true AND user has access to parent
```

### Subscription/Payment Tables
```
SELECT: user_id = auth.uid()
INSERT: service_role only (payments created server-side after verification)
UPDATE: service_role only
DELETE: NOT ALLOWED
```

### Notifications
```
SELECT: user_id = auth.uid()
INSERT: service_role only (notifications created by server events)
UPDATE: user_id = auth.uid() (for marking as read)
DELETE: user_id = auth.uid()
```

### Messages/Chat
```
SELECT: auth.uid() in conversation_members for this conversation_id
INSERT: auth.uid() in conversation_members (can only send to conversations you're in)
UPDATE: sender_id = auth.uid() (can only edit own messages)
DELETE: NOT RECOMMENDED — set is_deleted = true instead
```

### Organization-Scoped Tables (capability O)
```
SELECT: auth.uid() in org_members for this org_id
INSERT: auth.uid() has role owner | admin in org_members
UPDATE: auth.uid() has role owner | admin in org_members
DELETE: auth.uid() has role owner in org_members
```

### Audit Logs (capability J or N)
```
SELECT: auth.uid() has admin role
INSERT: service_role only (never user-writable)
UPDATE: NOT ALLOWED
DELETE: NOT ALLOWED
```

---

## Storage Policy Patterns

### Private Storage with Signed URLs
Use when: phase3_input.storage.strategy = "private_signed_urls"
```
Bucket: [bucket_name] — PRIVATE (no public access)
Upload rule: auth.uid() = folder prefix (user can only upload to their own folder)
Read rule: NO direct read. Access only via server-minted signed URL.
Signed URL flow:
  1. Client requests signed URL via API endpoint
  2. Server checks DB permission (is user allowed to access this file?)
  3. If allowed: server mints signed URL (using service role key)
  4. Return signed URL to client (short expiry: 60–300 seconds)
  5. Client loads file directly from storage using signed URL
```

### Public Storage with CDN
Use when: phase3_input.storage.strategy = "public_with_cdn"
```
Bucket: [bucket_name] — PUBLIC
Upload rule: auth.uid() = owner (authenticated users only, own folder)
Read rule: public (no auth required to read)
Object naming: [entity_type]/[entity_id]/[filename] (predictable but not guessable)
```

### Mixed Strategy (some private, some public)
Create two buckets:
```
Bucket: [project]-public — PUBLIC (profile photos, thumbnails, etc.)
Bucket: [project]-private — PRIVATE + signed URLs (sensitive documents, user files)
```

---

## Threat Patterns by Capability Flag

### Universal Threats (always include)
- Session hijacking → mitigation: httpOnly cookies, HTTPS only, short session TTL
- SQL injection → mitigation: parameterised queries (ORM/query builder handles this)
- CSRF → mitigation: SameSite cookie attribute, CSRF token on state-changing requests
- Service role key leak → mitigation: server-only env var, never in client bundle
- Broken RLS → mitigation: integration tests with non-owner user context

### A — Accounts/Roles
- Privilege escalation (user changes their own role) → RLS: role column not user-updatable
- Account enumeration via sign-up → return generic "check your email" message

### B — Payments
- Payment bypass (access granted before payment verified) → always verify server-side
- Webhook replay attacks → verify provider signature on all webhook payloads
- Price tampering (user modifies price in request) → price always read from DB, never from client

### C — Uploads/Files
- Malicious file upload → validate MIME type server-side (not just extension)
- Storage path traversal → enforce strict naming convention in storage policies
- Signed URL abuse → short expiry (60s for sensitive files), log all minting events

### G — Messaging/Chat
- Message injection (XSS via chat) → sanitize message content server-side
- Spam/flooding → rate limit message sends per user per minute

### M — AI Features
- Prompt injection via user input → sanitize/validate input before passing to AI
- PII in AI logs → never log full AI input/output, only summaries
- Runaway token usage → hard token limit per request + per-user daily cap

### N — Compliance/Security
- Minor data exposure → consent required at sign-up for users under 18
- GDPR right to erasure → data_deletion_requests table + server-side deletion job
- Data export request → implement /me/export endpoint (can be manual for MVP)

### O — Multi-Tenancy
- Cross-tenant data leak → all queries must include org_id from session, not from client input
- Org impersonation → org_id resolved server-side from session, never from URL params

---

## Security Checklist (for arb.md)
The following must be true before Phase 3 is approved:

[ ] RLS enabled on every table that holds user data
[ ] No table has INSERT/UPDATE/DELETE open to unauthenticated users
[ ] Service role key listed as server-only in infra.md
[ ] Password reset flow documented
[ ] Sign-in rate limiting noted
[ ] Storage buckets defined as private where sensitive data is involved
[ ] Signed URL flow documented if private storage is used
[ ] At least 3 threat notes in security.md
[ ] No secrets in client-safe env vars
