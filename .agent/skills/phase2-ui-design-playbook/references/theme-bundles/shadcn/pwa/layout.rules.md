# PWA — layout.rules.md
> Layout philosophy, page shells, patterns, and responsive behavior.

---

## 1. Layout Philosophy

PWA is built for **enterprise tools that workers use on any device** — field workers on phones, managers on tablets, analysts on desktops. Layout decisions flow from three rules:

1. **Mobile shell is the canonical experience.** Design mobile first; enhance for larger screens.
2. **Navigation adapts, content adapts.** Shell changes per breakpoint; content reflows, not rebuilds.
3. **Enterprise context.** Users are authenticated employees. Minimize friction; maximize task completion.

---

## 2. Page Shell — Mobile (`< md`, default)

```
┌─────────────────────────────────┐
│  TOP APP BAR  52px              │  ← fixed top
│  [☰] [Page Title]    [🔔] [👤] │
├─────────────────────────────────┤
│                                 │
│  PAGE CONTENT                   │  ← scrollable
│  (px-4, pt-3)                   │
│                                 │
│                                 │
├─────────────────────────────────┤
│  BOTTOM TAB BAR  56px           │  ← fixed bottom
│  [🏠Home] [📋List] [+] [👤Me]  │
└─────────────────────────────────┘
```

- Top bar: `fixed top-0 left-0 right-0 z-50 h-[52px] pt-[env(safe-area-inset-top)]`
- Bottom nav: `fixed bottom-0 left-0 right-0 z-50 h-[56px] pb-[env(safe-area-inset-bottom)]`
- Content: `pt-[52px] pb-[56px]` + safe areas
- FAB: `fixed bottom-[72px] right-4` (above bottom nav)

---

## 3. Page Shell — Tablet (`md–lg`)

```
┌─────────────────────────────────────────────┐
│  TOP APP BAR  52px                           │  ← fixed
├────────────┬────────────────────────────────┤
│            │  PAGE HEADER                   │
│  SIDEBAR   │  [Title]           [Actions]   │
│  240px     ├────────────────────────────────┤
│  (list     │  PAGE CONTENT                  │
│  style)    │  (px-5, py-4)                  │
│            │                                │
└────────────┴────────────────────────────────┘
```

- Sidebar: `fixed top-[52px] left-0 bottom-0 w-[240px] border-r`
- Main: `ml-[240px] mt-[52px]`

---

## 4. Page Shell — Desktop (`> lg`)

```
┌──────────────────────────────────────────────────────┐
│  TOP APP BAR  52px  [Logo]              [🔔] [👤]    │
├────────────┬─────────────────────────────────────────┤
│            │  BREADCRUMB  36px                       │
│  SIDEBAR   ├─────────────────────────────────────────┤
│  260px     │  PAGE HEADER  56px                      │
│            │  [Title + subtitle]    [Primary Action] │
│            ├─────────────────────────────────────────┤
│            │  CONTENT  (px-8 py-6)                   │
│            │                                         │
└────────────┴─────────────────────────────────────────┘
```

- Sidebar: `fixed top-[52px] left-0 bottom-0 w-[260px]`
- Main: `ml-[260px] mt-[52px]`
- Content: `max-w-[1280px] mx-auto`

---

## 5. Grid System

### Mobile
- Single column, full-width
- Exception: metric cards → 2-col grid

### Tablet
- 8-column grid · `gap-4`
- Cards: col-4 (2-up)

### Desktop
- 12-column grid · `gap-5`
- Dashboard: col-3 metric cards (4-up), col-8/col-4 chart split

---

## 6. Standard Page Patterns

### 6.1 List / Feed Page (most common)
**Mobile:**
```
[PAGE HEADER: title + count badge]
[SEARCH BAR: full-width, sticky on scroll]
[FILTER CHIPS: horizontal scroll row]
[CONTENT LIST: card-style items, infinite scroll]
[FAB: + New]
```
- Filter chips: 32px height, `rounded-full`, horizontal scroll `overflow-x-auto`
- List items: bordered cards, `rounded-lg`, tappable

**Desktop:**
```
[PAGE HEADER + [+ New] button]
[FILTER BAR + TABLE VIEW]
```

### 6.2 Form / Create Page
**Mobile:** Full-screen sheet or dedicated route
```
[TOP BAR: [✕ Cancel]  [Title]  [Save →]]
[FORM CONTENT: single column, scrollable]
[STICKY FOOTER: [Cancel] [Save] full-width buttons]
```

