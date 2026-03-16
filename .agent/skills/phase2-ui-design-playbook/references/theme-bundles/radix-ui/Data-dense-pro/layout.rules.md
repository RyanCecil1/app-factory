# Data Dense Pro — Layout Rules

> **Status:** LOCKED  
> **Version:** 1.0  
> **Layout ethos:** Maximize visible data. Minimize chrome. Power users navigate by muscle memory, not discovery.

---

## 1. Layout Philosophy

- **Density over comfort.** A power user reading 200 rows of data does not want card padding.
- **Horizontal space is precious.** Sidebars stay narrow. Columns stretch to fill.
- **Toolbar-first.** Every data view starts with a toolbar: search, filters, actions. No floating FABs.
- **Tables are first-class.** They may span full container width and receive the most layout rules.
- **Modals are for confirmation only.** Complex edits happen in slide-over panels or inline.

---

## 2. Page Shell

```
┌──────────────────────────────────────────────────────┐
│  Topbar (48px) OR  ┌─────────────────────────────┐   │
│                    │ Sidebar (220px, fixed)       │   │
│                    └─────────────────────────────┘   │
│  ┌────────────────────────────────────────────────┐  │
│  │  Page Header (40px)                            │  │
│  │  [Breadcrumb · Title]           [Actions]      │  │
│  │  border-bottom                                 │  │
│  └────────────────────────────────────────────────┘  │
│  ┌────────────────────────────────────────────────┐  │
│  │  Content Area  px-4 py-3                       │  │
│  └────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────┘
```

### Topbar (navStyle: topbar)
- Height: **48px** (vs 64px Calm SaaS)
- Background: `card`, `border-b border-border`
- Contents left-to-right: Logo (20px height) | Nav links (`text-sm`) | spacer | GlobalSearch | Notifications | Avatar
- Max inner width: **1440px** (wider than Calm SaaS — enterprise monitors)

### Sidebar (navStyle: sidebar)
- Width: **220px** fixed (no collapse by default; controlled by `sidebarCollapsible` flag)
- Background: `sidebar-background`
- Border-right: `1px solid sidebar-border`
- Nav items: `h-8`, `text-sm`, `px-3`, left `2px` accent border on active
- Section headers: `text-xs uppercase tracking-wider text-muted-foreground px-3 pt-4 pb-1`
- Footer: pinned avatar + workspace switcher at bottom

---

## 3. Content Grid

### Desktop (≥1280px)
- Max content width: **1440px**
- Outer padding: `px-4 py-3` (tighter than Calm SaaS `px-6 py-6`)
- Column system: 12-col CSS grid, `gap-4`

### Tablet (768px – 1279px)
- Sidebar collapses or hides (sheet overlay)
- Content padding: `px-3 py-2`
- Grid: 6-col, `gap-3`

### Mobile (<768px)
- Deprioritized. Data Dense Pro is a desktop-first product.
- Minimum viable: single column, bottom nav or hamburger menu.
- Tables switch to card-list view on mobile.

---

## 4. Standard Layout Patterns

### Primary: Full-width Data Table View

```
[Page Header — 40px, border-b]
[Toolbar — 40px: search + filters + actions, border-b]
[Table — stretches to full content width, sticky header]
[Pagination — 40px, border-t]
```

No outer card wrapper. Table sits directly on `background`.

### Dashboard / Overview

```
[KPI row — 5 across desktop, 3 tablet]  ← smaller cards than Calm
[gap-4]
[Chart area — 8 cols] [Summary widget — 4 cols]
[gap-4]
[Secondary table — 12 cols]
```

KPI grid: `grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-4`
KPI card height: fixed **80px** (compact stat card).

### Split View (List + Detail)

```
[List panel — 5 cols, fixed, scrollable]
[Detail panel — 7 cols, scrollable independently]
```

- List panel: compact table or list, `border-r border-border`
- Detail panel: form-like, `px-6 py-4`
- Both panels share the same page header breadcrumb

### Settings

```
[Settings nav — 2 cols]  [Content — 10 cols]
```
Settings nav items: `text-sm`, `h-8`. Max content width: 800px.

### Report / Analytics View

```
[Filter bar — full width, border-b, h-10]
[Chart row — multiple charts in a responsive grid]
[Data table — full width]
```

---

## 5. Page Header

Compact version — no subtitle by default:

```
┌────────────────────────────────────────────────────┐
│  [Breadcrumb text-xs muted] · [Page Title text-lg] │
│  ─────────────────────────────────  [CTA buttons]  │
└────────────────────────────────────────────────────┘
```

- Height: **40px** with single-line title, no subtitle
- Title: `text-lg font-semibold`, same line as breadcrumb separated by `/`
- CTA: right-aligned, `h-8` buttons
- Border-bottom: `1px solid border` (controlled by `pageHeaderDivider` flag)
- No hero area. No illustration. No subtitle unless it's a critical status line.

---

## 6. Toolbar Pattern

Every data view has a toolbar between the page header and the data:

```
[SearchInput h-8 w-64] [FilterDropdown] [FilterDropdown] [flex-1] [ColumnToggle] [Export] [PrimaryAction]
```

- Height: **40px** (`h-10`), `px-4`, `border-b border-border`
- Background: `card` or same as content (no contrast bg on toolbar)
- All toolbar inputs and buttons: `h-8`
- Toolbar does not scroll with table — stays sticky below page header

---

## 7. Section Spacing (within content area)

| Between | Gap |
|---|---|
| Page header → toolbar | 0 (adjacent, shared border) |
| Toolbar → table | 0 (adjacent) |
| Table → pagination | 0 (adjacent) |
| Dashboard card rows | `gap-4` (16px) |
| Dashboard sections | `space-y-6` (24px) |
| Form field rows | `space-y-3` (12px) |
| Inline elements | `gap-1.5` (6px) |

---

## 8. Slide-Over Panels (preferred over modals for editing)

| Size | Width | Use |
|---|---|---|
| `sm` | 360px | Quick edit, status change |
| `md` | 480px | Standard edit form |
| `lg` | 640px | Complex form, linked records |

- Slide in from **right** edge
- Backdrop: `bg-black/30`
- Header: `h-12 px-4 border-b` with title + close button
- Footer: `h-12 px-4 border-t` with Save + Cancel buttons
- Prefer slide-overs over full-page modals for edit flows

### Modals (confirmation only)

| Size | Width |
|---|---|
| `sm` | 400px |
| `md` | 520px |

---

## 9. Empty States

Minimal — no illustrations:

```
[Icon — 32px, muted-foreground]
[Title — text-sm font-medium]
[Description — text-xs text-muted-foreground, max-w-xs centered]
[CTA button — optional, h-8]
```

`py-10` vertical padding. No oversized empty state graphics.

---

## 10. Loading States

- Table rows: skeleton at same height as data rows, `animate-pulse`
- KPI values: `w-16 h-6` skeleton
- Charts: flat `bg-muted animate-pulse` rectangle
- **No full-page spinners.** Skeleton inline always.

---

## 11. Responsive Breakpoints

| Name | Width | Data Dense behavior |
|---|---|---|
| `md` | 768px | Sidebar hides, tables switch to card-list |
| `lg` | 1024px | Full layout, 12-col grid |
| `xl` | 1280px | Max layout with 1440px content cap |
| `2xl` | 1536px | No change |

---

*End of layout rules.*
