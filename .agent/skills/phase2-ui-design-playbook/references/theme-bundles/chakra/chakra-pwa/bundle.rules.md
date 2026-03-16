# Chakra UI — PWA Bundle Rules

## Identity
Touch-first progressive web app. Enterprise blue. Responsive across all 
three shells: mobile (bottom nav), tablet (240px drawer), desktop (260px drawer).
Feels native, fast, and reliable — not like a desktop app squeezed onto a phone.

## Typography
- `Plus Jakarta Sans` (import from Google Fonts: 400, 500, 600, 700).
- Base size: `15px`. **Minimum 12px** for any visible text. LOCKED.
- No text smaller than `12px` anywhere in the UI.

## Color
- Primary: `#0B64D6` (enterprise blue). Use `brand.500`.
- Never use Chakra default blue — always `brand`.
- `colorScheme="brand"` on all primary actions.

## Radius
- Default: `md` = `8px`.
- Bottom sheets / modals: `xl` = `16px` (top corners only for sheets).
- Buttons: `md` (8px). FAB: `full` (circle).
- Inputs, selects: `md` (8px).

## Touch Targets — LOCKED
- Minimum tap target: `44px` height on ALL interactive elements.
- Button `minH="44px"`. Nav items `minH="44px"`. Icon buttons `size="md"` minimum (40px) — bump with padding.
- FAB: `56px × 56px`. `borderRadius="full"`.

## Buttons
- Default variant: `solid` with `colorScheme="brand"`.
- `minH="44px"` enforced globally via theme `styleOverrides`.
- Icon buttons: `size="md"` (40px) + `p={2}` padding to hit 44px zone.
- Sentence case. Never all-caps.

## Three-Shell Layout
1. **Mobile** (below `md` / 768px): `BottomNavigation` pattern with 4 tabs
2. **Tablet** (`md` to `lg`): `Drawer` left, `240px`, `position="fixed"`
3. **Desktop** (`lg+`): persistent sidebar, `260px`

The shell switch logic: `useBreakpointValue({ base: 'mobile', md: 'tablet', lg: 'desktop' })`

## Safe Area
- All safe-area tokens baked in. Apply to layout-critical elements:
  - Bottom nav: `paddingBottom="var(--safe-bottom)"`
  - FAB: `bottom="var(--pwa-fab-bottom)"` (calc includes bottom-nav + safe)
  - Header: `paddingTop="var(--safe-top)"`
- Never hardcode `56px` for bottom nav — always use token.

## FAB (Floating Action Button)
- Position: `bottom: var(--pwa-fab-bottom)` `right: 16px`
- `size="lg"` (56px) `borderRadius="full"` `colorScheme="brand"`
- `position="fixed"` `zIndex="var(--pwa-z-fab)"`
- On desktop: FAB is optional — may replace with header button.

## Forms & Dialogs
- On mobile (`base`): `<Modal size="full">` for data-entry forms.
- On tablet+: `<Modal size="lg">`.
- Bottom sheets: `<Drawer placement="bottom">` with `borderTopRadius="xl"` on content.
- Date pickers: mobile = bottom sheet pattern; desktop = popover.

## Data Display
- Mobile: `<Card>` list with `CardBody` and `CardFooter` actions. `CardActionArea` pattern.
- Desktop (`lg+`): switch to table or data grid layout.
- Always render the mobile card list on `base`; hide and show table on `lg+`.

## Offline Banner
- Use `.offline-banner` CSS class on a `<Box>` when `navigator.onLine === false`.
- Toggle via React state + `window` event listeners (`online`/`offline`).

## Pull-to-Refresh
- Apply `.pull-refresh-container` class to main scroll area.
- Implement with `@use-gesture/react` or native touch events.
- Visual indicator: circular spinner at top, `color="brand.500"`.

## Toasts
- Mobile: `top` center.
- Desktop: `top-right`.
- Dynamically switch with `useBreakpointValue`.
- Duration: `4000ms`.

## Dark Mode
- Supported. `initialColorMode: 'system'`, `useSystemColorMode: true`.
- Toggle in header settings panel.

## Do Not
- Do not serve touch targets below `44px`.
- Do not serve text below `12px`.
- Do not hardcode safe area values — always use CSS env() tokens.
- Do not use a persistent desktop sidebar on mobile (Drawer only).
- Do not use `borderRadius="none"` anywhere.
- Do not use `size="xs"` on any input or button — too small for touch.
