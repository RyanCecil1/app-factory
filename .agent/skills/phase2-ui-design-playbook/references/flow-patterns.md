# Flow Patterns — Reusable User Flow Templates

> The agent reads this when generating user flows in Step 2.
> Each pattern maps to a Phase 1 capability flag.
> Adapt the pattern to the specific domain — do not copy verbatim.

---

## How to Use

1. Read `discovery_pack.json` → `capability_flags`
2. For each flag that is `true`, include the matching flow pattern
3. Adapt screen names, entity names, and copy to the project's domain
4. Chain flows together where they share screens (e.g. auth → onboarding → dashboard)

---

## Universal Flows (always included)

### AUTH — Sign Up / Sign In / Sign Out

```
Entry: /login
Steps:
  1. Landing → Sign In form (email + password)
  2. OR → Sign Up form (name, email, password, confirm)
  3. OR → OAuth button per provider (from phase3_input.json → auth.providers)
  4. Email verification screen (if email provider)
  5. → Redirect to /dashboard (or onboarding if first login)

Edge cases:
  - Forgot password → /reset-password → email link → /set-new-password
  - OAuth account already exists with email → merge prompt
  - Session expired → redirect to /login with return URL
  - Already authenticated → redirect to /dashboard

Screens touched: login, signup, forgot-password, reset-password, verify-email
Exit: /dashboard or /onboarding
```

### ONBOARDING — First-Time User Setup

```
Entry: First login detected (no profile complete)
Steps:
  1. Welcome screen (app name + value prop)
  2. Profile basics (name, avatar, timezone/locale)
  3. Domain-specific setup (varies by app — see domain flows below)
  4. Confirmation + redirect to /dashboard

Edge cases:
  - User skips optional steps → still reaches dashboard
  - User returns to onboarding later → resume from last incomplete step
  - User has profile from OAuth → pre-fill fields

Screens touched: onboarding-welcome, onboarding-profile, onboarding-setup
Exit: /dashboard
```

### SETTINGS — Account & App Settings

```
Entry: /settings (from sidebar or user menu)
Steps:
  1. Settings nav (vertical tabs): Profile, Account, Notifications, [domain-specific]
  2. Profile: edit name, avatar, bio
  3. Account: change email, change password, delete account
  4. Notifications: toggle email/push notification types

Edge cases:
  - Change email → verification email → confirm → update
  - Delete account → confirmation modal → "type DELETE to confirm"
  - Password change requires current password

Screens touched: settings-profile, settings-account, settings-notifications
Exit: same page (save inline) or /dashboard
```

---

## Capability-Specific Flows

### Flag A — Auth (covered in Universal above)

### Flag B — Real-Time / Collaboration

```
Entry: Any collaborative screen (e.g. shared document, live dashboard)
Steps:
  1. User opens shared resource
  2. Presence indicator shows other active users (avatar dots)
  3. Changes sync in real-time (optimistic UI + server confirmation)
  4. Conflict resolution: last-write-wins or merge prompt

Edge cases:
  - User goes offline → queue changes → sync on reconnect
  - Stale data warning if version mismatch
  - Cursor/selection presence for editing tools

Screens touched: integrated into existing screens (no standalone screens)
```

### Flag C — File Upload / Storage

```
Entry: Any screen with file input
Steps:
  1. Click upload zone or drag-and-drop
  2. File type + size validation (client-side first)
  3. Upload progress bar
  4. Server validation + virus scan (if applicable)
  5. Success: thumbnail preview + file metadata
  6. File accessible via signed URL (private) or public URL

Edge cases:
  - Upload fails → retry button + error message
  - File too large → client-side rejection with max size shown
  - Wrong file type → rejection with allowed types listed
  - Multiple file upload → queue with individual progress
  - Delete file → confirmation → remove from storage

Screens touched: upload-zone component (reusable), file-viewer modal
```

### Flag D — Search / Filter

```
Entry: Any list/table page
Steps:
  1. Search bar (debounced, 300ms) + filter dropdowns
  2. Results update in real-time (or on apply click)
  3. Active filters shown as removable chips
  4. Clear all filters button
  5. Sort by column header click (toggle asc/desc/none)

Edge cases:
  - No results → empty state with "Try adjusting your filters"
  - URL reflects filter state (shareable filtered views)
  - Pagination resets to page 1 on filter change
  - Loading skeleton during search

Screens touched: integrated into data table pages
```

### Flag E — Notifications / Alerts

```
Entry: Bell icon in topbar → notification panel
Steps:
  1. Click bell → dropdown/drawer with notification list
  2. Each notification: icon + title + time + read/unread state
  3. Click notification → navigate to relevant screen
  4. Mark as read (individual or all)
  5. Notification settings in /settings/notifications

Edge cases:
  - Unread count badge on bell icon (max "99+")
  - Real-time push (if Flag B enabled)
  - Empty state: "You're all caught up"
  - Group similar notifications (e.g. "3 new comments")

Screens touched: notification-panel component, settings-notifications
```

### Flag F — Roles & Permissions

```
Entry: Admin section → /admin/users or /admin/roles
Steps:
  1. User list with role column
  2. Click user → edit role dropdown
  3. Role management: list roles, create custom role, assign permissions
  4. Permission matrix: resource × action checkboxes

Edge cases:
  - Cannot remove own admin role (self-lock protection)
  - Invite user flow: email + assign role
  - Deactivate vs delete user
  - Role change → immediate effect or next session

Screens touched: admin-users, admin-roles, invite-user modal
```

### Flag G — Payments / Subscriptions

