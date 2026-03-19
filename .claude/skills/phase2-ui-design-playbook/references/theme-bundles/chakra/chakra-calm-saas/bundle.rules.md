# Chakra UI — Calm SaaS Bundle Rules

## Identity
Calm, approachable SaaS product. Soft indigo primary, generous whitespace,
warm tinted shadows, rounded components. Feels friendly and professional —
not clinical or corporate.

## Typography
- Body: `DM Sans` (import from Google Fonts)
- Heading: `Nunito` (import from Google Fonts)
- Mono: `JetBrains Mono`
- Base size: `15px`. Never go below `13px` for any UI text.
- Line height: `1.6` for body, `1.3` for headings.

## Color
- Primary: `#5C6BC0` (soft indigo). Use `brand.500` in Chakra token scale.
- Never use raw `blue.*` Chakra defaults — always use `brand.*`.
- Dividers: `rgba(92,107,192,0.12)` — tinted, never plain gray.
- Backgrounds: `gray.50` = `#f7f8fc` (cool-tinted white).

## Radius
- Default component radius: `md` = `10px`
- Card: `lg` = `16px` (set via `Card` theme component)
- Modal/Dialog: `xl` = `20px`
- Buttons: `md` (10px). Never `full` unless explicitly a pill/badge.
- Never use `none` or `sm` (4px) in this theme.

## Shadows
- ALL shadows are **primary-tinted** (`rgba(92,107,192,...)`) — this is a locked identity token.
- Card shadow: `var(--cs-shadow-card)` / Chakra `shadow="md"` mapped to tinted value.
- Buttons use `shadow` (not `none`) — this is the only Calm SaaS exception across all themes.
- Do not use Chakra's default gray shadows; override globally in theme.

## Buttons
- Default variant: `solid` with primary color.
- Buttons **retain their shadow** (`boxShadow` is set, not removed).
- Text: sentence case. Never all-caps.
- `colorScheme="brand"` on all primary actions.

## Layout
- Sidebar: `240px` wide, light background (`#ffffff`), with tinted border.
- Max content width: `1200px` (`Container maxW="container.xl"`).
- Page top padding: `pt={8}` (32px minimum).
- Section spacing: `mb={10}` (40px) between major sections.
- Card padding minimum: `p={6}` (24px).

## Tables
- Use Chakra `Table` component with `variant="simple"`. DataGrid is **not required**.
- `size="md"` (standard density). `size="sm"` is acceptable for secondary data.
- `size="xs"` (compact) is **forbidden** in this theme — too cramped for the brand feel.
- Zebra striping optional but allowed.

## Feedback & Toasts
- Toast position: `top-right`.
- Use `status="success"` / `status="error"` / `status="warning"` / `status="info"`.
- Duration: `4000ms` default. Critical errors: `null` (manual dismiss).
- Never use raw `Alert` without `status` prop.

## Dark Mode
- Supported via `ColorModeProvider` + `useColorMode`.
- Toggle with `IconButton` + moon/sun icon in header.
- `initialColorMode: 'light'`, `useSystemColorMode: false`.

## Do Not
- Do not use default Chakra blue — always `brand` color scheme.
- Do not use `borderRadius="none"` anywhere.
- Do not use `boxShadow="none"` on Cards or Buttons.
- Do not use compact table density (`size="xs"`).
- Do not set `maxW` beyond `container.xl` (1200px).
