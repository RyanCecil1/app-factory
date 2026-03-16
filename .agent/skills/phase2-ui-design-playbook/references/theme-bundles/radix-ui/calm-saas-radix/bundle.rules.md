# Calm SaaS (Radix UI) — Bundle Rules (Component Contract)

> **Status:** LOCKED  
> **Base system:** Radix UI Primitives + Radix Colors + Tailwind  
> **Version:** 1.0  
> **Key difference from shadcn variant:** Uses Radix Color token names directly. Components are Radix Primitives (unstyled) + utility classes. No shadcn component library required.

---

## 1. Radix UI Primer (for agents)

Radix UI Primitives are **unstyled, accessible** component behaviors. You style them with Tailwind or CSS.

Key components used in this bundle:

| Radix Primitive | Purpose |
|---|---|
| `@radix-ui/react-dialog` | Modals, dialogs |
| `@radix-ui/react-dropdown-menu` | Dropdowns, context menus |
| `@radix-ui/react-select` | Select inputs |
| `@radix-ui/react-switch` | Toggle switches |
| `@radix-ui/react-checkbox` | Checkboxes |
| `@radix-ui/react-toast` | Toast notifications |
| `@radix-ui/react-tabs` | Tab navigation |
| `@radix-ui/react-tooltip` | Tooltips |
| `@radix-ui/react-popover` | Floating panels |
| `@radix-ui/react-navigation-menu` | Top navigation |
| `@radix-ui/react-scroll-area` | Custom scrollbars |
| `@radix-ui/react-separator` | Dividers |
| `@radix-ui/react-avatar` | User avatars |
| `@radix-ui/react-badge` | Status badges |
| `@radix-ui/react-progress` | Progress indicators |

All Radix Primitives expose `data-state` attributes — use these for styling states:
```css
[data-state="open"]  [data-state="closed"]
[data-state="checked"]  [data-state="unchecked"]
[data-state="active"]  [data-state="inactive"]
[data-highlighted]  [data-disabled]
```

---

## 2. Typography

Same as Calm SaaS (shadcn variant):

| Role | Family | Weight | Size | Notes |
|---|---|---|---|---|
| Display / H1 | `Geist` / `DM Sans` | 600 | 2rem–3rem | Letter-spacing: -0.02em |
| Heading H2–H3 | `Geist` / `DM Sans` | 500 | 1.25rem–1.75rem | |
| Body | `Geist` / `Inter` | 400 | 0.875rem | Line-height: 1.6 |
| Mono / Code | `Geist Mono` | 400 | 0.8125rem | |
| Label / Caption | same as body | 400–500 | 0.75rem | |

Use `var(--font-sans)` and `var(--font-mono)` from theme.css.

---

## 3. Buttons

Built on a `<button>` element — no Radix primitive needed for basic buttons.

| Variant | Height | Radius | Background | Text |
|---|---|---|---|---|
| Primary | `var(--height-control)` 44px | `var(--radius)` | `var(--color-primary)` | `var(--color-text-on-accent)` |
| Secondary | 36px | `var(--radius)` | `var(--color-interactive-bg)` | `var(--color-text)` |
| Outline | 36px | `var(--radius)` | transparent | `var(--color-text)` |
| Destructive | 36px | `var(--radius)` | `var(--color-danger)` | white |
| Ghost | 36px | `var(--radius)` | transparent | `var(--color-text-secondary)` |
| Link | auto | none | transparent | `var(--color-primary)` |

State styling via Radix data attributes:
```css
/* Hover */
button:hover { background: var(--color-primary-hover); }
/* Focus */
button:focus-visible {
  outline: var(--focus-ring-width) solid var(--color-focus-ring);
  outline-offset: var(--focus-ring-offset);
}
/* Disabled */
button[data-disabled], button:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
```

---

## 4. Form Inputs

| Element | Radix Primitive | Height | Radius |
|---|---|---|---|
| Text input | native `<input>` | `var(--height-control)` | `var(--radius)` |
| Select | `@radix-ui/react-select` | `var(--height-control)` | `var(--radius)` |
| Checkbox | `@radix-ui/react-checkbox` | 16px | `var(--radius-sm)` |
| Switch | `@radix-ui/react-switch` | 24px | `var(--radius-full)` |
| Textarea | native `<textarea>` | auto | `var(--radius)` |

Input states (Radix data-state driven):
```css
/* Default */
border: 1px solid var(--color-border);
/* Hover */
:hover { border-color: var(--color-border-hover); }
/* Focus */
:focus { border-color: var(--color-border-focus); box-shadow: 0 0 0 2px var(--color-focus-ring); }
/* Error */
[data-invalid] { border-color: var(--color-danger); }
/* Disabled */
[data-disabled] { opacity: 0.5; background: var(--color-background-subtle); }
```

