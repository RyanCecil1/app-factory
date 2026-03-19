# Chakra UI — Data Dense Pro Bundle Rules

## Identity
Enterprise data application. Maximum information density. Corporate blue, 
dark navy sidebar, IBM Plex Sans. Feels authoritative, efficient, and 
professional — not friendly or decorative.

## Typography
- Body + Heading: `IBM Plex Sans` (replaces Chakra's default Inter/system font).
- Mono: `IBM Plex Mono`.
- Base font size: `13px`. This is intentionally smaller than standard.
- Line height: `1.4`. Tight for density.
- Letter spacing: `0.01em` on labels and table headers.
- All UI text: sentence case. **No all-caps** (operator aesthetic is for Dark Ops only).

## Color
- Primary: `#1350C4` (corporate blue). Use `brand.500` in Chakra scale.
- Never use Chakra's default blue — always `brand`.
- Sidebar: dark navy `#1E2636` — persists in **both light and dark modes**. LOCKED.

## Radius
- Default: `md` = `4px` — LOCKED. This is an identity token.
- Never use `lg` (16px), `xl` (20px), or `full` in this theme.
- Maximum allowed radius: `lg` = `6px` (for modals only).

## Shadows
- Minimal, neutral gray shadows only. No primary-tinted shadows.
- Card: `boxShadow="sm"` (1px, very subtle).
- Elevated panels: `boxShadow="md"`.
- No glow effects.

## Buttons
- Default variant: `solid` with `colorScheme="brand"`.
- `disableElevation` equivalent: `boxShadow="none"` on all Button variants.
- Size: `sm` (32px height) for toolbar/table actions. `md` (40px) for forms.
- Sentence case text. No letter-spacing override.

## Tables / Data Display
- Use Chakra `Table` with `size="sm"` (compact, 36px rows) as default.
- Alternatively, integrate `@tanstack/react-table` with custom row height matching `--ddp-row-compact`.
- `size="md"` (44px rows) is allowed for secondary/detail tables.
- `size="lg"` (relaxed) is **forbidden** in this theme.
- No `<table>` raw HTML — always use Chakra Table components.
- `variant="simple"` or `variant="striped"`. No `variant="unstyled"` for data tables.
- Column headers: `fontWeight="600"` `fontSize="xs"` `textTransform="uppercase"` `letterSpacing="wider"`.

## Layout Density
- Page padding: `pt={4} px={4}` (tight, not generous).
- Section spacing: `mb={6}` (not 10).
- Card padding: `p={4}` minimum (not 6).
- Toolbar height: `48px` — `<Flex h="48px" align="center">`.

## Feedback & Toasts
- Toast position: `top-right`.
- Duration: `3000ms` (shorter than Calm SaaS — user is in flow state).
- Use `status` prop always.

## Dark Mode
- Supported. Sidebar color **does not change** in dark mode.
- `initialColorMode: 'system'`, `useSystemColorMode: true`.

## Do Not
- Do not use large border radii (`lg` 16px, `xl` 20px).
- Do not use primary-tinted shadows (Calm SaaS only).
- Do not use `size="lg"` on Table.
- Do not use decorative icons or illustrations in empty states — plain text labels only.
- Do not change sidebar background in dark mode.
