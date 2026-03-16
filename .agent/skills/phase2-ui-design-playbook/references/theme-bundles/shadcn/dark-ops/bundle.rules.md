# Dark Ops — bundle.rules.md
> Component contract for a high-contrast, dark, operator-grade SaaS UI.

---

## 1. Design Principles
- **Operator aesthetic.** Think command center, SOC dashboard, trading terminal.
- **Signal over decoration.** Color = status. Never decorative.
- **Monospace everything.** UI text in mono reinforces precision and data trust.
- **Controlled neon.** Cyan/green accents used sparingly — they must *mean* something.
- **Zero ambient light.** No gradients, no blurs, no frosted glass.

---

## 2. Typography

| Token        | Value                               | Usage                        |
|--------------|-------------------------------------|------------------------------|
| Font family  | JetBrains Mono / Fira Code           | All UI text                  |
| Page title   | 16px / 500 / uppercase / `glow-cyan`| H1 — one per page            |
| Section head | 11px / 600 / uppercase / `--muted-foreground` | Dividers           |
| Body         | 14px / 400                          | General copy                 |
| Table cell   | 13px / 400                          | Data cells                   |
| Label        | 11px / `--muted-foreground`         | All form labels              |
| Values/codes | 13px / cyan color                   | IDs, hashes, addresses       |
| Alert text   | 13px / 600 / `glow-red`             | Error / critical status      |

- **Letter spacing:** `0.02em` on body · `0.08em` on section headers
- **All labels uppercase** — this is a terminal aesthetic

---

## 3. Buttons

| Variant     | Background         | Text        | Border                   | Glow      |
|-------------|--------------------|-------------|--------------------------|-----------|
| Default     | transparent        | cyan        | `1px hsl(primary)`       | `glow-cyan` on hover |
| Primary fill| `hsl(primary/10)`  | cyan        | `1px hsl(primary)`       | `border-glow-cyan` |
| Danger      | transparent        | red         | `1px hsl(destructive)`   | `glow-red` on hover |
| Ghost       | transparent        | `muted-fg`  | none                     | none      |
| Confirm     | `hsl(accent/15)`   | green       | `1px hsl(accent)`        | none      |
| Disabled    | transparent        | `muted-fg/40`| `1px border`            | none      |

- **Height:** 30px default · 24px compact · 36px large
- **Radius:** 2px — near-square
- **Uppercase label text:** always
- **Prefix icons only** — no suffix icons (terminal convention)
- **No filled backgrounds on default buttons** — outline style preferred
- **Active/pressed:** invert — background = border color, text = dark

---

## 4. Inputs & Forms

| Element    | Height | Background       | Border                    |
|------------|--------|------------------|---------------------------|
| Text input | 30px   | `hsl(input)`     | `1px hsl(border)`         |
| Select     | 30px   | `hsl(input)`     | `1px hsl(border)`         |
| Textarea   | auto   | `hsl(input)`     | `1px hsl(border)`         |
| Checkbox   | 14px   | transparent      | `1px hsl(primary/60)`     |

- **Focus:** `1px hsl(primary)` border + `border-glow-cyan` shadow
- **Typed value color:** `hsl(0 0% 93%)` — full foreground
- **Placeholder:** `hsl(0 0% 35%)` — darker than standard muted
- **Error:** border + label both `hsl(destructive)` + `glow-red` on border
- **All labels:** 11px / uppercase / `--muted-foreground`
- **Inline validation:** appears immediately on blur, not on submit

---

## 5. Cards

| Variant   | Border                      | Background           | Glow       |
|-----------|-----------------------------|----------------------|------------|
| Default   | `1px hsl(border)`           | `hsl(card)`          | none       |
| Active    | `1px hsl(primary)`          | `hsl(card)`          | `border-glow-cyan` |
| Alert     | `1px hsl(destructive)`      | `hsl(card)`          | `border-glow-red`  |
| Metric    | `1px hsl(border)`           | `hsl(card)`          | none       |

