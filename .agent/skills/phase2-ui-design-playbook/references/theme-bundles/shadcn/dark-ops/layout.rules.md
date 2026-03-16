# Dark Ops — layout.rules.md
> Layout philosophy, page shells, grid system, and standard patterns.

---

## 1. Layout Philosophy

Dark Ops is built for **operators, analysts, and power users** in high-stakes environments — SOC dashboards, trading terminals, infrastructure monitors, data pipelines. Layout decisions flow from three rules:

1. **Information density over whitespace.** Every blank area is wasted signal capacity.
2. **Status is always visible.** Critical indicators must never be scrolled out of view.
3. **Keyboard over mouse.** Layout supports rapid keyboard navigation; mouse is secondary.

---

## 2. Page Shell

```
┌──────────────────────────────────────────────────────────┐
│  TOPBAR  44px  [LOGO] ─────────────── [STATUS] [USER]    │
├───────────┬──────────────────────────────────────────────┤
│           │  BREADCRUMB  28px  [SYS > MODULE > SCREEN]   │
│  SIDEBAR  ├──────────────────────────────────────────────┤
│  200px    │  PAGE HEADER  40px                           │
│           │  [PAGE_TITLE] ──── [TIMESTAMP] [ACTIONS]     │
│           ├──────────────────────────────────────────────┤
│           │  CONTENT AREA  (scrollable)                  │
│           │                                              │
│           │                                              │
├───────────┴──────────────────────────────────────────────┤
│  STATUS BAR  22px  [USER@SYS] [LAST_ACTION] [SYS:OK]     │
└──────────────────────────────────────────────────────────┘
```

- Topbar: `fixed top-0 left-0 right-0 z-50 h-11`
- Status bar: `fixed bottom-0 left-0 right-0 z-50 h-[22px]`
- Sidebar: `fixed top-11 left-0 bottom-[22px] w-[200px]`
- Main: `ml-[200px] mt-11 mb-[22px] overflow-y-auto`
- Content: `px-5 py-4`
- Collapsed sidebar: `ml-[40px]`

---

## 3. Grid System

- **12-column grid** within content area
- Gutter: `gap-3` (12px) — tighter than Data Dense Pro
- Max content width: **none** — Dark Ops fills the viewport

### Column spans

| Span | Columns | Use case                           |
|------|---------|------------------------------------|
| 12   | full    | Primary terminal/feed view         |
| 8    | 2/3     | Main panel + info sidebar          |
| 6    | 1/2     | Split-view monitors                |
| 4    | 1/3     | Three-panel status grid            |
| 3    | 1/4     | Four metric strips                 |
| 2    | 1/6     | Six KPI indicators                 |

---

## 4. Standard Page Patterns

### 4.1 Monitor / Dashboard Page
```
[PAGE HEADER: title + live timestamp + refresh interval + [PAUSE]]
[ALERT BANNER: full-width, only if CRIT/WARN active]
[KPI STRIP: 6×col-2 inline metrics — status, value, delta]
[PRIMARY PANEL row: col-8 main chart/feed · col-4 status list]
[SECONDARY row: col-4 · col-4 · col-4 three monitors]
```

- KPI strip items: 40px height · monospace · `[STATUS]` prefix
- Live feed: auto-scrolling list, newest at top, max 100 items before virtualize

### 4.2 Data Table / Log Page
```
[PAGE HEADER: title + record count + [EXPORT] [FILTER] [REFRESH]]
[FILTER ROW: search · level select · time range · [CLEAR]]
[TABLE: full-width, sticky header, infinite scroll OR paginated]
[LOG DETAIL PANEL: 400px right drawer on row click]
```

- Log rows: color-coded left border per severity
- Search: regex-capable, `pattern` placeholder text
- Row expand: click to inline-expand detail beneath row (no drawer)

