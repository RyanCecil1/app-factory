# Tailwind UI — Data Dense Pro Bundle Rules

## Identity
Enterprise data application. IBM Plex Sans. 4px radius. Corporate blue `#1350C4`.
Dark navy sidebar at all times. Dense 13px base type. Maximum information per viewport.

## Typography Classes
- Body: `font-sans text-[13px] leading-[1.4]` (IBM Plex Sans via config)
- Muted: `text-gray-500 dark:text-gray-400`
- Table header: `text-xs font-semibold text-gray-500 uppercase tracking-wider`
- Labels: `text-xs font-medium text-gray-600 dark:text-gray-400`
- Min font size: `text-xs` (12px). Never smaller.
- No all-caps body text. No wide letter-spacing on body.

## Color Classes — Primary
- Primary actions: `bg-brand-500 hover:bg-brand-600 text-white`
- Primary outline: `border border-brand-500 text-brand-600 hover:bg-brand-50`
- Active sidebar item: `bg-brand-500 text-white`
- Focus ring: `focus:ring-2 focus:ring-brand-500 focus:ring-offset-2`

## Backgrounds
- Page: `bg-[#f5f6f8] dark:bg-[#111820]`
- Surface/card: `bg-white dark:bg-[#1a2233]`
- Sidebar: **always** `bg-[#1E2636]` — never changes, no dark: variant needed. LOCKED.

## Border Radius Classes — Use These
- All components: `rounded` (4px via config override). LOCKED.
- Buttons, inputs, cards, modals: all `rounded`.
- Never `rounded-lg`, `rounded-xl`, `rounded-2xl` in this theme.
- The only acceptable rounding up is `rounded-md` (6px) for modals — optional.

## Shadow Classes
- Cards: `shadow-sm` (subtle, no tint)
- Elevated panels: `shadow`
- Buttons: **no shadow** — `shadow-none`
- No primary-tinted shadows in this theme.

## Button Patterns
```html
<!-- Primary -->
<button class="inline-flex items-center justify-center rounded bg-brand-500 px-3 py-1.5
               text-xs font-medium text-white shadow-none
               hover:bg-brand-600 focus:ring-2 focus:ring-brand-500 focus:ring-offset-1
               transition-colors duration-100">
  Save
</button>

<!-- Outline (default for toolbar buttons) -->
<button class="inline-flex items-center justify-center rounded border border-gray-300
               bg-white px-3 py-1.5 text-xs font-medium text-gray-700
               hover:bg-gray-50 focus:ring-2 focus:ring-brand-500
               dark:border-gray-600 dark:bg-[#1a2233] dark:text-gray-300 dark:hover:bg-gray-700
               transition-colors duration-100">
  Filter
</button>
```
- Toolbar/table actions: `text-xs px-3 py-1.5` (32px height target)
- Form buttons: `text-sm px-4 py-2` (40px height target)
- Sentence case. No uppercase.

## Tables — Core Use Case
```html
<table class="w-full text-[13px]">
  <thead>
    <tr class="border-b border-gray-200 dark:border-gray-700">
      <th class="h-9 px-4 text-left text-xs font-semibold text-gray-500 
                 uppercase tracking-wider whitespace-nowrap">
        Column
      </th>
    </tr>
  </thead>
  <tbody class="divide-y divide-gray-100 dark:divide-gray-800">
    <tr class="h-9 hover:bg-gray-50 dark:hover:bg-gray-800/50">
      <td class="px-4 py-0 text-[13px] text-gray-800 dark:text-gray-200">value</td>
    </tr>
  </tbody>
</table>
```
- Row height: `h-9` (36px compact) default. `h-11` (44px) for standard secondary tables.
- `h-8` or shorter is **forbidden**.
- Zebra: `even:bg-gray-50 dark:even:bg-gray-800/30` on `<tr>`.
- Container: `overflow-x-auto rounded border border-gray-200 dark:border-gray-700`

## Toolbar
```html
<div class="toolbar-dense flex items-center gap-2 border-b border-gray-200 
            bg-white px-4 dark:border-gray-700 dark:bg-[#1a2233]">
  <!-- compact controls, size="sm" equivalent -->
</div>
```

## Cards / Panels
```html
<div class="rounded bg-white shadow-sm p-4 dark:bg-[#1a2233]">
  <!-- content -->
</div>
```
- Padding: `p-4` (16px). Never `p-6` in this theme — too generous.

## Dark Mode
- Strategy: `darkMode: 'class'` in config.
- `initialColorMode: 'system'` — respect OS preference by default.
- Sidebar: no dark variant needed — already `#1E2636` in both modes.

## Do Not
- Do not use `rounded-lg`, `rounded-xl`, or `rounded-2xl`.
- Do not use primary-tinted shadows.
- Do not use `shadow-card` from Calm SaaS — that is a different theme.
- Do not use `p-6` on cards — `p-4` only.
- Do not use `h-8` or shorter table rows.
- Do not change sidebar background in dark mode.
- Do not use sans-serif other than IBM Plex Sans.
