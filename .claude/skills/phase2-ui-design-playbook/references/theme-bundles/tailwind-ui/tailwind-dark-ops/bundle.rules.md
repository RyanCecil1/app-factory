# Tailwind UI — Dark Ops Bundle Rules

## Identity
Operator / terminal / control-room. Dark only. Monospaced. Neon cyan.
Feels like critical infrastructure, not a web product.

## Color Mode — LOCKED
- Dark only. `darkMode: 'class'` but `dark` class is permanently applied to `<html>`.
- No toggle. No light variant. No `light:` prefix usage anywhere.
- Never render a light background surface.

## Typography Classes — LOCKED
- All text: `font-mono` (JetBrains Mono via config)
- Base: `text-[13px] leading-[1.5] tracking-[0.02em]`
- Headings: `font-mono uppercase tracking-[0.1em] text-[var(--do-cyan)]`
- Status labels: `[BRACKET]` format — `[ONLINE]`, `[ERROR]`, `[LOADING...]`
- Muted: `text-[#666666]`
- Body text: `text-[#e8e8e8]`

## Color Classes — Primary
- Cyan (primary): `text-[#00ffff]` / `border-[#00ffff]`
- Green (secondary/success): `text-[#00ff00]` / `border-[#00ff00]`
- Red (error/critical): `text-[#ff3333]`
- Yellow (warning): `text-[#ffff00]`
- Never use pastel or desaturated colors. Full saturation only.

## Backgrounds
- Page: `bg-[#0f0f0f]` — LOCKED. Never lighter.
- Surface/panel: `bg-[#161616]`
- Elevated: `bg-[#1c1c1c]`
- Sidebar: `bg-[#0a0a0a]` — deepest black. LOCKED.

## Borders
- Default: `border border-[#333333]`
- Active/focus: `border-[#00ffff]` + `glow-cyan` utility
- Never `border-gray-*` — use explicit hex values.

## Radius — LOCKED
- All elements: `rounded-[2px]` (override config DEFAULT to 2px)
- Never `rounded`, `rounded-md`, `rounded-lg`, `rounded-xl`.
- Not even modals — `rounded-[2px]` there too.

## Shadow Classes
- No drop shadows — use glow utilities instead.
- `shadow-none` on all cards and buttons by default.
- Focus/active states: `glow-cyan`, `glow-green`, `glow-red`.

## Button Patterns — LOCKED
```html
<!-- Default: cyan outline -->
<button class="inline-flex items-center justify-center rounded-[2px]
               border border-[#00ffff] px-4 py-2
               font-mono text-xs font-medium uppercase tracking-[0.1em] text-[#00ffff]
               hover:bg-[#00ffff]/10 hover:glow-cyan
               focus:outline-none focus:ring-1 focus:ring-[#00ffff]
               transition-all duration-75">
  [EXECUTE]
</button>

<!-- Destructive: red solid (confirms only) -->
<button class="inline-flex items-center justify-center rounded-[2px]
               bg-[#ff3333] px-4 py-2
               font-mono text-xs font-medium uppercase tracking-[0.1em] text-[#0f0f0f]
               hover:bg-[#cc0000] focus:ring-1 focus:ring-[#ff3333]">
  [CONFIRM DELETE]
</button>
```
- Text: ALL CAPS. LOCKED.
- Format: `[ACTION]` bracket notation for primary commands. LOCKED.
- `shadow-none` always.

## Status / Loading
- **No Skeleton loaders.** LOCKED.
- Loading: `<span class="font-mono text-[#00ffff] cursor-blink">[LOADING...]</span>`
- Status badges: `<span class="font-mono text-xs uppercase tracking-wider text-[#00ff00]">[ONLINE]</span>`

## Tables
```html
<table class="w-full font-mono text-[13px]">
  <thead>
    <tr class="border-b border-[#333333]">
      <th class="h-9 px-4 text-left text-xs uppercase tracking-wider text-[#00ffff]">Column</th>
    </tr>
  </thead>
  <tbody>
    <tr class="h-9 border-b border-[#1a1a1a] odd:bg-[#0f0f0f] even:bg-[#161616]
               hover:border-[#00ffff] hover:bg-[#00ffff]/5 transition-colors duration-75">
      <td class="px-4 text-[#e8e8e8]">value</td>
    </tr>
  </tbody>
</table>
```

## Status Bar (22px fixed bottom)
```html
<div class="fixed bottom-0 left-0 right-0 h-[22px] z-[700]
            bg-[#050505] border-t border-[#1a1a1a]
            flex items-center px-3 gap-4">
  <span class="font-mono text-[11px] text-[#00ffff]">[SYSTEM] STATUS: NOMINAL</span>
  <span class="font-mono text-[11px] text-[#333333]">|</span>
  <span class="font-mono text-[11px] text-[#666666]">USER: OPERATOR</span>
</div>
```
- Content area must `pb-[22px]` to avoid overlap.

## Scanlines
- Apply `scanlines` class to `<body>` or root `<div>` to enable CRT effect.
- Off by default.

## Toast / Alerts
- Position: `fixed bottom-[28px] left-4 z-[500]` (bottom-left, above status bar)
- Style: `bg-[#161616] border border-[#333333] rounded-[2px] font-mono text-xs`
- Text format: `[SUCCESS] Operation complete.`

## Desktop Only
- CSS `::before` pseudo-element blocks viewport below `768px`.
- Do not add responsive mobile layout. LOCKED.

## Do Not
- Do not use light surfaces, pastel colors, or gray Tailwind utilities for backgrounds.
- Do not render Skeleton components.
- Do not use sans-serif fonts.
- Do not use border radius > `rounded-[2px]`.
- Do not use gray box-shadows.
- Do not add mobile navigation.
- Do not use lowercase for button text or status labels.
