# ERD Patterns Reference

Use this file when generating erd.mmd.
Match the app's capability_flags (from discovery_pack.json) to the table patterns below.
Only include tables that are supported by mvp_must_haves. Do not model not_in_v1 features.

---

## Universal Tables (always include)

```
profiles {
  uuid id PK
  uuid user_id FK "references auth.users"
  text display_name
  text avatar_url
  timestamptz created_at
  timestamptz updated_at
}
```

---

## Capability Flag → Table Patterns

### A — Accounts / Roles / Permissions
Add to profiles:
```
profiles {
  -- add these columns --
  text role "e.g. admin | user | moderator — derive values from domain_rules"
  text status "active | suspended"
}
```
If multi-role or complex permissions, add:
```
roles {
  uuid id PK
  text name
  jsonb permissions
  timestamptz created_at
}
user_roles {
  uuid id PK
  uuid user_id FK
  uuid role_id FK
  timestamptz assigned_at
}
```

### B — Payments / Subscriptions
```
subscriptions {
  uuid id PK
  uuid user_id FK
  text plan "e.g. free | pro | enterprise"
  text status "active | cancelled | past_due"
  timestamptz current_period_end
  text provider_subscription_id "external ID from payment provider"
  timestamptz created_at
}
payments {
  uuid id PK
  uuid user_id FK
  integer amount_cents
  text currency
  text status "succeeded | failed | pending"
  text provider_payment_id
  timestamptz created_at
}
```

### C — Uploads / Files / Media
```
uploads {
  uuid id PK
  uuid owner_id FK "references profiles.user_id"
  text file_name
  text storage_path
  text mime_type
  integer file_size_bytes
  boolean is_public
  timestamptz created_at
}
```
If files attach to another entity (from domain_rules):
```
[entity]_files {
  uuid id PK
  uuid [entity]_id FK
  text file_type "derive values from domain_rules"
  text storage_path
  timestamptz created_at
}
```

### D — Search / Filtering / Tags
```
tags {
  uuid id PK
  text name
  text slug
  timestamptz created_at
}
[entity]_tags {
  uuid id PK
  uuid [entity]_id FK
  uuid tag_id FK
}
```

### E — Notifications
```
notifications {
  uuid id PK
  uuid user_id FK
  text type "e.g. reminder | message | system — derive from domain_rules"
  text title
  text body
  boolean is_read
  jsonb metadata
  timestamptz created_at
}
notification_preferences {
  uuid id PK
  uuid user_id FK
  boolean email_enabled
  boolean push_enabled
  boolean sms_enabled
  timestamptz updated_at
}
```

### F — Scheduling / Booking / Calendar
```
bookings {
  uuid id PK
  uuid requester_id FK
  uuid resource_id FK "what is being booked — derive entity from domain_rules"
  timestamptz starts_at
  timestamptz ends_at
  text status "pending | confirmed | cancelled"
  text notes
  timestamptz created_at
}
availabilities {
  uuid id PK
  uuid resource_id FK
  text day_of_week "mon | tue | wed | thu | fri | sat | sun"
  time start_time
  time end_time
  timestamptz created_at
}
```

### G — Messaging / Chat / Comments
```
conversations {
  uuid id PK
  text type "direct | group"
  timestamptz created_at
}
conversation_members {
  uuid id PK
  uuid conversation_id FK
  uuid user_id FK
  timestamptz joined_at
}
messages {
  uuid id PK
  uuid conversation_id FK
  uuid sender_id FK
  text content
  boolean is_deleted
  timestamptz created_at
}
```
For comments only (no full chat):
```
comments {
  uuid id PK
  uuid user_id FK
  uuid [entity]_id FK "entity being commented on"
  text content
  boolean is_deleted
  timestamptz created_at
}
```

### H — Location / Maps / Delivery
```
locations {
  uuid id PK
  uuid [entity]_id FK "entity this location belongs to"
  text label "e.g. home | work | delivery address"
  decimal latitude
  decimal longitude
  text address_line
  text city
  text country
  timestamptz created_at
}
```

