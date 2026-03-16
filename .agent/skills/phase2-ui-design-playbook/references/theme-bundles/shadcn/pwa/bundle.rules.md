# PWA — bundle.rules.md
> Component contract for a simple, light, enterprise progressive web app.

---

## 1. Design Principles
- **Touch-first, mouse-enhanced.** Every interactive element meets 44px minimum tap target.
- **Simple and learnable.** One action per screen on mobile, progressive complexity on desktop.
- **Enterprise trust.** Clean, conservative aesthetics. No trends, no playfulness.
- **Offline-aware.** UI gracefully communicates connectivity state.
- **Accessible by default.** WCAG AA minimum; keyboard navigable, ARIA complete.

---

## 2. Typography

| Token        | Value                          | Usage                        |
|--------------|--------------------------------|------------------------------|
| Font family  | Plus Jakarta Sans / DM Sans    | All UI text                  |
| Page title   | 20px / 600 (mobile) · 18px (desktop) | H1              |
| Section head | 16px / 600                     | H2 cards/sections            |
| Body         | 15px / 400                     | General copy                 |
| Secondary    | 13px / 400 / `muted-fg`        | Captions, metadata           |
| Button text  | 15px / 500                     | All buttons                  |
| Tab label    | 12px / 500 / uppercase         | Bottom nav labels            |

- **Line height:** 1.55 body · 1.25 headings
- **Minimum font size anywhere:** 12px (no 10px/11px labels)

---

## 3. Buttons

| Variant     | Background          | Text           | Border           | Radius |
|-------------|---------------------|----------------|------------------|--------|
| Default     | `hsl(primary)`      | white          | none             | 8px    |
| Secondary   | `hsl(secondary)`    | secondary-fg   | 1px border       | 8px    |
| Outline     | transparent         | primary        | 1px primary      | 8px    |
| Ghost       | transparent         | foreground     | none             | 8px    |
| Destructive | `hsl(destructive)`  | white          | none             | 8px    |
| Icon-only   | `hsl(accent)`       | primary        | none             | 8px    |

- **Height (mobile):** `h-11` (44px) — minimum tap target
- **Height (desktop):** `h-9` (36px)
- **Full-width:** all buttons full-width on mobile (`< md`) by default
- **Loading:** spinner replaces icon (left), label unchanged, button disabled
- **FAB (Floating Action Button):** 56px circle · `hsl(primary)` · `shadow-lg` · bottom-right
- **No text-only links as primary actions on mobile**

---

## 4. Inputs & Forms

| Element     | Height (mobile) | Height (desktop) | Border           |
|-------------|-----------------|------------------|------------------|
| Text input  | 44px            | 36px             | `1px hsl(border)`|
| Select      | 44px            | 36px             | `1px hsl(border)`|
| Textarea    | 88px min        | 72px min         | `1px hsl(border)`|
| Checkbox    | 20px            | 18px             | `1px hsl(border)`|
| Toggle      | 24px × 44px     | 22px × 40px      | none             |

- **Focus:** 2px `hsl(ring)` ring, offset 2px — clear keyboard visible
- **Input background:** white (light) / `hsl(input)` (dark) — distinct from page bg
- **Labels:** 13px / 500 / `--foreground`, always above input, never floating
- **Helper text:** 13px / `--muted-foreground`, below input
- **Error:** border `hsl(destructive)` + red helper text + icon `x-circle` right of input
- **Full-width on mobile:** all form fields full-width
- **Form sections:** one concept per screen on mobile (wizard pattern)

---

## 5. Cards

| Variant     | Border                 | Shadow      | Padding (mobile) | Padding (desktop) |
|-------------|------------------------|-------------|------------------|--------------------|
| Default     | `1px hsl(border)`      | none        | `p-4`            | `p-4`              |
| Elevated    | none                   | `shadow-md` | `p-4`            | `p-5`              |
| List item   | `border-b` only        | none        | `py-3 px-4`      | `py-2 px-4`        |
| Metric      | `1px hsl(border)`      | none        | `p-4`            | `p-4`              |

