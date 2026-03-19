# Data Dense Pro — layout.rules.md
> Layout philosophy, page shells, grid system, and standard patterns.

---

## 1. Layout Philosophy

Data Dense Pro is built for **power users who live in the tool all day**.
The layout prioritizes:
- **Maximum data viewport** — sidebar and topbar are thin and unobtrusive
- **Predictable chrome** — users should never search for controls
- **Keyboard-first** — tab order, shortcuts, focus management are first-class
- **Progressive disclosure** — filters, bulk actions, and secondary info appear on demand

---

## 2. Page Shell

```
┌──────────────────────────────────────────────────────┐
│  TOPBAR  48px  (logo · search · user)                │
├───────────┬──────────────────────────────────────────┤
│           │  BREADCRUMB  32px                        │
│  SIDEBAR  ├──────────────────────────────────────────┤
│  220px    │  PAGE HEADER  48–56px                    │
│  (or 48px │  (title · subtitle · page actions)       │
│  collapsed│──────────────────────────────────────────┤
│  )        │  CONTENT AREA  (scrollable)              │
│           │                                          │
│           │                                          │
└───────────┴──────────────────────────────────────────┘
```

- Topbar: `fixed top-0 left-0 right-0 z-50 h-12`
- Sidebar: `fixed top-12 left-0 bottom-0 w-[220px] overflow-y-auto`
- Main: `ml-[220px] mt-12 min-h-[calc(100vh-48px)]`
- Content: `px-6 py-5`
- Collapsed sidebar: `ml-[48px]`

---

## 3. Grid System

- **12-column** grid within content area
- Gutter: `gap-4` (16px)
- Max content width: **1440px** — `mx-auto` centered

### Standard column spans

| Span | Columns | Use case                            |
|------|---------|-------------------------------------|
| 12   | full    | Table, full-width chart             |
| 8    | 2/3     | Primary content + metadata sidebar  |
| 6    | 1/2     | Two equal panels                    |
| 4    | 1/3     | Metric cards (3-up)                 |
| 3    | 1/4     | Metric cards (4-up)                 |

---

## 4. Standard Page Patterns

### 4.1 Data Table Page
```
[PAGE HEADER: title + "New +" button]
[FILTER BAR: search · dropdowns · date range · "Export"]
[BULK ACTIONS BAR: hidden until rows selected]
[TABLE: full-width, sticky header, paginated]
```

- Filter bar: `h-10 flex items-center gap-3 border-b pb-3`
- Bulk actions replace filter bar (slide-down animation allowed)
- Table lives in a `border rounded-none overflow-hidden` wrapper

### 4.2 Dashboard / Overview Page
```
[PAGE HEADER: title + date range picker]
[METRIC STRIP: 4×col-3 metric cards]
[CHART ROW: col-8 primary chart + col-4 secondary chart]
[TABLE ROW: col-12 recent activity table]
```

- Metric strip: `grid grid-cols-4 gap-4`
- Charts row: `grid grid-cols-12 gap-4 mt-4`
- Max 2 chart rows before content becomes a separate page

### 4.3 Settings Page
```
[PAGE HEADER]
[TWO-COLUMN LAYOUT: col-3 settings nav · col-9 settings panel]
  Settings nav: vertical list, 13px, active indicator left bar
  Settings panel: max-w-[560px] form sections with border-b dividers
```

- Settings nav items: 32px height, `px-3`
- Form section: `py-5 border-b last:border-0`
- Section title: 14px / 600 + 12px description below

### 4.4 Detail / Record Page
```
[PAGE HEADER: back link · record title · status badge · actions]
[TAB BAR: overview · activity · settings · …]
[TAB CONTENT AREA]
  └─ Two-column: col-8 main · col-4 metadata sidebar
```

- Tab bar: `border-b` · tab height 40px · 14px / 500
- Metadata sidebar: `border-l pl-5`
- Metadata row: label (12px muted) above value (14px)

---

## 5. Section Spacing

| Context              | Value       |
|----------------------|-------------|
| Page content top     | `pt-5`      |
| Between major sections| `mt-6`     |
| Between related cards| `mt-4`      |
| Within a card/panel  | `p-4`       |
| Form section spacing | `py-5`      |

---

## 6. Modal / Drawer Sizing

| Size   | Width    | Use                              |
|--------|----------|----------------------------------|
| sm     | 400px    | Confirm dialogs, quick forms     |
| md     | 560px    | Standard create/edit forms       |
| lg     | 720px    | Multi-step forms, previews       |
| xl     | 960px    | Data comparison, code editors    |
| Drawer | 480px    | Record detail peek, filters      |

- Modal: `rounded-sm` (4px) · no colored headers
- Header: `px-5 py-4 border-b` · title `16px/600` + optional subtitle
- Footer: `px-5 py-3 border-t flex justify-end gap-2`
- Backdrop: `bg-black/40`

---

## 7. Empty & Loading States

### Empty Table
```
[table header row]
[  centered icon (32px, muted)  ]
[  "No {records} found"  14px   ]
[  "Try adjusting your filters" 12px muted ]
[  [Reset filters] ghost button  ]
```
- Min height for empty area: 240px

### Loading
- **Table skeleton:** 5 rows × column-width gray bars, `animate-pulse`
- **Metric cards:** full card gray block `animate-pulse`
- **Charts:** gray rectangle placeholder, no skeleton lines
- **Never block page with full-screen spinner**

---

## 8. Responsive Breakpoints

| Breakpoint | Width  | Behavior                                      |
|------------|--------|-----------------------------------------------|
| `2xl`      | 1536px | Default — full layout                         |
| `xl`       | 1280px | Sidebar auto-collapses if < 3 nav sections    |
| `lg`       | 1024px | Sidebar collapses to icon rail                |
| `md`       | 768px  | Sidebar hidden (drawer), top nav hamburger    |
| `sm`       | 640px  | Single-column, tables → card list view        |

- **Mobile is degraded-graceful**, not mobile-first — this is a desktop app
- Metric cards: 4-up → 2-up → 1-up
- Chart rows collapse to single column on `md`

---

## 9. Z-Index Stack

| Layer         | z-index |
|---------------|---------|
| Page content  | 0       |
| Sticky header | 10      |
| Sidebar       | 20      |
| Topbar        | 50      |
| Dropdown/menu | 100     |
| Modal backdrop| 200     |
| Modal         | 210     |
| Toast         | 300     |
| Tooltip       | 400     |
