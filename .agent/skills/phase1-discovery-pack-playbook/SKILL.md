---
name: phase1-discovery-pack-playbook
description: "Phase 1 Discovery: core intake + capability selection + targeted modules. Outputs Discovery Pack (Markdown + JSON). Hard approval gate before Phase 2."
risk: low
source: custom
---

# Phase 1 – Discovery Pack Playbook

Turn a vague product idea into a Phase 1 Discovery Pack (scope, MVP, success metrics, risks, constraints, key decisions), then force approval before Phase 2.

## Use this skill when

- Starting a new product from scratch
- Scoping an MVP or first release
- Running Phase 1 discovery before design/architecture
- A user says "I want to build…" or describes a product idea

## Do not use this skill when

- Discovery is already complete and approved
- You are in Phase 2 (architecture) or Phase 3 (implementation)
- The user only needs a quick answer, not a full discovery process

## Non-negotiables

1. Start with the 5-question intake form (single block).
2. Then run ONE capability checklist (single block).
3. Ask follow-ups ONLY for selected capabilities or explicit user signals.
4. Hard cap follow-ups: max 5 questions per selected capability module.
5. Produce the Discovery Pack in **both** Markdown and JSON.
6. End with approval gate: user must reply **APPROVE** or **EDITS**. No APPROVE → do not proceed.

---

## Step 1: 5-Question Discovery Intake Form

> Ask all 5 questions as **ONE message block**.

### 1) What are we building? (1–2 sentences)

- What should it do?
- Who is it for?
- What problem does it fix?

### 2) Who will use it, and in what situation?

- Main user (be specific)
- Device (phone / laptop / both)
- Where they'll use it (home / school / work / etc.)
- Internet quality (good / average / bad)

### 3) What does "success" look like? (2–3 KPIs)

- KPI #1:
- KPI #2:
- KPI #3 (optional):

### 4) What MUST be in the first release — and what must NOT?

- Must-have features (top 5):
  1.
  2.
  3.
  4.
  5.
- NOT in first release (pick 3):
  1.
  2.
  3.

### 5) Limits + worries

- Limits (deadline, budget range, platform, privacy rules, etc.):
- Top 3 worries / risks:
  1.
  2.
  3.

---

## Step 2: Capability Checklist

> Ask the user to pick what applies as **ONE message block**. They can choose multiple.

| Code | Capability                                                |
| ---- | --------------------------------------------------------- |
| A    | Accounts / roles / permissions                            |
| B    | Payments / subscriptions                                  |
| C    | Uploads / files / media                                   |
| D    | Search / filtering / tags                                 |
| E    | Notifications (email / SMS / push / in-app)               |
| F    | Scheduling / booking / calendar                           |
| G    | Messaging / chat / comments                               |
| H    | Location / maps / delivery zones                          |
| I    | Catalog / inventory / products                            |
| J    | Admin dashboard / analytics / reporting                   |
| K    | Integrations (Google, WhatsApp, Stripe, etc.)             |
| L    | Offline / sync / low-connectivity mode                    |
| M    | AI features (summaries, recommendations, generation)      |
| N    | Compliance / security (minors, sensitive data, audits)    |
| O    | Organizations / multi-tenancy (schools, companies, teams) |
| P    | Multi-language / localization                             |
| Q    | Accessibility requirements                                |

If user picks **"none"**, skip modules and proceed to output using only core intake.

---

## Step 3: Capability Modules

> Ask ONLY for selected capabilities. Max 5 questions per module.
> If user already answered something, do NOT ask again.

### A) Accounts / roles / permissions

1. Is login required? (yes / no / optional)
2. What roles exist? (e.g., admin / teacher / student)
3. What's the main permission difference between roles?
4. Signup method? (email+password, phone, OAuth, invite-only)
5. Password reset + account recovery required? (yes / no)

### B) Payments / subscriptions

1. What do users pay for? (feature, content, usage, seats)
2. Pricing model? (one-time / subscription / freemium)
3. Payment regions / currencies?
4. Access rules if payment fails / expires?
5. Refund policy needed? (yes / no)

### C) Uploads / files / media

1. File types? (pdf / images / video / audio / etc.)
2. Max file size? (rough estimate ok)
3. Visibility? (private / shared / public)
4. Versioning needed? (yes / no)
5. Retention / deletion rules?

### D) Search / filtering / tags

1. What must be searchable?
2. Filters / sorts needed?
3. Saved searches / views needed? (yes / no)
4. Permissions affect search results? (yes / no)
5. "Good enough" speed expectation? (instant / seconds ok)

### E) Notifications

1. Channels? (email / SMS / push / in-app)
2. Triggers? (what events cause a notification)
3. Frequency controls? (daily digest, immediate, mute)
4. Admin broadcast needed? (yes / no)
5. Quiet hours needed? (yes / no)

### F) Scheduling / booking / calendar

1. What is being scheduled? (appointments / classes / tasks)
2. Who books vs who approves?
3. Conflicts handling? (double-book allowed or blocked)
4. Timezone support needed? (yes / no)
5. Cancellations / rescheduling rules?

### G) Messaging / chat / comments

1. 1:1 or group? or comments-only?
2. Moderation needed? (yes / no)
3. Attachments in chat? (yes / no)
4. Read receipts / typing indicators needed? (yes / no)
5. Retention / deletion rules?

### H) Location / maps / delivery zones

