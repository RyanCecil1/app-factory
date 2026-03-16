# Chakra UI — Dark Ops Bundle Rules

## Identity
Operator / terminal / control-room aesthetic. Dark only. Monospaced everything.
Neon cyan primary accent. Feels like mission-critical infrastructure, not a web app.

## Color Mode
- **Dark only.** No light mode. No toggle. LOCKED.
- `config.initialColorMode = 'dark'`
- Do NOT provide a light scheme. If a user requests a light mode toggle, refuse it.
- Background: `#0f0f0f`. Never lighter than `#1a1a1a` for any surface.

## Typography — LOCKED
- ALL fonts: `JetBrains Mono`. No sans-serif. No exceptions.
- `fonts.body`, `fonts.heading`, `fonts.mono` all set to `'JetBrains Mono', monospace`.
- Base size: `13px`. Letter spacing: `0.02em`.
- All labels: `textTransform="uppercase"` `letterSpacing="widest"`.
- Status notation: `[BRACKET]` format — e.g. `[ONLINE]`, `[ERROR]`, `[LOADING...]`. LOCKED.
- No skeleton loaders — use `[LOADING...]` Typography text instead.

## Color Rules
- Primary: `#00ffff` (cyan). Use `brand.500`.
- Secondary: `#00ff00` (green). Use `brandGreen.500`.
- Error: `#ff3333`. Warning: `#ffff00`.
- Never use soft/pastel colors. All accents must be full-saturation neon.
- Text: `#e8e8e8`. Muted: `#666666`. Never pure white `#ffffff`.

## Radius — LOCKED
- Global: `2px` everywhere. This is a locked identity token.
- `borderRadius="sm"` maps to `2px`. Never use `md`, `lg`, `xl`.
- Even modals: `2px` radius.

## Buttons — LOCKED
- Default variant: `outline` with `colorScheme="brand"` (cyan outline).
- `variant="solid"` with `colorScheme="brandRed"` ONLY for destructive confirms.
- Text: ALL CAPS — `textTransform="uppercase"` — LOCKED for operator convention.
- `letterSpacing="widest"` on all buttons.
- `boxShadow="none"` by default. Hover: `box-shadow: var(--do-glow-cyan)`.

## Borders & Glow
- All component borders: `1px solid #333333` default.
- Active/focused: `1px solid #00ffff` + glow via `.border-glow-cyan` class.
- Glow classes available: `.glow-cyan`, `.glow-green`, `.glow-red`, `.border-glow-cyan`, `.border-glow-green`.
- Use glow sparingly — only for active state, critical alerts, or selected items.

## Tables
- Use Chakra `Table` with `variant="unstyled"`, manually styled with dark borders.
- Row height: `36px` (compact). 
- Header: ALL CAPS, `#00ffff`, `1px solid #333333` bottom border.
- `size="sm"`. No `size="md"` or `size="lg"`.
- Zebra stripe: alternate `#161616` / `#0f0f0f` rows.

## Status Bar
- Fixed `22px` bar at bottom of viewport. `zIndex="tooltip"` equivalent (highest).
- Background: `#050505`. Text: `#00ffff`. Font: JetBrains Mono 11px.
- Format: `[SYSTEM] STATUS: NOMINAL  |  USER: OPERATOR  |  14:32:07 UTC`
- Separator: `|` character, not divider component.
- All content area: `paddingBottom="22px"` to avoid overlap.

## Loading States
- **No Skeleton loaders.** LOCKED.
- Use `<Text>[LOADING...]</Text>` with `color="cyan.400"` and blinking cursor CSS.
- Blink animation: `@keyframes blink { 0%,100%{opacity:1} 50%{opacity:0} }`.

## Feedback & Toasts
- Toast position: `bottom-left` — LOCKED (operator convention).
- Duration: `5000ms`.
- Prefix messages with status bracket: `[SUCCESS]`, `[ERROR]`, `[WARNING]`.

## Scanlines
- Optional. Add `className="scanlines"` to `<body>` or root element to enable.
- Off by default — toggled by `scanlinesEnabled` flag.

## Desktop Only
- Below `768px`: full-screen overlay: `DESKTOP REQUIRED` in cyan monospace.
- Do not attempt mobile responsive layout. This theme is desktop-only. LOCKED.

## Do Not
- Do not use light mode, light surfaces, or pastel colors.
- Do not use Skeleton components.
- Do not use sans-serif fonts.
- Do not use border radius > 2px.
- Do not use soft gray shadows.
- Do not add mobile navigation (BottomNavigation, hamburger menus).
- Do not use lowercase for status labels or button text.
