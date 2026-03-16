# PWA Enterprise — Bundle Rules (Component Contract)

> **Status:** LOCKED  
> **Base system:** shadcn/ui (Tailwind + Radix UI)  
> **Version:** 1.0  
> **Design ethos:** Native app feel on the web. Touch-first. Fast. Simple enough for occasional enterprise users, not just power users.

---

## 1. Typography

| Role | Family | Weight | Size | Notes |
|---|---|---|---|---|
| Display / H1 | `Plus Jakarta Sans` | 700 | 1.5rem–2rem | Letter-spacing: -0.01em |
| Heading H2–H3 | `Plus Jakarta Sans` | 600 | 1.125rem–1.375rem | |
| Body | `Plus Jakarta Sans` | 400 | 0.9375rem (15px) | Slightly larger than desktop SaaS — better on mobile |
| Mono / Code | `Fira Code` | 400 | 0.8125rem | Tabular nums on |
| Label / Caption | `Plus Jakarta Sans` | 500 | 0.8125rem | Muted, used for form labels, nav labels |

- Body at **15px** — optimized for mobile readability without accessibility mode.
- No typeface under 13px on mobile. Enforce via Tailwind `text-xs` minimum only on desktop contexts.
- **Never introduce new typefaces.**

---

## 2. Buttons — Touch-Optimized

| Variant | Height | Radius | Min width | Notes |
|---|---|---|---|---|
| `default` (primary) | 48px (`h-12`) | `var(--radius)` | 120px | Large touch target |
| `secondary` | 44px (`h-11`) | `var(--radius)` | 100px | |
| `outline` | 44px (`h-11`) | `var(--radius)` | 100px | |
| `destructive` | 44px (`h-11`) | `var(--radius)` | 100px | |
| `ghost` | 44px (`h-11`) | `var(--radius)` | 44px | Min 44×44px touch area |
| `link` | auto | none | auto | Inline only, underline on hover |

- **Minimum touch target:** 44×44px on all interactive elements. Non-negotiable for WCAG compliance.
- Full-width buttons (`w-full`) are preferred in mobile forms.
- Icon + label: `gap-2`, icon 20px.
- Loading state: spinner replaces label, button width locked.

---

## 3. Form Inputs — Mobile-First

| Element | Height | Radius | Font size | Notes |
|---|---|---|---|---|
| `Input` | 48px (`h-12`) | `var(--radius)` | `text-base` (16px) | 16px prevents iOS zoom-on-focus |
| `Textarea` | auto, min 96px | `var(--radius)` | `text-base` | |
| `Select` | 48px (`h-12`) | `var(--radius)` | `text-base` | Native select on mobile when possible |
| `Checkbox` | 20px | 4px | — | Larger hit area: wrapped in 44×44 touch zone |
| `Switch` | 28px | pill | — | Slide gesture supported |
| `Label` | auto | — | `text-sm font-medium` | |

- **Input font-size must be 16px (text-base) on mobile** — prevents iOS auto-zoom.
- Auto-correct and auto-capitalize: set `inputmode`, `autocorrect`, `autocapitalize` appropriately per field.
- Number inputs: `inputmode="numeric"` for phone numbers, amounts.
- Required fields: inline `*` in `destructive` + aria-required.

---

## 4. Cards

| Style (via flag) | Border | Shadow | Radius |
|---|---|---|---|
| `outlined` | `1px solid border` | none | `var(--radius)` |
| `elevated` | none | `0 2px 8px rgba(0,0,0,0.08)` | `var(--radius)` |

- Cards are **tappable** — add `cursor-pointer` and `hover:bg-muted/30 active:scale-[0.99]` when the whole card is a link.
- Card padding: `p-4` mobile, `p-5` desktop.
- Cards in lists: full-width, stacked, `space-y-2`.
- No card-inside-card nesting.

---

## 5. Navigation — Mobile-First Patterns

| navStyle flag | Mobile | Tablet+ |
|---|---|---|
| `bottomTab` | Bottom tab bar (56px) | Left sidebar (240px) |
| `topbar` | Hamburger + Drawer | Horizontal topbar |

### Bottom Tab Bar (mobile, navStyle: bottomTab)
- Height: **56px** + `safe-area-inset-bottom`
- Background: `tab-bar-bg`, `border-t tab-bar-border`
- Max 5 tabs. Icon 24px + label `text-2xs` (10px).
- Active tab: `text-primary`, no background fill.
- No bottom tab bar on desktop — switches to sidebar automatically at `md` breakpoint.

### Sidebar (tablet+, navStyle: bottomTab transitioning)
- Width: 240px
- Same rules as Calm SaaS sidebar, adapted for `Plus Jakarta Sans`.

### Drawer (mobile, navStyle: topbar)
- Slide from left, 85vw wide, max 320px
- Backdrop: `bg-black/40`
- Close: swipe right or tap backdrop

---

## 6. Lists & List Items

PWA Enterprise favors lists over tables on mobile.

| Pattern | Use |
|---|---|
| Simple list item | Label + metadata, no actions |
| Action list item | Label + chevron (tap to navigate) |
| Data list item | Label + value pairs (settings-style) |
| Swipe action item | Swipe left = action (delete/archive) |

- List item height: **56px** minimum (touch target).
- Separator: `1px solid border` between items, **no separator before first / after last**.
- Section headers: `text-xs font-semibold uppercase tracking-wide text-muted-foreground px-4 pt-4 pb-1`.
- Grouped lists: wrapped in card `elevated` style (native iOS feel).

---

## 7. Data Tables (tablet+ only)

Tables are **not rendered on mobile** — they switch to card-list view.

| tableDensity | Row height | Notes |
|---|---|---|
| `comfortable` | 52px | Default for PWA — touch-friendly |
| `compact` | 40px | Tablet-only, never mobile |

- Mobile fallback: each row becomes a card with key fields displayed.
- No horizontal scroll tables on mobile. Use priority columns only.

---

## 8. Offline & Loading States

PWA must handle offline gracefully — this is a first-class concern.

| State | UI Pattern |
|---|---|
| Loading (initial) | Skeleton screen — no spinner on first load |
| Loading (action) | Button spinner + disabled state |
| Offline | Full-width banner: `bg-warning/15 text-warning border-b`, message + retry button |
| Error | Inline error card, not full-page. Retry + report actions. |
| Cached/stale | Subtle banner: "Showing cached data from 5 min ago" |

- Skeleton components: same dimensions as real content, `animate-pulse bg-muted`.
- Offline banner: sticks below topbar / above bottom nav, dismissible after retry success.

---

## 9. Icons

- **Library:** Lucide (outline) — **only**
- **Size:** 24px for bottom tab nav, 20px for body, 18px for sidebar nav
- **Stroke:** 2 (slightly heavier than desktop themes — more visible on small screens)
- Bottom tab icons: filled variant when active is acceptable if Lucide filled icons are available

---

## 10. Forbidden Patterns

- Touch targets below 44×44px.
- `font-size` below 16px on any `Input`, `Select`, or `Textarea` (causes iOS zoom).
- Hover-only interactions (no hover on touch devices).
- Tables on mobile (use card-list view instead).
- Fixed-position elements that overlap content without accounting for `safe-area-inset`.
- Drag-and-drop as the **only** way to reorder (must have accessible alternative).
- Auto-playing animations that consume battery.
- More than 5 bottom tab items.
- Gradients on interactive elements.
- Tooltips (touch devices have no hover to trigger them — use bottom sheets or inline help text instead).

---

*End of component contract.*