### 4.3 System / Config Page
```
[PAGE HEADER: [SYSTEM CONFIG] + [SAVE] [REVERT]]
[TWO-COLUMN: col-3 section nav · col-9 config panel]
  Section nav: ALL CAPS items, active = cyan left bar
  Config panel: field groups in bordered panels, no cards
```

- Config fields display in `key = value` style where possible
- JSON/YAML editors: full-width code editor component, monospace, line numbers

### 4.4 Detail / Record Page (Investigate)
```
[PAGE HEADER: [←BACK] · [RECORD_ID] · status badge · [ACTION MENU ▾]]
[TAB BAR: OVERVIEW · TIMELINE · RAW DATA · RELATED]
[TAB CONTENT]
  └─ col-7 main · col-5 metadata rail
```

- Tab labels: uppercase monospace · active = cyan underline `2px`
- Metadata rail: monospace `KEY:` labels + values, tightly stacked 24px rows
- Raw data tab: full-width code block, copyable

---

## 5. Panel / Section Spacing

| Context                  | Value    |
|--------------------------|----------|
| Content area top padding | `pt-4`   |
| Between major sections   | `mt-4`   |
| Between related panels   | `mt-3`   |
| Panel internal padding   | `p-3`    |
| Section header           | `mb-2`   |

---

## 6. Modal / Overlay Sizing

| Size   | Width   | Use                                  |
|--------|---------|--------------------------------------|
| sm     | 360px   | Confirm/abort dialogs                |
| md     | 520px   | Quick forms, config overrides        |
| lg     | 700px   | Detail views, code review            |
| fullscreen | 100vw | Terminal sessions, raw feeds      |
| Drawer | 440px   | Record detail, log inspector         |

- Modals: `rounded-none` — sharp corners only
- Header: `border-b hsl(border)` + `[MODAL_TITLE]` uppercase
- Backdrop: `bg-black/70` — darker than standard

---

## 7. Live Data Patterns

- **Polling indicator:** small `animate-ping` dot top-right of live panels
- **Last-updated timestamp:** always visible beneath panel title (`11px muted`)
- **Stale data warning:** border changes to amber `hsl(chart-3)` after configured threshold
- **New row animation:** none — rows snap in immediately (no slide/fade)
- **Auto-scroll:** live feeds auto-scroll to newest; `[PAUSE]` button freezes

---

## 8. Empty & Loading States

### Empty
```
─────────────────────────────
     NO DATA
     [AWAITING INPUT]
─────────────────────────────
```
- ASCII border-top/bottom, centered 3-line block, 11px uppercase

### Loading
```
[LOADING...] ▌   (blinking cursor, 13px cyan)
```
- No skeletons — single-line `[LOADING...]` text with blinking cursor
- Placed at top of content area, not centered

### Error
```
[CRIT] FAILED TO LOAD: {error_message}
       [RETRY] [DISMISS]
```
- Full-width banner at top of content, `border-b destructive`

---

## 9. Responsive Behavior

Dark Ops is **desktop-only**. No mobile optimization.

| Breakpoint | Width  | Behavior                                   |
|------------|--------|--------------------------------------------|
| `2xl`      | 1536px | Optimal — use full grid                    |
| `xl`       | 1280px | Default target                             |
| `lg`       | 1024px | Sidebar collapses to 40px icon rail        |
| `md`       | 768px  | Show "NOT OPTIMIZED FOR THIS VIEWPORT" banner, basic layout preserved |
| `< md`     | —      | Show "DESKTOP REQUIRED" full-screen message |

---

## 10. Z-Index Stack

| Layer          | z-index |
|----------------|---------|
| Page content   | 0       |
| Sticky header  | 10      |
| Sidebar        | 20      |
| Status bar     | 30      |
| Topbar         | 50      |
| Dropdown       | 100     |
| Modal backdrop | 200     |
| Modal          | 210     |
| Toast          | 300     |
| Tooltip        | 400     |
| Alert overlay  | 500     |