- **Radius:** 8px all cards
- **Tap/click state:** `hsl(accent)` background flash on press (for tappable cards)
- **Chevron:** right-aligned `›` on tappable list items
- **No colored card backgrounds** — white/card only

---

## 6. Lists & List Items

- **List item height:** 56px min (mobile) · 48px (desktop)
- **Leading icon/avatar:** 40px container, left-aligned
- **Primary text:** 15px / 500
- **Secondary text:** 13px / `muted-foreground`, one line truncated
- **Trailing:** status badge OR action button OR chevron — never both badge AND button
- **Divider:** `border-b hsl(border/70)` — last item no border
- **Swipe actions** (mobile, optional via flag): left = archive/dismiss · right = primary action

---

## 7. Navigation

### Mobile (default `< md`)
**Bottom Tab Bar**
- Height: 56px + `env(safe-area-inset-bottom)`
- Background: `hsl(card)` + `border-t hsl(border)` + subtle shadow up
- 4–5 tabs max · icon (20px) + label (12px uppercase)
- Active: `hsl(primary)` icon + label · inactive: `hsl(muted-foreground)`
- No text labels for 5 tabs (icon-only with active indicator dot)

### Tablet (`md–lg`)
**Sidebar — narrow list**
- Width: 240px
- Background: `hsl(sidebar-background)`
- Items: 48px height, icon + label

### Desktop (`> lg`)
**Sidebar — standard width**
- Width: 260px
- Same token set as Calm/Data Dense but with touch-safe heights

### Top App Bar (all breakpoints)
- Height: 52px + `env(safe-area-inset-top)` on mobile
- Left: hamburger (mobile) OR logo (tablet+)
- Center: page title (mobile) OR empty (desktop)
- Right: search icon · notifications · user avatar
- On scroll: add `shadow-sm` · `bg-opacity-95` + `backdrop-blur-sm`

---

## 8. Status & Feedback

| Type     | Color           | Icon            | Mobile pattern              |
|----------|-----------------|-----------------|-----------------------------|
| Success  | chart-2 (green) | `check-circle`  | Full-width banner top        |
| Warning  | chart-3 (orange)| `alert-triangle`| Full-width banner top        |
| Error    | destructive     | `x-circle`      | Full-width banner top        |
| Info     | primary         | `info`          | Full-width banner top        |

- **Toast (mobile):** full-width · bottom · above bottom nav · 4s
- **Toast (desktop):** 360px max · bottom-right · 4s
- **Offline banner:** persistent top banner, amber, `[Offline — changes saved locally]`
- **Pull-to-refresh:** supported (show spinner animation)

---

## 9. Icons

- Library: **Lucide** — `strokeWidth={1.75}` (slightly heavier for mobile legibility)
- **Mobile:** 22px minimum icon size in navigation and actions
- **Desktop:** 16px inline · 18px actions · 20px nav
- **Touch targets:** icon buttons always have 44px touch target even if icon is smaller

---

## 10. Spacing Scale

| Token | Value | Mobile use           | Desktop use        |
|-------|-------|----------------------|--------------------|
| 2     | 8px   | Icon gaps            | Icon gaps          |
| 3     | 12px  | Tight item spacing   | Form gaps          |
| 4     | 16px  | Default padding      | Card padding       |
| 5     | 20px  | Section padding      | Section padding    |
| 6     | 24px  | Page margins         | Section gaps       |
| 8     | 32px  | Major sections       | Major sections     |

- **Page horizontal padding:** `px-4` mobile · `px-6` tablet · `px-8` desktop

---

## 11. Forbidden Patterns ✗

- ✗ No touch targets smaller than 44×44px
- ✗ No font size below 12px
- ✗ No hover-only interactions (no tooltip-only information)
- ✗ No desktop-only data tables on mobile (use card list instead)
- ✗ No horizontal scrolling on mobile except explicitly scrollable components
- ✗ No floating popovers as primary nav on mobile
- ✗ No `border-radius` > 12px for input/button elements
- ✗ No inline forms longer than 4 fields without a step indicator
- ✗ No blocking full-screen loaders (use skeleton or partial loading)
- ✗ No animations > 300ms on mobile (performance)
- ✗ No `backdrop-blur` on elements that scroll (performance on mobile)
