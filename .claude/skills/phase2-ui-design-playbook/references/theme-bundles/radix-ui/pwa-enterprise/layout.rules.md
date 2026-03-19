# PWA Enterprise — Layout Rules

> **Status:** LOCKED  
> **Version:** 1.0  
> **Layout ethos:** Mobile-first, always. Desktop is an enhancement. Every layout decision starts from a 390px screen and scales up.

---

## 1. Layout Philosophy

- **Design for the smallest screen first.** Every component must work at 390px width before being enhanced for tablet and desktop.
- **One task per screen.** No multi-panel views on mobile. Split views only at tablet+ breakpoints.
- **Thumb-zone awareness.** Primary actions sit in the bottom 40% of the screen on mobile.
- **Safe areas are real.** Always account for `env(safe-area-inset-bottom)` on iOS.
- **Persistent navigation stays at the bottom on mobile, side on desktop.**

---

## 2. Page Shell — Mobile

```
┌───────────────────────────────────┐
│  Top App Bar (56px)               │
│  [← Back] [Title]    [Action icon]│
│  border-b                         │
├───────────────────────────────────┤
│                                   │
│  Content Area                     │
│  (scrollable, pb-safe)            │
│                                   │
│                                   │
├───────────────────────────────────┤
│  Bottom Tab Bar (56px + safe area)│
└───────────────────────────────────┘
```

### Top App Bar (mobile)
- Height: **56px**
- Background: `card` (white)
- Border-bottom: `1px solid border`
- Left: Back button (ghost, 44px) OR hamburger menu icon
- Center: Page title `text-base font-semibold`
- Right: Up to 2 icon action buttons (ghost, 44px each)
- **No breadcrumbs on mobile.** Back button is the breadcrumb.

### Bottom Tab Bar (navStyle: bottomTab)
- Height: **56px** + `padding-bottom: env(safe-area-inset-bottom)`
- Background: `tab-bar-bg`
- Border-top: `1px solid tab-bar-border`
- Max 5 tabs. Labels in `text-[10px] font-medium mt-0.5`.
- Fixed at bottom: `fixed bottom-0 left-0 right-0 z-50`

---

## 3. Page Shell — Tablet (768px+)

```
┌──────────────────────────────────────────────────┐
│ ┌────────────┐  ┌──────────────────────────────┐ │
│ │ Sidebar    │  │ Topbar (56px, optional)       │ │
│ │ 240px      │  ├──────────────────────────────┤ │
│ │            │  │ Content Area  px-5 py-4      │ │
│ │            │  │                              │ │
│ └────────────┘  └──────────────────────────────┘ │
└──────────────────────────────────────────────────┘
```

- Sidebar appears, bottom tab bar hides
- Sidebar: 240px, `sidebar-background`, `border-r sidebar-border`
- Top app bar transitions to a desktop page header

---

## 4. Content Grid

### Mobile (<768px)
- Width: 100%
- Padding: `px-4 py-3`
- Layout: single column, `space-y-3`
- No grid. Stack everything.

### Tablet (768px – 1023px)
- Max width: 720px, centered
- Padding: `px-5 py-4`
- Grid: 2-col `gap-4` for cards, 1-col for forms

### Desktop (≥1024px)
- Max content width: **1200px**
- Padding: `px-6 py-5`
- Grid: 12-col, `gap-5`

---

## 5. Standard Layout Patterns

### List → Detail (primary mobile pattern)

```
Mobile:
  [List screen] → tap → [Detail screen]  (full-screen push)

Tablet+:
  [List — 4 cols] | [Detail — 8 cols]  (side-by-side)
```

- List items: full-width, min 56px height, `border-b`.
- Detail screen back button: top-left, always visible.
- No "floating detail panel" on mobile.

### Form Screen

```
Mobile:
  [Top App Bar with title]
  [Scrollable form, single column]
  [Sticky footer: Cancel | Save (full-width)]

Tablet+:
  [Centered panel, max-w-lg, card elevated]
  [Footer inside card]
```

