# Tailwind UI — Calm SaaS Bundle Rules

## What "Tailwind UI" Means Here
Tailwind UI is not a component library with a theme system — it is a set of 
copy-paste HTML/JSX patterns styled with Tailwind utility classes. This bundle 
defines which utility classes constitute the Calm SaaS design identity, so that 
AI agents and developers apply them consistently across all components.

## Typography Classes — Use These
- Body text: `font-sans text-[15px] leading-relaxed` (DM Sans via `fontFamily.sans` override)
- Headings: `font-heading` (Nunito, via custom fontFamily in config)
- Muted text: `text-gray-500 dark:text-gray-400`
- Labels: `text-sm font-medium text-gray-700 dark:text-gray-300`
- Min text size: `text-xs` (12px). Never `text-[10px]` or smaller.

## Color Classes — Primary
- Primary actions: `bg-brand-500 hover:bg-brand-600 text-white`
- Primary outline: `border border-brand-500 text-brand-600 hover:bg-brand-50`
- Primary ghost: `text-brand-600 hover:bg-brand-50`
- Active nav: `bg-brand-50 text-brand-700 dark:bg-brand-900/20 dark:text-brand-300`
- Focus ring: `focus:ring-2 focus:ring-brand-500 focus:ring-offset-2`

## Backgrounds & Surfaces
- Page background: `bg-[#f7f8fc] dark:bg-[#181c2e]`
- Card/panel: `bg-white dark:bg-[#232847]`
- Sidebar: `bg-white dark:bg-[#1e2240]`

## Border Radius Classes — Use These
- Buttons, inputs, badges: `rounded-lg` (8px → use `rounded-[10px]` for exact 10px if needed)
- Cards: `rounded-2xl` (16px)
- Modals/dialogs: `rounded-[20px]`
- Avatars, fully-pill: `rounded-full`
- Never use `rounded-none` or `rounded-sm` (too sharp for calm aesthetic)

## Shadow Classes — LOCKED
- Cards: `shadow-card` (custom utility, primary-tinted — see theme.css)
- Buttons: `shadow-brand-sm hover:shadow-brand-md` (buttons KEEP their shadow — unique to this theme)
- Panels: `shadow-brand-md`
- Never use default Tailwind `shadow-*` — they're gray-tinted. Always use `shadow-brand-*`.

## Button Patterns
```html
<!-- Primary solid -->
<button class="inline-flex items-center justify-center rounded-lg bg-brand-500 px-4 py-2
               text-sm font-medium text-white shadow-brand-sm
               hover:bg-brand-600 hover:shadow-brand-md
               focus:outline-none focus:ring-2 focus:ring-brand-500 focus:ring-offset-2
               transition-all duration-200">
  Save changes
</button>

<!-- Primary outline -->
<button class="inline-flex items-center justify-center rounded-lg border border-brand-500
               px-4 py-2 text-sm font-medium text-brand-600
               hover:bg-brand-50 focus:ring-2 focus:ring-brand-500 focus:ring-offset-2
               transition-all duration-200">
  Cancel
</button>
```
- Text: sentence case always. Never uppercase.
- Padding: `px-4 py-2` for md, `px-3 py-1.5` for sm, `px-6 py-3` for lg.

## Dividers
- Always: `border-[var(--color-divider)]` or `divide-brand` utility
- Never: `border-gray-200` (too stark, breaks warm brand feel)

## Cards
```html
<div class="rounded-2xl bg-white shadow-card p-6 dark:bg-[#232847]">
  <!-- content -->
</div>
```

## Tables
- Use standard HTML table with Tailwind classes.
- Variant: simple striped — `even:bg-gray-50 dark:even:bg-gray-800/50`
- Density: standard `h-11` rows (44px). Compact `h-9` (36px) for secondary data.
- Compact `h-8` (32px) is **forbidden** — too cramped for calm aesthetic.
- Headers: `text-xs font-semibold text-gray-500 uppercase tracking-wider`

## Toasts / Alerts
- Position: `fixed top-4 right-4 z-[500]`
- Style: `rounded-xl shadow-brand-md bg-white dark:bg-gray-800 border border-[var(--color-divider)]`
- Duration: 4000ms

## Dark Mode
- Strategy: `class` (set `darkMode: 'class'` in tailwind.config.js)
- Toggle: add/remove `dark` class on `<html>`.
- All dark variants: `dark:` prefix on relevant classes.

## Do Not
- Do not use `shadow` (gray), only `shadow-brand-*` (tinted).
- Do not use `rounded-none` or `rounded-sm` anywhere.
- Do not use `text-[10px]` or smaller.
- Do not use table rows shorter than `h-9` (36px).
- Do not use `uppercase` on buttons or body text.
- Do not exceed page content width of `max-w-7xl` (1280px) — use `max-w-6xl` (1152px) preferred.
