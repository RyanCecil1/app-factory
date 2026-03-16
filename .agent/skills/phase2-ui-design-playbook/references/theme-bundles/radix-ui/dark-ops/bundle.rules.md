# Dark Ops — Bundle Rules (Component Contract)

> **Status:** LOCKED  
> **Base system:** shadcn/ui (Tailwind + Radix UI)  
> **Version:** 1.0  
> **Design ethos:** Command-centre precision. High contrast. Zero decoration. Every glow earns its place.

---

## 1. Typography

| Role | Family | Weight | Size | Notes |
|---|---|---|---|---|
| Display / H1 | `JetBrains Mono` OR `Space Grotesk` | 700 | 1.75rem–2.5rem | Letter-spacing: -0.02em |
| Heading H2–H3 | Same as Display | 600 | 1.125rem–1.5rem | |
| Body | `Inter` | 400 | 0.875rem | Line-height: 1.6 |
| Mono / Code / Data | `JetBrains Mono` | 400 | 0.8125rem | Tabular nums on, used for all numeric values |
| Label / Caption | `Inter` | 500 | 0.75rem | `muted-foreground`, uppercase + tracking-wide for section labels |

- Headings feel technical and precise. Display font can be monospaced if product is developer-facing.
- Numbers are always `JetBrains Mono`.
- **No decorative or serif typefaces.**

---

## 2. Buttons

| Variant | Height | Radius | Notes |
|---|---|---|---|
| `default` (primary) | 40px (`h-10`) | `var(--radius)` | `bg-primary` (electric cyan) + `text-primary-foreground` (dark) |
| `secondary` | 36px (`h-9`) | `var(--radius)` | `bg-secondary`, visible border recommended |
| `outline` | 36px (`h-9`) | `var(--radius)` | `border-border hover:border-primary` — border glows on hover |
| `destructive` | 36px (`h-9`) | `var(--radius)` | `bg-destructive` vivid red |
| `ghost` | 36px (`h-9`) | `var(--radius)` | Hover: `bg-accent text-accent-foreground` |
| `link` | auto | none | `text-primary` cyan underline on hover |

- **Primary button glow:** on hover/focus, add `shadow: 0 0 12px hsl(var(--primary) / 0.4)`. This is the **only** allowed glow effect in the bundle.
- Keyboard focus ring: 2px `ring-primary` — must be clearly visible against dark backgrounds.
- No icon-only buttons larger than 40×40px.

---

## 3. Form Inputs

| Element | Height | Radius | Notes |
|---|---|---|---|
| `Input` | 40px (`h-10`) | `var(--radius)` | `border-input bg-card` — no transparent inputs |
| `Textarea` | auto, min 80px | `var(--radius)` | resize-y only |
| `Select` | 40px (`h-10`) | `var(--radius)` | |
| `Checkbox` | 16px | `var(--radius)` | `bg-primary` when checked |
| `Switch` | 24px | pill | `bg-primary` when on — electric cyan is unmistakable |
| `Label` | auto | — | `text-sm font-medium` |

- Input focus state: `border-primary ring-1 ring-primary` — glowing border.
- Placeholder: `muted-foreground` — never use white as placeholder.
- Error state: `border-destructive ring-1 ring-destructive` + helper text in `text-destructive`.

---

## 4. Cards

| Style (via flag) | Border | Shadow | Background |
|---|---|---|---|
| `outlined` | `1px solid border` | none | `card` |
| `elevated` | none | `0 4px 16px rgba(0,0,0,0.5)` | `card` |
| `glow` | `1px solid primary/30` | `0 0 20px hsl(var(--primary)/0.1)` | `card` | ← accent cards only |

- `glow` style: use sparingly — max **one** glow card per screen, for KPIs or status alerts.
- Card headers: `text-sm font-semibold text-foreground`, description `text-xs text-muted-foreground`.
- KPI / Stat cards: value in `text-3xl font-bold JetBrains Mono`, delta in `text-xs` with success/destructive color.

---

## 5. Navigation

| navStyle flag | Layout | Notes |
|---|---|---|
| `sidebar` | 240px, dark surface | Darker than main bg: `sidebar-background` |
| `topbar` | 56px | Matches main bg — seamless |

- Active nav item: `bg-accent text-accent-foreground`. No left border (too subtle on dark).
- Active indicator: a `2px` horizontal bottom line for topbar, `2px` left border for sidebar, both in `primary` cyan.
- Nav item hover: `bg-surface-3`.
- Icons in nav: 18px, Lucide outline, `1.5` stroke.

---

## 6. Data Tables

| tableDensity | Row height | Padding | Font |
|---|---|---|---|
| `comfortable` | 48px | `px-4 py-3` | `text-sm` |
| `compact` | 36px | `px-4 py-2` | `text-xs` |

- Table background: `background` (not card) — tables sit on the main dark canvas.
- Row hover: `table-row-hover` (subtle cyan tint).
- Selected row: `table-row-selected`.
- Header: `table-header-bg`, `text-xs font-semibold uppercase tracking-wider muted-foreground`.
- Numeric cells: `JetBrains Mono`, right-aligned.
- Borders: horizontal only, `table-border` color.
- Status in table: Badges (see status rules below).

---

## 7. Status Badges

| Status | Background | Text | Border |
|---|---|---|---|
| `success` | `success/12` | `success` | `success/30` |
| `warning` | `warning/12` | `warning` | `warning/30` |
| `destructive` | `destructive/12` | `destructive` | `destructive/30` |
| `info` | `info/12` | `info` | `info/30` |
| `muted` | `surface-2` | `muted-foreground` | `border` |

- Always include the thin border on dark backgrounds (improves contrast).
- `text-xs font-medium`, `rounded-full`, `px-2 py-0.5`.
- Optional: add a 4px colored dot before the text for status badges in tables.

---

## 8. Terminal / Code Blocks

Dark Ops may include code, logs, or terminal output (common in developer/DevOps products).

- Background: `surface-2` (slightly lighter than card)
- Font: `JetBrains Mono 13px`
- Padding: `p-4`
- Border: `1px solid border`
- Radius: `var(--radius)`
- Scrollable: `overflow-x: auto`
- Syntax colors (minimal): keywords `primary`, strings `success`, comments `muted-foreground`
- Line numbers: `muted-foreground`, right-padded, `select-none`

---

## 9. Icons

- **Library:** Lucide (outline) — **only**
- **Size:** 20px body, 18px nav, 16px table/compact
- **Stroke:** 1.5 — always
- Icon color: default `muted-foreground`; interactive `foreground`; primary actions `primary`
- No filled icons. No emoji icons. No brand icons inline.

---

## 10. Forbidden Patterns

- Any light-theme color bleeding into dark screens (no `bg-white`, no `text-black`).
- Multiple glow effects on the same screen (max 1 glow card, 1 glow button).
- Colorful gradients used as backgrounds or decorations.
- Rounded corners larger than `--radius` except pill badges and switches.
- Pastel or low-saturation accent colors — on dark, accents must pop.
- Text at opacity below 50% (fails contrast on dark bg).
- Animations exceeding 250ms.
- Custom illustration or clipart.
- Table row borders that are thicker than 1px.

---

*End of component contract.*
