# Calm SaaS — Layout Rules

> **Status:** LOCKED
> **Version:** 1.0

---

## 1. Layout Philosophy

Calm SaaS prioritizes **clarity through breathing room**. Every screen should feel effortless to scan — not sparse, but unhurried. The layout contract:

- **One primary action per screen.** Secondary actions are always subordinate in size and weight.
- **Left-to-right reading flow.** Information hierarchy goes: navigation → context → content → action.
- **Consistent vertical rhythm.** Sections are separated by multiples of 8px.
- **No full-bleed content areas** (except data tables, which may expand to container width).

---

## 2. Page Shell

```
┌─────────────────────────────────────────────────┐
│  Topbar (64px)  OR  ┌──────────────────────────┐│
│                     │ Sidebar (240px / 64px)    ││
│                     └──────────────────────────┘│
│  ┌─────────────────────────────────────────────┐│
│  │  Page Header (title + breadcrumb + CTA)     ││
│  │  48px min height, border-bottom             ││
│  └─────────────────────────────────────────────┘│
│  ┌─────────────────────────────────────────────┐│
│  │  Content Area (scrollable)                  ││
│  │  padding: px-6 py-6 (desktop)               ││
│  │          px-4 py-4 (mobile)                 ││
│  └─────────────────────────────────────────────┘│
└─────────────────────────────────────────────────┘
```

### Topbar (navStyle: topbar)
- Height: 64px
- Background: `card`
- Border-bottom: `1px solid border`
- Contents: [Logo 24px] [Nav links] [flex-1 spacer] [Search?] [Avatar]
- Max inner width: 1280px, centered

### Sidebar (navStyle: sidebar)
- Width expanded: 240px | Collapsed icon rail: 64px
- Background: `sidebar-background`
- Border-right: `1px solid sidebar-border`
- Nav items: full-width, `h-10`, `rounded-[var(--radius)]`, `px-3`
- Section headers: `text-xs uppercase tracking-wide text-muted-foreground px-3 py-2`

---

## 3. Content Grid

### Desktop (≥1024px)
- Max content width: **1280px**
- Outer padding: `px-6`
- Column system: 12-col CSS grid with `gap-6`

### Tablet (768px – 1023px)
- Sidebar collapses to icon rail (64px) or hides behind sheet
- Content padding: `px-4`
- Column system: 6-col grid with `gap-4`

### Mobile (<768px)
- Sidebar hidden, nav moves to bottom bar or hamburger sheet
- Content padding: `px-4`
- Column system: 1-col stack

---

## 4. Standard Layout Patterns

### Dashboard layout (primary pattern)

```
[KPI cards row — 4 across on desktop, 2 on tablet, 1 on mobile]
[gap-6]
[Main chart — 8 cols] [Secondary widget — 4 cols]
[gap-6]
[Data table — 12 cols full width]
```

KPI card grid:
```css
grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6
```

### Settings layout

```
[Left: settings nav — 3 cols]  [Right: content panel — 9 cols]
```
On mobile: stacked, settings nav becomes accordion.

### Form / Detail layout

```
[Form panel — 7 cols centered] OR [8 cols left + 4 cols aside]
```
Max form width: 640px standalone, unconstrained inside panel.

### List + Detail (master-detail)

```
[List — 4 cols] [Detail panel — 8 cols]
```
On mobile: full-screen list → push to full-screen detail.

---

## 5. Page Header

Every page must have a Page Header:

```
┌──────────────────────────────────────────────────┐
│  [Breadcrumb — text-sm muted-foreground]          │
│  [Page Title — text-2xl font-semibold]  [CTA btn]│
│  [Optional subtitle — text-sm muted-foreground]  │
└──────────────────────────────────────────────────┘
```

- Height: min 72px with subtitle, 56px without.
- CTA button: `default` variant, right-aligned.
- Divider: `border-b border-border mb-6`.

---

## 6. Section Spacing (within content area)

| Between | Gap |
|---|---|
| Page header → first section | `mb-6` (24px) |
| Section → section | `space-y-8` (32px) |
| Card rows | `gap-6` (24px) |
| Within a card | `space-y-4` (16px) |
| Form field rows | `space-y-4` (16px) |
| Inline elements | `gap-2` (8px) |

---

## 7. Modal / Dialog Sizing

| Size | Width | Use |
|---|---|---|
| `sm` | 400px | Confirm dialogs, quick forms |
| `md` | 560px | Standard forms, detail views |
| `lg` | 720px | Complex forms, previews |
| `fullscreen` | 100vw | Mobile only |

- All modals: `rounded-[calc(var(--radius)*2)]` for the dialog panel.
- Backdrop: `bg-black/40`.
- No side drawers wider than 480px.

---

## 8. Empty States

Every list, table, or data widget must have a defined empty state:

```
[Icon — 48px, muted-foreground]
[Title — text-base font-medium]
[Description — text-sm text-muted-foreground, max-w-xs centered]
[CTA button — optional, default variant]
```

Vertical centering: `flex flex-col items-center justify-center gap-3 py-16`.

---

## 9. Loading States

- Tables: skeleton rows (3–5 rows), same height as real rows.
- KPI cards: skeleton with shimmer (`animate-pulse`).
- Charts: skeleton rectangle, same dimensions as chart.
- Buttons: spinner replaces text, button stays same width.

Shimmer: `bg-muted animate-pulse rounded-[var(--radius)]`.

---

## 10. Responsive Breakpoints (Tailwind defaults)

| Name | Width | Key changes |
|---|---|---|
| `sm` | 640px | 2-col KPI grid |
| `md` | 768px | Sidebar visible, tablet layout |
| `lg` | 1024px | 4-col KPI, full sidebar |
| `xl` | 1280px | Max content width hit |
| `2xl` | 1536px | No layout change, content stays 1280px |

---

*End of layout rules.*
