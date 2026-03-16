# Chakra UI — Data Dense Pro Layout Rules

## Shell Architecture
220px dark-navy sidebar, dense 48px header, full-width content with no max-width cap.

```
┌─────────────────────────────────────────────────┐
│  Toolbar (48px, bg=surface, borderBottom)       │
├──────────────┬──────────────────────────────────┤
│  Sidebar     │  Main Content Area               │
│  220px       │  flex-1, overflow-y: auto        │
│  #1E2636     │  pt={4} px={4}                   │
│  dark navy   │  NO max-width (full width)       │
│  LOCKED      │  12-col Grid layout              │
└──────────────┴──────────────────────────────────┘
```

## Breakpoints
- `sm`: 480px
- `md`: 768px — sidebar collapses to Drawer
- `lg`: 992px — sidebar reappears
- `xl`: 1280px
- `2xl`: 1440px — full 12-col grid visible

## Toolbar / Header
- Height: exactly `48px`
- Background: `var(--ddp-surface)` (white/dark surface)
- `borderBottom="1px solid"` `borderColor="gray.200"` / dark: `gray.700`
- `position="sticky"` `top={0}` `zIndex="banner"`
- Left: logo + app name. Right: search, notifications, user menu.
- Compact controls: use `size="sm"` on all header Buttons/Inputs.

## Sidebar
- Width: `220px` (desktop `lg+`). One of the most compact sidebars in the suite.
- Background: `#1E2636` — **does not change in dark mode**. LOCKED.
- Text: `#c8d0e0` default. Active: `#ffffff`.
- `position="sticky"` `top="48px"` `height="calc(100vh - 48px)"` `overflowY="auto"`
- Nav items: `borderRadius="sm"` (4px). Active: `bg="#1350C4"` `color="white"`.
- Hover: `bg="rgba(255,255,255,0.06)"`.
- On `md` and below: `<Drawer placement="left">` with same dark-navy background.
- No section headers in sidebar — flat nav list only.

## Main Content
- `flex="1"` `overflowY="auto"`
- Page padding: `pt={4} pb={8} px={4}` (tight)
- **No Container maxW** — content spans full available width.
- 12-column grid: `<Grid templateColumns="repeat(12, 1fr)" gap={4}>`

## Table Pages (primary use case)
- Table occupies full content width minus padding.
- Toolbar above table: `<Flex mb={3} align="center" justify="space-between">`
- Filter row: `<HStack spacing={2} mb={3}>` — compact filter chips/selects.
- Pagination: below table, `<Flex justify="space-between" align="center" mt={3}>`.
- All table-page controls use `size="sm"`.

## Cards / Panels
- `borderRadius="md"` (4px) — matches global radius.
- `boxShadow="sm"`.
- `p={4}` standard padding.
- Stat cards: compact `<Stat>` with `size="sm"` variant.

## Modals
- `size="lg"` default for data-entry modals (700px wide).
- `size="full"` for complex multi-step workflows on `md` and below.
- `borderRadius` of dialog: `lg` = `6px` (slight softening for modals only).
- `isCentered` always.

## Z-Index — Chakra semantic tokens only
| Layer    | Chakra token       |
|----------|--------------------|
| Sidebar  | `zIndex="sidebar"` |
| Header   | `zIndex="banner"`  |
| Overlay  | `zIndex="overlay"` |
| Modal    | `zIndex="modal"`   |
| Toast    | `zIndex="toast"`   |
| Tooltip  | `zIndex="tooltip"` |

Never hardcode z-index numbers.