- **No rounded corners** (2px max)
- **Metric card:** value in cyan (`text-xl / 500`), label 11px uppercase muted
- **Card header:** `border-b hsl(border)` + 11px uppercase title
- **Corner decoration opt-in:** `corner-mark` class adds L-shaped 8px cyan lines at top corners

---

## 6. Tables

- **Row height:** 32px default · 26px compact
- **Font:** 13px mono
- **Header:** 11px / 600 / uppercase / `--muted-foreground` — no background fill, just `border-b 2px hsl(primary/40)`
- **Row border:** 1px `hsl(border/50)` bottom
- **Hover:** left `2px hsl(primary)` border on row + `hsl(primary/5)` bg
- **Selected:** `hsl(primary/10)` bg + full `1px hsl(primary)` border
- **Critical row:** `hsl(destructive/10)` bg + left `2px hsl(destructive)` bar
- **Cell alignment:** numbers always right-aligned
- **Timestamps:** always monospace, relative + absolute on hover tooltip

---

## 7. Navigation

### Top Bar
- Height: 44px
- Logo/wordmark left — monospace logotype preferred
- Right: ping indicator · notifications · user tag (`[USER@SYS]` style)
- Background: `hsl(0 0% 4%)` + `border-b hsl(border)`
- Optional: live clock top-right (`HH:MM:SS` monospace)

### Sidebar
- Width: 200px expanded · 40px icon-only
- Background: `hsl(sidebar-background)` — deepest black
- Nav item: 30px, 13px monospace uppercase
- Active: left `2px hsl(primary)` + `hsl(sidebar-accent)` bg + cyan text
- Section dividers: full-width `border-t hsl(sidebar-border)` + 10px label

### Status Bar (optional, below main content)
- Height: 22px · 11px monospace
- Shows: active user · last action timestamp · system status
- Background: `hsl(0 0% 4%)` · `border-t hsl(border)`

---

## 8. Status & Alerts

| Status     | Color   | Label prefix |
|------------|---------|--------------|
| NOMINAL    | green   | `[OK]`       |
| WARNING    | amber   | `[WARN]`     |
| CRITICAL   | red     | `[CRIT]`     |
| OFFLINE    | gray    | `[OFFLINE]`  |
| PENDING    | cyan    | `[PEND]`     |

- Status always shows as `[PREFIX] message` — bracket notation is required
- Badges: no pills — use `[text]` bracket style inline
- Toast: slides in from bottom-right · monospace · `[TYPE]` prefix · 5s
- System alert banner: full-width top, 36px, `border-b 1px destructive` with `[ALERT]` prefix

---

## 9. Icons & Decorative

- Library: Lucide — `strokeWidth={1}` (thinner for dark bg)
- Size: 14px inline · 16px actions
- Color: `hsl(primary)` for active · `hsl(muted-foreground)` for inactive
- **Blinking cursor** `animate-pulse` allowed on active input/live feed headers
- **ASCII dividers** `─────────────` allowed in empty states and section breaks
- **No emoji** in any UI chrome

---

## 10. Animations

- Allowed: `animate-pulse` (live indicators only) · `animate-ping` (alert dots)
- Allowed: `transition-colors duration-150` on hover states
- **No entrance animations** — content snaps in
- **No slide transitions** on route changes
- **Typewriter effect** allowed on terminal-style empty states only

---

## 11. Forbidden Patterns ✗

- ✗ No white or light backgrounds anywhere
- ✗ No gradients (background OR button)
- ✗ No frosted glass / backdrop-blur
- ✗ No rounded corners > 4px
- ✗ No sans-serif font anywhere in the UI
- ✗ No color used purely for decoration (every color = status signal)
- ✗ No filled primary buttons (outline/ghost preferred)
- ✗ No placeholder text substituting labels
- ✗ No animations except `pulse` and `ping`
- ✗ No toast stacking beyond 2 items
- ✗ No skeleton loaders — use live `[LOADING...]` text indicator
