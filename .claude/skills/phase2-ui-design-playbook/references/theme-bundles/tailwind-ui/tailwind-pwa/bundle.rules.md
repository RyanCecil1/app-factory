# Tailwind UI — PWA Bundle Rules

## Identity
Touch-first progressive web app. Enterprise blue `#0B64D6`. Plus Jakarta Sans.
8px radius. Feels native and reliable — responsive across all three shells.

## Typography Classes
- Body: `font-sans text-[15px] leading-[1.55]` (Plus Jakarta Sans via config)
- Headings: `font-sans font-semibold leading-tight`
- Muted: `text-gray-500 dark:text-gray-400`
- Min size: `text-xs` (12px). **Never smaller**. LOCKED.

## Color Classes — Primary
- Primary: `bg-brand-500 hover:bg-brand-600 text-white`
- Primary outline: `border border-brand-500 text-brand-600 hover:bg-brand-50`
- Active nav: `bg-brand-50 text-brand-700 dark:bg-brand-900/20 dark:text-brand-300`
- Focus: `focus-visible:ring-2 focus-visible:ring-brand-500 focus-visible:ring-offset-2`

## Backgrounds
- Page: `bg-[#f8f9fb] dark:bg-[#121826]`
- Surface: `bg-white dark:bg-[#1c2436]`
- Sidebar (tablet/desktop): `bg-white dark:bg-[#1c2436]`

## Radius Classes
- Buttons, inputs, cards: `rounded-lg` (8px)
- Bottom sheets: `sheet-radius` utility (16px top corners only)
- Modals: `rounded-xl` (12px) or `rounded-none` on mobile full-screen
- FAB: `rounded-full`
- Never `rounded-none` on interactive elements (except full-screen mobile modal).

## Touch Targets — LOCKED
- Every button, link, icon button, nav item: `tap-target` utility (`min-h-[44px] min-w-[44px]`)
- FAB: `w-14 h-14` (56px)
- Failure to meet 44px is an accessibility violation in this theme.

## Button Patterns
```html
<!-- Primary solid -->
<button class="tap-target inline-flex items-center justify-center rounded-lg
               bg-brand-500 px-4 font-medium text-sm text-white
               hover:bg-brand-600 active:bg-brand-700
               focus-visible:ring-2 focus-visible:ring-brand-500 focus-visible:ring-offset-2
               transition-colors duration-150">
  Save
</button>

<!-- Icon button — with tap target padding -->
<button class="tap-target flex items-center justify-center rounded-lg
               text-gray-500 hover:bg-gray-100 dark:hover:bg-gray-800
               transition-colors duration-150" aria-label="Menu">
  <!-- heroicon 20px -->
</button>
```
- Sentence case. Never uppercase.

## Safe Area — LOCKED
- Header: `pt-safe` class (or `padding-top: var(--safe-top)`)
- Bottom nav: `pb-safe` class (or `padding-bottom: var(--safe-bottom)`)
- FAB: `bottom-fab` utility
- Never hardcode `56px` for bottom nav clearance — always `var(--bottom-nav-height) + var(--safe-bottom)`.

## FAB
```html
<button class="tap-target fixed right-4 bottom-fab z-[250]
               w-14 h-14 rounded-full
               bg-brand-500 text-white shadow-lg
               flex items-center justify-center
               hover:bg-brand-600 active:scale-95
               transition-all duration-150
               md:hidden">
  <!-- Plus icon -->
</button>
```
- Hidden on desktop `md:hidden` — use a header button instead.

## Data Display
- Mobile: card list with `CardActionArea` equivalent — full-width `<a>` / `<button>` cards with `tap-target`.
- Desktop (`lg+`): switch to table layout.
- Pattern: render both, control with `hidden md:block` / `md:hidden`.

## Offline Banner
```html
<div class="offline-banner" x-show="!isOnline">
  You're offline — some features may be unavailable.
</div>
```
- Listen: `window.addEventListener('online'/'offline', ...)`.

## Bottom Sheet
```html
<!-- Headless UI Transition + Dialog placement="bottom" equivalent -->
<div class="fixed inset-x-0 bottom-0 z-[400] sheet-radius
            bg-white dark:bg-[#1c2436] shadow-xl pt-4 pb-safe">
  <div class="mx-auto mb-4 h-1 w-12 rounded-full bg-gray-300 dark:bg-gray-600"></div>
  <!-- content -->
</div>
```

## Toasts
- Mobile (`base` to `md`): `fixed top-4 inset-x-4 z-[600]` (full-width centered)
- Desktop (`lg+`): `fixed top-4 right-4 z-[600] max-w-sm`
- Implement both with `hidden md:block` / `md:hidden` wrapper, or media query in JS.

## Dark Mode
- Strategy: `darkMode: 'class'`. Follow OS: `matchMedia('(prefers-color-scheme: dark)')`.
- Toggle via settings panel. Persist in `localStorage`.

## Do Not
- Do not serve elements below `44px` tap target.
- Do not use text below `text-xs` (12px).
- Do not hardcode safe area values.
- Do not use persistent sidebar below `md` breakpoint.
- Do not use `rounded-none` except full-screen mobile modals.
- Do not use `size="xs"` — smallest allowed is `size="sm"` equivalent.
