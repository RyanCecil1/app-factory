# Data Dense Pro — Bundle Rules (Component Contract)

> **Status:** LOCKED  
> **Base system:** shadcn/ui (Tailwind + Radix UI)  
> **Version:** 1.0  
> **Design ethos:** Every pixel earns its place. Information density over whitespace. Enterprise users are power users.

---

## 1. Typography

| Role | Family | Weight | Size | Notes |
|---|---|---|---|---|
| Display / H1 | `IBM Plex Sans` | 600 | 1.5rem–2rem | Letter-spacing: -0.01em |
| Heading H2–H3 | `IBM Plex Sans` | 500 | 1rem–1.25rem | No extra spacing |
| Body | `IBM Plex Sans` | 400 | 0.8125rem (13px) | Line-height: 1.5 — tighter than Calm |
| Mono / Code / Data | `IBM Plex Mono` | 400 | 0.75rem (12px) | Tabular nums **always on** for numeric data |
| Label / Caption | `IBM Plex Sans` | 400 | 0.6875rem (11px) | muted-foreground, uppercase tracking-wide for column headers |

- Body text is **13px** — intentionally smaller than consumer SaaS. Enterprise users have large monitors.
- Numeric columns in tables: always `IBM Plex Mono`, right-aligned.
- **Never introduce new typefaces.**

---

## 2. Buttons

| Variant | Height | Radius | Font size | Notes |
|---|---|---|---|---|
| `default` (primary) | 32px (`h-8`) | `var(--radius)` | `text-sm` | Main action, compact |
| `secondary` | 32px (`h-8`) | `var(--radius)` | `text-sm` | |
| `outline` | 32px (`h-8`) | `var(--radius)` | `text-sm` | Default for table row actions |
| `destructive` | 32px (`h-8`) | `var(--radius)` | `text-sm` | |
| `ghost` | 28px (`h-7`) | `var(--radius)` | `text-xs` | Icon buttons, toolbar actions |
| `link` | auto | none | `text-sm` | Inline only |

- **All buttons are 32px** (vs 44px in Calm SaaS) — this is intentional for density.
- Icon + label buttons: `gap-1.5`, icon 16px.
- Toolbar button groups: use `ButtonGroup` pattern with shared border (no gaps between grouped buttons).

---

## 3. Form Inputs

| Element | Height | Radius | Font size | Notes |
|---|---|---|---|---|
| `Input` | 32px (`h-8`) | `var(--radius)` | `text-sm` | Compact, enterprise-standard |
| `Textarea` | auto, min 64px | `var(--radius)` | `text-sm` | resize-y only |
| `Select` | 32px (`h-8`) | `var(--radius)` | `text-sm` | |
| `Checkbox` | 14px | 2px | — | |
| `Switch` | 20px | pill | — | |
| `Label` | auto | — | `text-xs font-medium` | |

- Inline editing in tables is supported: clicking a cell activates a `32px Input` in place.
- Filter bars: inputs render at `h-8`, same line as action buttons.
- Required fields: `*` asterisk in `destructive` color after label.

---

## 4. Cards

| Style (via flag) | Shadow | Border | Padding |
|---|---|---|---|
| `outlined` | none | `1px solid border` | `p-4` default, `p-3` compact |
| `elevated` | `shadow-sm` | none | `p-4` |
| `flush` | none | none | `p-0` | For tables that sit inside a card |

- Card header: `text-sm font-semibold` for title, `text-xs text-muted-foreground` for description.
- Stat / KPI cards: value in `text-2xl font-semibold IBM Plex Mono`, label in `text-xs uppercase tracking-wide muted-foreground`.
- Cards do **not** have hover states unless they are explicitly clickable.

---

## 5. Navigation

| navStyle flag | Layout | Notes |
|---|---|---|
| `sidebar` | 220px wide | Narrower than Calm SaaS (240px). No icon-only rail by default. |
| `topbar` | 48px height | Shorter than Calm SaaS (64px). Max-width: 1440px. |

- Active nav item: `bg-accent text-accent-foreground`, left border accent `2px solid primary`.
- Nav font: `text-sm font-medium`.
- Secondary nav (sub-items): `text-xs text-muted-foreground pl-8`.
- Max 2 nav levels. No mega-menus.

---

## 6. Data Tables — Core Component

Data tables are the **primary UI primitive** in this bundle. They receive more rules than any other component.

### Density (via flag)

| tableDensity | Row height | Cell padding | Font size |
|---|---|---|---|
| `comfortable` | 40px | `px-3 py-2` | `text-sm` |
| `compact` | 28px | `px-3 py-1` | `text-xs` |
| `ultracompact` | 22px | `px-2 py-0.5` | `text-xs` |

### Column Header Rules
- Background: `var(--table-header-bg)`
- Font: `text-xs font-semibold uppercase tracking-wide text-muted-foreground`
- Sortable: `ArrowUpDown` Lucide icon 14px, inline right of label
- Sticky headers: always enabled for tables > 10 rows
- Column resizing: allowed (drag handle, `2px` hit area on column border)

### Cell Rules
- Text: left-aligned by default
- Numbers: right-aligned, `IBM Plex Mono`
- Status badges: centered
- Actions: right-aligned, ghost icon buttons
- Row hover: `var(--table-row-hover)`
- Row selected: `var(--table-row-selected)`
- Row borders: `1px solid var(--table-border)` horizontal only (no vertical dividers)

### Table Chrome
- Toolbar above table: filter inputs + action buttons, `h-10` bar, `border-b border-border`
- Pagination below: row count left, `< 1 2 3 >` right
- Column visibility toggle: allowed (eye icon in toolbar)
- Export button: allowed (download icon in toolbar)

---

## 7. Status Badges

| Status | Background | Text | Usage |
|---|---|---|---|
| `success` | `success/15` | `success` | Active, Complete, Healthy |
| `warning` | `warning/15` | `warning` | Pending, At Risk, Degraded |
| `destructive` | `destructive/15` | `destructive` | Failed, Blocked, Critical |
| `info` | `info/15` | `info` | In Progress, Review |
| `muted` | `muted` | `muted-foreground` | Draft, Archived, Unknown |

- Always `text-xs font-medium`, pill shape (`rounded-full`), `px-2 py-0.5`.
- No emoji in badges.

---

## 8. Icons

- **Library:** Lucide (outline) — **only**
- **Size:** 16px for body/table, 14px for compact contexts, 18px for nav
- **Stroke:** 1.5 — always
- Toolbar icons: 16px with tooltip (`title` attr or shadcn Tooltip)

---

## 9. Spacing Scale

All spacing from Tailwind scale. Key anchors for dense layouts:

| Token | Value | Use |
|---|---|---|
| `space-0.5` | 2px | Tight inline gaps |
| `space-1` | 4px | Badge internal padding |
| `space-2` | 8px | Row action gaps, compact padding |
| `space-3` | 12px | Card internal padding (compact) |
| `space-4` | 16px | Card padding default |
| `space-6` | 24px | Between page sections |
| `space-8` | 32px | Page section separation |

---

## 10. Forbidden Patterns

- Rounded corners larger than `--radius` (4px), except Status badges (pill) and Switches.
- Any animation > 150ms (enterprise users hate slow transitions).
- Empty decorative whitespace sections.
- Hero images or illustrations.
- Gradients anywhere.
- Card hover lift effects.
- Bottom navigation bar.
- Font size larger than `text-2xl` except page titles.
- Tooltips without content (no "hover for more info" tooltips that say nothing useful).

---

*End of component contract.*