```
Entry: /billing or /pricing or checkout flow
Steps:
  1. Plan comparison page (free vs pro vs enterprise)
  2. Select plan → checkout form (Stripe Elements)
  3. Payment confirmation → success screen
  4. Billing dashboard: current plan, usage, invoices, payment method
  5. Upgrade/downgrade flow with proration preview

Edge cases:
  - Payment fails → retry with different card
  - Cancel subscription → effective end of billing period
  - Free trial expiry → upgrade prompt
  - Invoice PDF download

Screens touched: pricing, checkout, billing-dashboard, invoice-list
```

### Flag H — Analytics / Dashboard

```
Entry: /dashboard (main landing after auth)
Steps:
  1. Metric cards row (4-up: key numbers with trends)
  2. Primary chart (line/bar — main KPI over time)
  3. Secondary chart or breakdown
  4. Recent activity table/list
  5. Date range picker (affects all widgets)

Edge cases:
  - No data yet → empty states per widget
  - Date range: today, 7d, 30d, 90d, custom
  - Export data (CSV) from chart or table
  - Loading skeletons per widget (not full page spinner)

Screens touched: dashboard
```

### Flag I — Multi-Tenancy / Workspaces

```
Entry: Workspace switcher in sidebar or topbar
Steps:
  1. Current workspace shown in sidebar header
  2. Click → workspace list dropdown
  3. Switch workspace → all data scopes change
  4. Create workspace → name + invite members
  5. Workspace settings: name, billing, members, danger zone

Edge cases:
  - User belongs to 0 workspaces → create first workspace flow
  - Transfer ownership
  - Leave workspace → confirmation
  - Data isolation: switching workspaces clears cached data

Screens touched: workspace-switcher, workspace-settings, create-workspace
```

### Flag J — Export / Reports

```
Entry: Export button on any data table or dashboard
Steps:
  1. Click Export → format picker (CSV, PDF, XLSX)
  2. Optional: column selection, date range, filters
  3. Generate → download or email link
  4. Scheduled reports: set up recurring export

Edge cases:
  - Large export → background job + notification when ready
  - Export respects current filters
  - PDF uses print-optimised layout

Screens touched: export-modal component (reusable)
```

### Flag K — Audit Log

```
Entry: /admin/audit-log (admin only)
Steps:
  1. Chronological log: who did what, when, on which resource
  2. Filter by user, action type, resource, date range
  3. Click entry → detail view with before/after diff

Edge cases:
  - Log is immutable — no delete option
  - Pagination for large logs
  - Export audit log (CSV)

Screens touched: audit-log
```

### Flag L — Internationalisation (i18n)

```
Entry: Language selector in settings or footer
Steps:
  1. User selects language → app re-renders in selected language
  2. Date/number formats adapt to locale
  3. RTL layout support if applicable

Edge cases:
  - Fallback to English for untranslated strings
  - Language preference persisted in user profile
  - Content (user-generated) stays in original language

Screens touched: language-selector component, affects all screens
```

### Flag M — Offline / PWA

```
Entry: App installed as PWA or network drops
Steps:
  1. Service worker caches shell + critical assets
  2. Offline indicator in topbar
  3. Read-only mode for cached data
  4. Queue writes → sync when back online
  5. Sync status indicator

Edge cases:
  - Conflict resolution on sync
  - Cache invalidation on app update
  - Install prompt (beforeinstallprompt)

Screens touched: offline-indicator component, sync-status component
```

### Flag N — Social / Community Features

```
Entry: Comments section, activity feed, user profiles
Steps:
  1. Comment on a resource → threaded replies
  2. Activity feed: recent actions by team/community
  3. User profile: avatar, bio, activity history
  4. @mentions in comments → notification to mentioned user

Edge cases:
  - Edit/delete own comment (time limit optional)
  - Report inappropriate content
  - Pagination for long threads

Screens touched: comment-thread component, activity-feed, user-profile
```

### Flag O — Email / Transactional Messages

```
Entry: Triggered by system events (no standalone screens)
Steps:
  1. Email sent on: signup, password reset, invitation, notification digest
  2. Email templates styled to match app brand
  3. Unsubscribe link in every email

Edge cases:
  - Email delivery failure → retry queue
  - Preview email template in admin

Screens touched: none (backend-only), optional admin email preview
```

### Flag P — Scheduling / Calendar

```
Entry: /calendar or /schedule
Steps:
  1. Calendar view: month/week/day toggle
  2. Click date → create event modal
  3. Event form: title, time, duration, recurrence, attendees
  4. Drag to reschedule
  5. Event detail → edit/delete

Edge cases:
  - Timezone handling (display in user's local time)
  - Recurring events: edit single vs all future
  - Conflict warning for overlapping events
  - Calendar sync (Google/Outlook) as optional integration

Screens touched: calendar-view, event-modal
```

### Flag Q — AI / ML Features

```
Entry: AI-powered feature within existing screens
Steps:
  1. User triggers AI action (e.g. "Summarise", "Suggest", "Generate")
  2. Loading state with streaming indicator
  3. AI response displayed inline or in panel
  4. User accepts, edits, or regenerates
  5. Feedback: thumbs up/down on AI output

Edge cases:
  - AI timeout → retry or fallback message
  - Rate limiting → "Try again in X seconds"
  - Disclaimer text: "AI-generated content — verify before using"

Screens touched: ai-panel component (reusable), integrated into domain screens
```

---

## Chaining Flows Together

After generating individual flows, chain them into a complete user journey:

```
First visit:  Landing → Sign Up → Verify Email → Onboarding → Dashboard
Return visit: Landing → Sign In → Dashboard
Daily use:    Dashboard → [domain feature] → [CRUD actions] → Dashboard
Admin flow:   Dashboard → Settings → Admin → Users/Roles → Audit Log
```

Map every flow exit to the next flow's entry. No dead ends.