---

## 5. Cards

Built as styled `<div>` wrappers (no Radix primitive):

| Style (via flag) | Border | Shadow | Radius | Padding |
|---|---|---|---|---|
| `outlined` | `1px solid var(--color-border)` | none | `var(--radius-lg)` | `p-6` |
| `elevated` | none | `var(--shadow-2)` | `var(--radius-lg)` | `p-6` |

Cards use `--radius-lg` (12px) — one step above the base `--radius` for a visually distinct surface.

---

## 6. Navigation

| navStyle flag | Component | Notes |
|---|---|---|
| `topbar` | `@radix-ui/react-navigation-menu` | Full Radix nav with keyboard support |
| `sidebar` | Custom + `@radix-ui/react-scroll-area` | Scrollable nav list |

Active state via custom `data-active` or `aria-current="page"`:
```css
[aria-current="page"] {
  background: var(--color-interactive-bg-selected);
  color: var(--color-primary-text);
}
```

---

## 7. Overlays & Popovers

| Component | Radix Primitive | Animation |
|---|---|---|
| Modal / Dialog | `@radix-ui/react-dialog` | fade + scale, 200ms |
| Dropdown | `@radix-ui/react-dropdown-menu` | fade + slide, 150ms |
| Popover | `@radix-ui/react-popover` | fade + slide, 150ms |
| Tooltip | `@radix-ui/react-tooltip` | fade, 100ms |
| Toast | `@radix-ui/react-toast` | slide from bottom, 200ms |

All overlays use:
- Backdrop on Dialog only: `bg-black/40`
- Surface: `var(--color-surface)` with `var(--shadow-3)`
- Radius: `var(--radius-lg)`
- Animation via `data-state` attribute:
```css
[data-state="open"] { animation: fade-in 200ms ease; }
[data-state="closed"] { animation: fade-out 150ms ease; }
```

---

## 8. Data Tables

Radix does not have a Table primitive — use native `<table>` with Radix `ScrollArea`.

```jsx
<ScrollArea.Root>
  <ScrollArea.Viewport>
    <table>...</table>
  </ScrollArea.Viewport>
  <ScrollArea.Scrollbar orientation="horizontal" />
</ScrollArea.Root>
```

Table token mapping:
```css
thead { background: var(--color-background-subtle); }
th { color: var(--color-text-secondary); font-size: 0.75rem; text-transform: uppercase; }
tr:hover { background: var(--color-interactive-bg-hover); }
tr[data-selected] { background: var(--color-interactive-bg-selected); }
td { border-bottom: 1px solid var(--color-border); }
```

Density: same comfortable/compact rules as shadcn variant.

---

## 9. Status Badges

```jsx
// Use @radix-ui/react-badge or a styled <span>
<span data-status="success" className="badge">Active</span>
```

```css
.badge {
  display: inline-flex;
  align-items: center;
  border-radius: var(--radius-full);
  padding: 2px 8px;
  font-size: 0.75rem;
  font-weight: 500;
}
[data-status="success"] { background: var(--color-success-subtle); color: var(--color-success-text); }
[data-status="warning"]  { background: var(--color-warning-subtle); color: var(--color-warning-text); }
[data-status="danger"]   { background: var(--color-danger-subtle);  color: var(--color-danger-text); }
[data-status="info"]     { background: var(--color-info-subtle);    color: var(--color-info-text); }
```

---

## 10. Icons

- **Library:** Lucide (outline) — only
- **Size:** 20px body, 18px nav, 16px compact
- **Stroke:** 1.5
- Icon color: `var(--color-text-secondary)` default; `var(--color-text)` on hover; `var(--color-primary)` on active

---

## 11. Radix-Specific Rules

- **Always include the `Provider` at root:** `TooltipProvider`, `ToastProvider`.
- **Use `asChild` prop** when wrapping Radix triggers in custom elements.
- **Manage focus traps:** Radix Dialog handles this automatically — don't override `onOpenAutoFocus`.
- **Portal all overlays:** Radix default-portals to `document.body` — do not change this.
- **`forwardRef` required** when passing refs to Radix primitives.

---

## 12. Forbidden Patterns

- Mixing shadcn components with this Radix bundle (pick one system per project).
- Overriding Radix's `aria-*` attributes for styling purposes.
- Custom modal implementations when `@radix-ui/react-dialog` is available.
- Removing Radix focus management (keyboard/screen reader users depend on it).
- Any color not from the Radix Colors token system defined in theme.css.
- Rounded corners larger than `--radius-lg` except `--radius-full` for pills.
- Animations over 300ms.

---

*End of component contract.*