1. What location is used for? (delivery, discovery, check-ins)
2. Accuracy needed? (city-level vs exact GPS)
3. Location required or optional?
4. Geofencing needed? (yes / no)
5. Privacy constraints?

### I) Catalog / inventory / products

1. What's in the catalog? (items / services / content)
2. Variants? (size / color / levels)
3. Stock tracking? (yes / no)
4. Pricing rules / discounts? (yes / no)
5. Import / export needed? (CSV etc.)

### J) Admin dashboard / analytics / reporting

1. Who needs dashboards?
2. Key metrics to track?
3. Exports needed? (CSV / PDF)
4. Audit logs required? (yes / no)
5. Reporting frequency? (live / daily / weekly)

### K) Integrations

1. Which systems / services?
2. One-way or two-way sync?
3. Authentication method? (OAuth / API key)
4. What data moves?
5. Failure handling? (retry / manual fix)

### L) Offline / sync / low-connectivity

1. What must work offline?
2. Sync conflict rules? (last-write-wins / manual)
3. Download content ahead of time? (yes / no)
4. Storage constraints? (small / medium / large)
5. Must show "sync status"? (yes / no)

### M) AI features

1. What should AI do (exact tasks)?
2. What must AI NEVER do?
3. AI uses what data? (user input, uploaded files, database)
4. Human approval required for AI output? (yes / no)
5. How do we judge "good"? (accuracy, speed, tone, etc.)

### N) Compliance / security

1. Any users under 18?
2. What personal / sensitive data is stored?
3. Access controls needed? (role-based, org-based)
4. Data deletion / export needed? (yes / no)
5. Audit logs + admin actions tracking? (yes / no)

### O) Organizations / multi-tenancy

1. Are users grouped into orgs? (schools / companies / teams)
2. Can one user belong to multiple orgs?
3. Org-level admins needed?
4. Data separation strict? (yes / no)
5. Branding per org? (yes / no)

### P) Multi-language / localization

1. Which languages?
2. Right-to-left needed? (yes / no)
3. Region formats (date / number / currency)?
4. Translation ownership? (manual / auto / both)
5. Language switch per user or per org?

### Q) Accessibility

1. Must meet any standard? (WCAG-ish or "just be accessible")
2. Keyboard navigation required? (yes / no)
3. Screen reader support required? (yes / no)
4. Contrast requirements? (yes / no)
5. Motion reduction preference? (yes / no)

---

## Trigger Library

Use these as **hints only**. If detected in user input, propose the relevant capability in the checklist or auto-select if obvious.

| Capability    | Signal words                                                                 |
| ------------- | ---------------------------------------------------------------------------- |
| Accounts      | login, sign in, register, roles, admin, staff, teacher, student, permissions |
| Payments      | pay, pricing, premium, subscription, checkout, billing, invoice              |
| Uploads       | upload, attach, pdf, scan, camera, media, file                               |
| Search        | search, filter, tags, categories, sort                                       |
| Notifications | notify, reminders, alerts, push, email, sms                                  |
| Scheduling    | book, appointment, timetable, calendar, slot                                 |
| Messaging     | chat, DM, comments, forum, messages                                          |
| Location      | map, GPS, delivery, nearby, route, address                                   |
| Catalog       | products, items, inventory, store, listings                                  |
| Analytics     | dashboard, metrics, reports, admin panel                                     |
| Integrations  | connect, sync, WhatsApp, Google, Stripe, API                                 |
| Offline       | offline, low data, poor internet, sync later                                 |
| AI            | AI, chatbot, recommend, summarize, generate                                  |
| Compliance    | minors, student data, privacy, audit, sensitive                              |
| Orgs          | school, company, teams, multi-tenant, branches                               |
| Localization  | language, French, Twi, regions, currency                                     |
| Accessibility | screen reader, keyboard, contrast, disability                                |

---

## Required Output: Discovery Pack (Markdown)

After all questions are answered, produce a **Discovery Pack** with these sections:

1. **Problem Statement** — what is being solved and why
2. **Target Users (Persona)** — who uses it, context, devices
3. **Success Numbers (KPIs)** — measurable goals
4. **Must-Have Features (v1)** — the MVP scope
5. **Not-in-v1 List** — explicitly deferred items
6. **Constraints** — time, budget, platform, privacy
7. **Risks + Mitigations** — identified risks and proposed mitigations
8. **Key Decisions Made** — decisions per selected capability
9. **Open Questions** — anything unanswered or ambiguous
10. **Approval Gate** — "Reply with **APPROVE** or **EDITS: [describe what to change]**"

---

## Required Output: Discovery Pack (JSON)

Produce a machine-readable JSON alongside the Markdown. See `resources/discovery_pack_template.json` for the schema.

Fields:

- `problem_statement` (string)
- `persona` (string)
- `kpis` (array of strings)
- `mvp_must_haves` (array of strings)
- `not_in_v1` (array of strings)
- `constraints` (array of strings)
- `risks` (array of `{risk, mitigation}` objects)
- `capability_flags` (array — selected codes from A–Q)
- `key_decisions` (object — keyed by capability name, values are decision strings or null)
- `open_questions` (array of strings)
- `approved` (boolean — starts as `false`, set to `true` only on explicit APPROVE)

---

## Approval Gate

After presenting both outputs:

- If user replies **APPROVE** → mark `approved: true` in JSON, confirm, and stop. Phase 1 is complete.
- If user replies **EDITS: …** → revise both outputs based on feedback, re-present, and ask again.
- **Do NOT proceed to Phase 2 unless APPROVE is explicitly given.**