- Sticky form footer: `fixed bottom-0 left-0 right-0`, `px-4 pb-4 pt-3`, `bg-background border-t border-border`
- Include safe area in footer: `padding-bottom: calc(1rem + env(safe-area-inset-bottom))`

### Dashboard / Overview

```
Mobile:
  [Greeting / summary banner]
  [KPI cards — 2-col grid]
  [Recent activity list]
  [Quick action buttons — 2-col grid]

Tablet+:
  [KPI row — 4 across]
  [Chart — 8 cols] [Summary — 4 cols]
  [Activity list — 12 cols]
```

### Settings Screen

```
Mobile:
  Grouped list sections (iOS-style)
  Each section: header + items in elevated card

Tablet+:
  [Settings nav — 3 cols] [Content — 9 cols]
```

---

## 6. Page Header (Tablet+)

```
┌──────────────────────────────────────────────────┐
│  [Page title — text-xl font-bold]   [Primary CTA]│
│  [Subtitle — text-sm muted]                      │
│  border-b                                        │
└──────────────────────────────────────────────────┘
```

- Height: **56px** without subtitle, **72px** with
- CTA: `h-11` button, right-aligned

---

## 7. Section Spacing

| Context | Gap |
|---|---|
| Mobile list items | `space-y-2` (or divider) |
| Mobile sections | `space-y-4` |
| Mobile card grid | `gap-3` |
| Tablet+ card grid | `gap-5` |
| Tablet+ sections | `space-y-6` |
| Form field rows | `space-y-4` |
| Inline (icon + label) | `gap-2` |

---

## 8. Bottom Sheets (mobile-first overlays)

Preferred over modals on mobile.

| Size | Height | Use |
|---|---|---|
| `peek` | 30vh | Quick info, confirm |
| `half` | 50vh | Short forms, filters |
| `full` | 90vh | Long forms, multi-step |

- Drag handle: centered 4×32px pill, `bg-border`, `rounded-full`, `mt-2 mb-4`.
- Background: `card`
- Rounded top corners: `rounded-t-[20px]`
- Safe area: `padding-bottom: env(safe-area-inset-bottom)`
- Backdrop: `bg-black/40`
- On tablet+, bottom sheets become `Dialog` (centered modal).

### Modal (tablet+ only)
- `sm`: 400px
- `md`: 520px

---

## 9. Empty States

```
Mobile:
  [Icon — 48px, muted-foreground]
  [Title — text-base font-semibold]
  [Description — text-sm text-muted-foreground, max-w-[260px] centered]
  [CTA — full-width on mobile, auto on desktop]
```

`py-16`. Centered vertically in the content area.

---

## 10. Loading States

- List: 5 skeleton list items (same height as real items)
- Cards: skeleton with shimmer `animate-pulse`
- Full-screen initial load: skeleton of the entire first-view layout (no spinner)
- Action buttons: spinner + disabled, maintain width
- Pull-to-refresh: native `overscroll-contain` + loading indicator at top

---

## 11. PWA-Specific Layout Rules

- **Install prompt:** bottom sheet `peek` size, dismissible, appears after 2nd session.
- **Offline banner:** full-width, below top app bar, `bg-warning/15`, `text-sm`, sticky.
- **Splash screen:** uses `--primary` as background color in manifest.
- **Status bar color** (manifest): matches `--card` (white) in light mode.
- **Viewport:** always include `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">`.

---

## 12. Responsive Breakpoints

| Breakpoint | Width | PWA behavior |
|---|---|---|
| (base) | 0px | Mobile layout, bottom tabs |
| `sm` | 640px | Slightly wider mobile, 2-col grids |
| `md` | 768px | Tablet — sidebar appears, bottom tabs hide |
| `lg` | 1024px | Desktop — full layout |
| `xl` | 1280px | Max content width cap |

---

*End of layout rules.*
