# Data Dense Pro — bundle.rules.md
> Component contract for a light, compact, enterprise-grade SaaS UI.

---

## 1. Design Principles
- **Information first.** Every pixel earns its place by displaying data.
- **Compact over airy.** Reduce padding before reaching for more columns.
- **Trust through consistency.** Identical patterns across every screen.
- **No decorative chrome.** No gradients on buttons, no shadows for aesthetics.

---

## 2. Typography

| Token        | Value                        | Usage                         |
|--------------|------------------------------|-------------------------------|
| Font family  | IBM Plex Sans / Geist        | All UI text                   |
| Page title   | 18px / 600                   | H1 — one per page             |
| Section head | 13px / 600 / uppercase+0.04em| H2 dividers                   |
| Body         | 14px / 400                   | General copy                  |
| Table cell   | 13px / 400                   | `--font-size-table`           |
| Label/caption| 12px / 400 / muted           | `--font-size-label`           |
| Mono         | 13px / IBM Plex Mono         | IDs, codes, numbers           |

- **Line height:** 1.5 body · 1.2 headings
- **Never exceed 18px** for UI chrome (hero copy excluded)

---

## 3. Buttons

| Variant     | Background            | Text              | Border             | Radius |
|-------------|-----------------------|-------------------|--------------------|--------|
| Default     | `hsl(primary)`        | white             | none               | 4px    |
| Secondary   | `hsl(secondary)`      | secondary-fg      | 1px border         | 4px    |
| Outline     | transparent           | primary           | 1px primary/40     | 4px    |
| Ghost       | transparent           | foreground        | none               | 4px    |
| Destructive | `hsl(destructive)`    | white             | none               | 4px    |
| Link        | none                  | primary underline | none               | 0      |

- **Height:** `h-7` (28px) default · `h-6` (24px) compact · `h-8` (32px) large
- **Padding:** `px-3` default · `px-2` compact
- **Icon buttons:** square `w-7 h-7` · icon `14px`
- **Loading state:** spinner left of label, label unchanged, button disabled
- **No box shadows on buttons**

---

## 4. Inputs & Forms

| Element      | Height | Padding   | Border             | Radius |
|--------------|--------|-----------|--------------------|--------|
| Text input   | 32px   | `px-2`    | `1px hsl(border)`  | 4px    |
| Select       | 32px   | `px-2`    | `1px hsl(border)`  | 4px    |
| Textarea     | auto   | `p-2`     | `1px hsl(border)`  | 4px    |
| Checkbox     | 14px   | —         | `1px hsl(border)`  | 2px    |
| Radio        | 14px   | —         | `1px hsl(border)`  | 50%    |

- **Focus ring:** 2px `hsl(ring)` offset 1px — no glow
- **Error state:** border `hsl(destructive)` + 12px error message below
- **Label:** 12px / 500 / `--muted-foreground`, always above input
- **Required mark:** `*` in destructive color after label text
- **Inline form groups:** `gap-x-4 gap-y-3`
- **Full-page forms:** max-width 560px centered

---

## 5. Cards

| Variant     | Border               | Shadow    | Padding  |
|-------------|----------------------|-----------|----------|
| Default     | `1px hsl(border)`    | none      | `p-4`    |
| Metric      | `1px hsl(border)`    | none      | `p-3`    |
| Panel       | `1px hsl(border)`    | none      | `p-0`    |

- **No rounded corners above 4px**
- **No colored card headers** — use a `border-b` divider instead
- **Metric card:** large number (`text-2xl / 600`), label below (`12px / muted`)
- **Trend indicator:** `▲ +2.4%` green / `▼ -1.1%` red — text only, no pills

---

## 6. Tables

- **Row height:** 36px default · 28px compact (via `tableDensity` flag)
- **Font:** 13px / 400
- **Header:** 12px / 600 / uppercase / `--muted-foreground` background `hsl(muted)`
- **Row border:** 1px `hsl(border)` bottom only — no vertical lines by default
- **Hover:** `hsl(accent)` row background
- **Selected:** `hsl(primary / 0.08)` row background
- **Sticky header:** always sticky on scroll containers > 400px height
- **Zebra stripe:** opt-in via `tableZebra` flag
- **Actions column:** right-aligned, hidden until row hover
- **Pagination:** compact — `«  1 2 3 … 14  »` + rows-per-page select (right)
- **Empty state:** centered icon + 14px message inside table body area

---

## 7. Navigation

### Top Bar
- Height: 48px
- Logo left · Global search center · User menu + notifications right
- Background: `hsl(background)` + `border-b hsl(border)`
- No shadows

### Sidebar
- Width: 220px expanded · 48px collapsed (icon only)
- Background: `hsl(sidebar-background)` — dark navy
- Nav item: 32px height, `px-3`, 13px text
- Active: `hsl(sidebar-accent)` background + left 2px `hsl(sidebar-primary)` bar
- Section labels: 11px / 500 / uppercase / `hsl(sidebar-foreground/50)` — `mt-5 mb-1 px-3`
- Collapse toggle: bottom of sidebar

### Breadcrumbs
- 13px · separator `›` · current page non-linked / 600

---

## 8. Data Visualization

- Use chart palette tokens `--chart-1` through `--chart-5`
- **No 3D charts** · **No pie charts** (use donut, max 4 segments)
- Grid lines: `hsl(border)` at 50% opacity — horizontal only
- Axis labels: 11px / `--muted-foreground`
- Tooltips: card style, `shadow-sm`, 13px
- Chart title: 13px / 600 above chart, left-aligned

---

## 9. Status & Feedback

| Type    | Color token      | Icon             | Pill/Badge |
|---------|------------------|------------------|------------|
| Success | chart-2 (teal)   | `check-circle`   | bg teal/10 |
| Warning | chart-3 (amber)  | `alert-triangle` | bg amber/10|
| Error   | destructive      | `x-circle`       | bg red/10  |
| Info    | primary          | `info`           | bg blue/10 |

- **Toast:** 320px max-width · top-right · 4s auto-dismiss
- **Alert banner:** full-width, 40px, `border-l-2` accent color

---

## 10. Icons

- Library: **Lucide** (consistent stroke weight 1.5)
- Size: 14px inline text · 16px standalone actions · 18px section headers
- **Never fill icons** — stroke only
- Color inherits from parent; use `--muted-foreground` for decorative icons

---

## 11. Spacing Scale (Tailwind-mapped)

| Token | Value | Use              |
|-------|-------|------------------|
| 1     | 4px   | Inner icon gaps  |
| 2     | 8px   | Tight pairs      |
| 3     | 12px  | Form item gaps   |
| 4     | 16px  | Card padding     |
| 6     | 24px  | Section gaps     |
| 8     | 32px  | Page section sep |

---

## 12. Forbidden Patterns ✗

- ✗ No gradients on interactive elements
- ✗ No `border-radius` > 4px for enterprise components (modals, cards, inputs)
- ✗ No colored page backgrounds (white/near-white only)
- ✗ No full-width buttons except mobile breakpoint
- ✗ No placeholder text as label substitute
- ✗ No `box-shadow` larger than `shadow-sm`
- ✗ No animation on table rows or form fields
- ✗ No more than 5 columns visible on 1280px viewport without horizontal scroll
- ✗ No toast stacking beyond 3 items
