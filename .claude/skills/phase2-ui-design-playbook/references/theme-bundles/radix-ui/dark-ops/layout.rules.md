# Dark Ops — Layout Rules

> **Status:** LOCKED  
> **Version:** 1.0  
> **Layout ethos:** Command centre at rest. Information immersive. The UI disappears; the data takes over.

---

## 1. Layout Philosophy

- **The screen is the canvas.** Dark background lets content surfaces (cards, tables, terminals) read as lit panels on a dark field.
- **Sidebar is the command rail.** It anchors the user's spatial awareness. Prefer sidebar over topbar.
- **No page heroes, no decorative headers.** Every header is functional.
- **Contrast is hierarchy.** Use brightness and color temperature, not just size, to create visual hierarchy.
- **Full-bleed tables and charts.** Data fills its container — no unnecessary inner margins on data surfaces.

---

## 2. Page Shell

```
┌──────────────────────────────────────────────────────┐
│ ┌──────────┐  ┌───────────────────────────────────┐  │
│ │ Sidebar  │  │ Page Header (48px, border-b)       │  │
│ │ 240px    │  ├───────────────────────────────────┤  │
│ │ dark     │  │ Content Area (px-6 py-5, scroll)  │  │
│ │ surface  │  │                                   │  │
│ │          │  │                                   │  │
│ └──────────┘  └───────────────────────────────────┘  │
└──────────────────────────────────────────────────────┘
```

### Sidebar (navStyle: sidebar) — recommended default
- Width: **240px** expanded, **56px** icon rail when collapsed
- Background: `sidebar-background` (darker than main bg)
- Right border: `1px solid sidebar-border`
- Logo zone: `h-14`, centered logo, `border-b sidebar-border`
- Nav items: `h-10`, `px-3`, active = left `2px solid primary` + `bg-accent`
- Bottom zone: workspace name + avatar, `border-t sidebar-border`

### Topbar (navStyle: topbar)
- Height: **56px**
- Background: `background` — seamless with page (no surface contrast)
- Bottom border: `1px solid border`
- Left: Logo | Nav links (`text-sm font-medium`)
- Right: Search | Notifications | Avatar

---

## 3. Content Grid

### Desktop (≥1200px)
- Max content width: **1400px**
- Outer padding: `px-6 py-5`
- Grid: 12-col, `gap-5`

### Tablet (768px – 1199px)
- Sidebar collapses to icon rail (56px)
- Padding: `px-4 py-4`
- Grid: 6-col, `gap-4`

### Mobile (<768px)
- Sidebar hidden — hamburger triggers `Sheet` overlay
- Padding: `px-4 py-3`
- Grid: 1-col

---

## 4. Standard Layout Patterns

### Command Dashboard (primary)

```
[Status bar — optional, full-width, h-8, bg-surface-2, border-b]
[KPI row — 4 cards across]
[gap-5]
[Primary chart — 7 cols, full height] [Activity feed / alerts — 5 cols]
[gap-5]
[Data table — 12 cols]
```

KPI cards: `grid-cols-2 lg:grid-cols-4 gap-5`
KPI card height: **88px** with monospaced value + delta + label.

### Monitoring / Live View

```
[Status bar (live) — full-width h-8, animated dot indicators]
[Metric grid — 3×2 chart panels, equal size]
[Event log — full-width, compact table, auto-scrolling]
```

Charts in equal grid: `grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5`
Chart panel fixed height: **200px**

### Settings (dark variant)

```
[Settings sidebar — 3 cols, bg-card, border-r]
[Content — 9 cols, max-w-2xl]
```

Settings sidebar: `text-sm` items, same height as main nav items.

### Developer / Logs View

```
[Filter bar — h-10, border-b]
[Left: log list — 4 cols, compact, scrollable]
[Right: log detail / terminal — 8 cols, bg-surface-2, monospaced]
```

---

## 5. Page Header

```
┌────────────────────────────────────────────────────────┐
│ [Icon 20px]  [Page Title — text-xl font-bold]          │
│              [Breadcrumb or status badge — text-xs]    │
│ ──────────────────────────────────────  [Actions h-10] │
└────────────────────────────────────────────────────────┘
```

- Height: **48px** single-line, **64px** with status badge line
- Title: `text-xl font-bold` — slightly larger than Data Dense, commands authority
- Optional status badge inline with title (e.g. "● Live" in `success` color)
- Border-bottom: `1px solid border`

---

## 6. Status Bar (optional, live products)

A full-width bar above the content area for system health / live status:

```
[● All systems operational]  [Latency: 42ms]  [Uptime: 99.98%]  [Last sync: 2s ago]
```

- Height: **32px** (`h-8`)
- Background: `surface-2`
- Font: `text-xs font-medium`
- Dot indicators: 8px, `rounded-full`, `success` / `warning` / `destructive` color
- Controlled by `statusBar` flag.

---

## 7. Section Spacing

| Between | Gap |
|---|---|
| Page header → content | `mt-5` (20px) |
| KPI row → chart row | `mt-5` |
| Dashboard sections | `space-y-6` (24px) |
| Card grid gap | `gap-5` (20px) |
| Within a card | `space-y-4` |
| Form fields | `space-y-4` |
| Inline elements | `gap-2` |

---

## 8. Overlays & Panels

### Slide-over Panel
| Size | Width | Use |
|---|---|---|
| `sm` | 380px | Quick edits |
| `md` | 520px | Standard form |
| `lg` | 680px | Log detail, config |
| `xl` | 860px | Full record, split view |

- Backdrop: `bg-black/60` (darker than Calm/Data Dense — suits dark theme)
- Panel bg: `surface-3` — lightest surface, stands out from main bg
- Header: `h-14 px-5 border-b border-border`

### Modals
- Confirmation: max-w `420px`
- Standard: max-w `560px`
- Backdrop: `bg-black/60`

---

## 9. Empty States

Dark, minimal, no illustrations:

```
[Lucide icon — 40px, muted-foreground/40]
[Title — text-sm font-semibold, text-foreground/80]
[Description — text-xs text-muted-foreground, max-w-xs centered]
[CTA — optional, outline variant h-9]
```

`py-12`. Faded icon keeps it ambient, not decorative.

---

## 10. Loading & Live States

- Skeletons: `bg-surface-2 animate-pulse` rounded at `var(--radius)`
- Live indicators: `8px rounded-full bg-success animate-pulse` ("breathing" dot)
- Chart loading: `bg-surface-2` rectangle, same size as chart, shimmer
- Terminal streaming: fade-in each line `opacity-0 → opacity-100` over 100ms
- **No full-page spinners.** Loading is always inline.

---

## 11. Responsive Breakpoints

| Breakpoint | Width | Dark Ops behavior |
|---|---|---|
| `md` | 768px | Sidebar → icon rail |
| `lg` | 1024px | Full layout |
| `xl` | 1280px | Optimal width |
| `2xl` | 1536px | Max 1400px content, centered |

---

*End of layout rules.*
