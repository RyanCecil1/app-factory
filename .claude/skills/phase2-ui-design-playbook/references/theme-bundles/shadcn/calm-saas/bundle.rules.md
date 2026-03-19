# Calm SaaS — Bundle Rules (Component Contract)

> **Status:** LOCKED — Do not deviate. Any change requires a bundle version bump.
> **Base system:** shadcn/ui (Tailwind + Radix UI)
> **Version:** 1.0

---

## 1. Typography

| Role | Family | Weight | Size | Notes |
|---|---|---|---|---|
| Display / H1 | `Geist` or `DM Sans` | 600 | 2rem–3rem | Letter-spacing: -0.02em |
| Heading H2–H3 | `Geist` or `DM Sans` | 500 | 1.25rem–1.75rem | Letter-spacing: -0.01em |
| Body | `Geist` or `Inter` | 400 | 0.875rem–1rem | Line-height: 1.6 |
| Mono / Code | `Geist Mono` | 400 | 0.8125rem | Tabular nums on |
| Label / Caption | Same as body | 400–500 | 0.75rem | muted-foreground color |

- **Never introduce new typefaces.** Stick to the two families above.
- Font sizes must use Tailwind's scale (`text-sm`, `text-base`, `text-lg`, etc.).

---

## 2. Buttons

| Variant | Usage | Height | Radius | Notes |
|---|---|---|---|---|
| `default` (filled primary) | Primary CTA | 44px (`h-11`) | `var(--radius)` | bg-primary, text-primary-foreground |
| `secondary` | Secondary actions | 36px (`h-9`) | `var(--radius)` | bg-secondary |
| `outline` | Tertiary / ghost actions | 36px (`h-9`) | `var(--radius)` | border-border |
| `destructive` | Delete / danger only | 36px (`h-9`) | `var(--radius)` | bg-destructive |
| `ghost` | Icon buttons, nav items | 36px (`h-9`) | `var(--radius)` | No background |
| `link` | Inline text links only | auto | none | Underline on hover |

- **No custom button styles beyond the 6 above.**
- Icon buttons: icon-only ghosts, always 36×36px, Lucide outline 20px.

---

## 3. Form Inputs

| Element | Height | Radius | Notes |
|---|---|---|---|
| `Input` | 44px (`h-11`) | `var(--radius)` | border-input, focus ring = ring |
| `Textarea` | auto, min 80px | `var(--radius)` | resize-y only |
| `Select` | 44px (`h-11`) | `var(--radius)` | shadcn Select only |
| `Checkbox` | 16px | 4px | Uses accent color when checked |
| `Switch` | 24px | pill | Uses primary when on |
| `Label` | auto | — | text-sm, font-medium |

- Placeholder text: `muted-foreground` color.
- Error state: `destructive` ring + helper text below.
- No floating labels.

---

## 4. Cards

| Style (via flag) | Shadow | Border | Background |
|---|---|---|---|
| `outlined` | none | `1px solid border` | card |
| `elevated` | `shadow-sm` | none | card |

- Padding: `p-6` (24px) default, `p-4` (16px) compact.
- Card header uses `text-base font-semibold` for title, `text-sm text-muted-foreground` for description.
- No image thumbnails in cards unless explicitly specced.

---

## 5. Navigation

| navStyle flag | Layout | Logo position | Notes |
|---|---|---|---|
| `sidebar` | Left sidebar, 240px wide | Top of sidebar | Collapsible to 64px icon rail |
| `topbar` | Horizontal bar, full width | Left of topbar | Max-width container inside |

- Active nav item: `bg-accent text-accent-foreground` with `rounded-[var(--radius)]`.
- Nav icon: Lucide outline, 18px, stroke 1.5.
- No mega-menus. Single-level nav only (top-level + optional nested in sidebar).

---

## 6. Data Tables

| tableDensity flag | Row height | Cell padding | Font size |
|---|---|---|---|
| `comfortable` | 52px | `px-4 py-3` | `text-sm` |
| `compact` | 36px | `px-4 py-2` | `text-xs` |

- Table header: `text-xs font-medium text-muted-foreground uppercase tracking-wide`.
- Striped rows: optional, use `bg-muted/40` on odd rows.
- Sortable columns: Lucide `ArrowUpDown` icon, 16px.
- Pagination: shadcn `Pagination` component only.

---

## 7. Icons

- **Library:** Lucide (outline style) — **only**.
- **Size:** 20px for body/content, 18px for nav, 16px for inline/table.
- **Stroke:** 1.5 — always.
- **No filled icons, no brand icons, no custom SVGs** unless they are pure single-path logos.

---

## 8. Spacing Scale

Use Tailwind's spacing scale only. Key anchors:

| Token | Value | Typical use |
|---|---|---|
| `space-1` | 4px | Inline gap between icon and label |
| `space-2` | 8px | Tight component internal spacing |
| `space-4` | 16px | Default component padding |
| `space-6` | 24px | Card padding, section gap |
| `space-8` | 32px | Between sections |
| `space-12` | 48px | Page section separation |

---

## 9. Shadows

| Token | Value | Use |
|---|---|---|
| `shadow-sm` | `0 1px 2px rgba(0,0,0,0.05)` | Elevated cards |
| `shadow-md` | `0 4px 6px rgba(0,0,0,0.07)` | Dropdowns, modals |
| `shadow-lg` | `0 10px 15px rgba(0,0,0,0.08)` | Sheets, sidebars |

- **No `shadow-xl` or larger.** Calm SaaS stays light.
- No colored shadows.

---

## 10. Forbidden Patterns

The following are **explicitly banned** in this bundle:

- Gradients on any interactive element (buttons, inputs, nav).
- Drop shadows on text.
- Background images or hero images on app screens.
- Animations exceeding 300ms duration.
- Any color not derived from the `theme.css` variables.
- Rounded corners larger than `--radius` except for pills (Badges, Switches).
- More than 3 typeface weights in a single screen.
- Custom illustrations or decorative SVG patterns.

---

*End of component contract. Lock before handing to Stitch or any screen-gen agent.*