**Desktop:** Modal (560px md) or inline panel

- Multi-step forms: step indicator below top bar (step dots)
- Each step: max 4 fields
- Save/Next: always fixed footer or sticky bottom

### 6.3 Detail / View Page
**Mobile:**
```
[TOP BAR: [← Back]  [Title]  [⋮ More]]
[HERO SECTION: key metric or status]
[TAB BAR: sticky, 3-4 tabs]
[TAB CONTENT]
```

**Desktop:** Master-detail layout
```
[LIST col-4] [DETAIL col-8]
             └─ Header, tabs, content, metadata
```

### 6.4 Dashboard Page
**Mobile:**
```
[GREETING + date]
[2-col metric grid]
[RECENT ACTIVITY list]
[TASKS / TODO section]
```

**Desktop:**
```
[PAGE HEADER + date range picker]
[4-col metric strip]
[col-8 primary chart + col-4 summary panel]
[col-12 recent activity table]
```

---

## 7. Section Spacing

| Context                | Mobile   | Desktop  |
|------------------------|----------|----------|
| Page top padding       | `pt-3`   | `pt-5`   |
| Between major sections | `mt-5`   | `mt-6`   |
| Between cards          | `mt-3`   | `mt-4`   |
| Card internal padding  | `p-4`    | `p-4`    |
| Form field gap         | `gap-y-4`| `gap-y-3`|

---

## 8. Sheet / Drawer / Modal

| Type       | Mobile             | Desktop         |
|------------|--------------------|-----------------|
| Sheet      | Bottom sheet, 90vh | Side drawer 400px|
| Modal      | Full-screen        | Centered modal  |
| Confirm    | Bottom sheet 280px | Dialog 400px    |
| Menu       | Bottom sheet list  | Popover dropdown|

- Bottom sheets: handle bar at top · swipe-to-dismiss · `rounded-t-2xl`
- Full-screen modals (mobile): slide-up animation `300ms ease-out`
- Desktop modals: `radius-lg` · `shadow-2xl` · `backdrop-blur-sm`

---

## 9. Empty & Loading States

### Loading — Mobile
- Top content: skeleton cards (shape-matching, `animate-pulse`)
- Tab changes: instant with skeleton content
- Pull-to-refresh: spinner centered at top of scroll area

### Loading — Desktop
- Same skeleton pattern as Data Dense Pro
- No full-screen blocking loader

### Empty
```
[Centered icon — 48px, muted]
["No {items} yet" — 18px/600]
["Tap + to create your first {item}" — 15px/muted]
[+ Create button]
```
- Min height: 300px (mobile) · 240px (desktop)

### Offline
- Persistent banner below top bar
- `[📶 Offline — viewing cached data]` amber, dismissible

---

## 10. Responsive Breakpoints

| Breakpoint | Width  | Shell                          |
|------------|--------|--------------------------------|
| `sm`       | 640px  | Mobile shell (default)         |
| `md`       | 768px  | Tablet — sidebar appears       |
| `lg`       | 1024px | Desktop — sidebar full width   |
| `xl`       | 1280px | Desktop — max content width    |

- Bottom nav hidden at `md+`
- FAB repositions to bottom-right at `md+`
- Top bar loses hamburger at `lg+`
- Table view appears at `md+`; card-list below

---

## 11. PWA-Specific Behaviors

- **App manifest:** `display: standalone` — hide browser chrome
- **Status bar area:** always account for `env(safe-area-inset-top)` in top bar
- **Home indicator area:** always account for `env(safe-area-inset-bottom)` in bottom nav
- **Scroll behavior:** `overscroll-behavior: none` on `<body>` — prevent bounce
- **Viewport:** `<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">`
- **Theme color meta:** set to topbar background color for native browser theming
- **Transition:** route changes use `translateY(4px) → translateY(0)` + `opacity` 200ms

---

## 12. Z-Index Stack

| Layer          | z-index |
|----------------|---------|
| Page content   | 0       |
| List headers   | 5       |
| Tab bar (bottom nav) | 50 |
| Top app bar    | 50      |
| FAB            | 60      |
| Bottom sheet   | 100     |
| Modal backdrop | 200     |
| Modal          | 210     |
| Toast          | 300     |
| Tooltip        | 400     |