### I — Catalog / Inventory / Products
```
products {
  uuid id PK
  uuid owner_id FK "seller/org that owns this listing"
  text name
  text description
  integer price_cents
  text currency
  integer stock_quantity
  boolean is_active
  timestamptz created_at
  timestamptz updated_at
}
categories {
  uuid id PK
  text name
  text slug
  uuid parent_id FK "nullable — for nested categories"
}
product_categories {
  uuid id PK
  uuid product_id FK
  uuid category_id FK
}
```

### J — Admin Dashboard / Analytics / Reports
```
audit_logs {
  uuid id PK
  uuid actor_id FK "user who performed the action"
  text action "e.g. user.banned | content.deleted"
  jsonb metadata "what changed, target entity"
  inet ip_address
  timestamptz created_at
}
```
Analytics data is typically read from existing tables via views or aggregations,
not stored separately at MVP stage. Note this in architecture.md.

### K — Integrations
```
integrations {
  uuid id PK
  uuid owner_id FK
  text provider "e.g. stripe | google | whatsapp"
  text status "active | disconnected | error"
  jsonb config "non-sensitive config only — never store secrets here"
  timestamptz connected_at
  timestamptz last_sync_at
}
```

### L — Offline / Sync
No additional tables typically needed.
Add sync_version or updated_at to any tables that need offline conflict resolution.
Note in architecture.md: conflict strategy (last-write-wins / manual merge).

### M — AI Features
```
ai_generations {
  uuid id PK
  uuid user_id FK
  text feature "what the AI was doing — derive from domain_rules"
  text input_summary "truncated, not full input"
  text output_summary "truncated, not full output"
  text model_used
  integer tokens_used
  boolean was_accepted "user accepted AI output — yes/no"
  timestamptz created_at
}
```

### N — Compliance / Security
```
consent_records {
  uuid id PK
  uuid user_id FK
  text consent_type "e.g. terms | privacy | marketing"
  boolean granted
  text ip_address
  timestamptz created_at
}
data_deletion_requests {
  uuid id PK
  uuid user_id FK
  text status "pending | completed"
  timestamptz requested_at
  timestamptz completed_at
}
```

### O — Organizations / Multi-Tenancy
```
organizations {
  uuid id PK
  text name
  text slug
  text plan
  timestamptz created_at
}
org_members {
  uuid id PK
  uuid org_id FK
  uuid user_id FK
  text role "owner | admin | member"
  timestamptz joined_at
}
```
Add org_id FK to any entities that are org-scoped.

### P — Multi-Language / Localization
No additional tables needed at MVP.
Add preferred_locale column to profiles.
Note: use i18n library (i18next etc.) — not DB-stored translations at MVP.

### Q — Accessibility
No additional tables needed.
Note in architecture.md: accessibility handled at UI layer (Phase 2 design system).

---

## Domain-Specific Tables (derive from domain_rules)

If domain_rules in phase3_input.json describe entities not covered above,
model them using this pattern:

```
[entity_name] {
  uuid id PK
  [derive columns from domain_rules description]
  uuid owner_id FK "if user-owned"
  boolean is_global "if there is a global/curated vs user-owned split"
  timestamptz created_at
  timestamptz updated_at
}
```

For each domain_rules item, ask:
1. Does this describe a noun (entity)? → make a table
2. Does this describe a relationship between entities? → make a join table or FK
3. Does this describe an access rule? → go to security-patterns.md instead

---

## RLS Notes Format

For each table in the ERD, add a corresponding RLS note in erd section of phase3_output.json:

```
"[table_name]: SELECT — [condition in plain English]"
"[table_name]: INSERT — [condition]"
"[table_name]: UPDATE — [condition]"
"[table_name]: DELETE — [condition]"
```

Example:
```
"profiles: SELECT — user can only read their own row (auth.uid() = user_id)"
"profiles: INSERT — user can only insert their own row"
"profiles: UPDATE — user can only update their own row"
"posts: SELECT — public if is_published=true, or owner (auth.uid() = owner_id)"
```
