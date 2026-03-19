# Chakra UI — Dark Ops Layout Rules

## Shell Architecture
200px deep-black sidebar (narrowest in suite). 44px header. 22px status bar at bottom.
Desktop only — mobile blocked.

```
┌─────────────────────────────────────────────────┐
│  Header (44px, #161616, border-bottom #333)     │
├────────────┬────────────────────────────────────┤
│  Sidebar   │  Main Content Area                 │
│  200px     │  flex-1, overflow-y: auto          │
│  #0a0a0a   │  pt={4} px={4}                     │
│  LOCKED    │  pb="22px" (status bar offset)     │
│            │  full width, no max-width          │
├────────────┴────────────────────────────────────┤
│  Status Bar (22px, fixed bottom, #050505)       │
└─────────────────────────────────────────────────┘
```

## Header
- Height: exactly `44px`
- Background: `#161616`
- `borderBottom="1px solid #333333"`
- `position="fixed"` `top={0}` `left={0}` `right={0}` `zIndex="banner"`
- Left: `[APP_NAME]` in cyan monospace. Right: `[USER]` + `[LOGOUT]` buttons.
- All header text: uppercase.

## Sidebar
- Width: `200px` — LOCKED. Narrowest sidebar in the bundle suite.
- Background: `#0a0a0a` — LOCKED. Deepest black.
- `position="fixed"` `top="44px"` `bottom="22px"` `left={0}` `overflowY="auto"`
- Right border: `1px solid #1a1a1a`
- Nav items: `borderRadius="sm"` (2px). Active: `color="#00ffff"` `borderLeft="2px solid #00ffff"`.
- Hover: `bg="rgba(0,255,255,0.04)"`.
- No icons — text-only labels in uppercase.
- No Drawer on mobile — desktop only.

## Main Content
- `marginLeft="200px"` `marginTop="44px"` `marginBottom="22px"`
- `overflowY="auto"` `minHeight="calc(100vh - 66px)"`
- Padding: `pt={4} pb={4} px={4}`
- No max-width — full width content.
- Background: `#0f0f0f`

## Status Bar
- `position="fixed"` `bottom={0}` `left={0}` `right={0}` `height="22px"`
- Background: `#050505`
- `zIndex` = highest value (above modals) = `var(--do-z-statusbar)`
- Font: JetBrains Mono, `11px`, `#00ffff`
- Content: `[SYSTEM] STATUS: NOMINAL  |  UPTIME: 14:32:07  |  USER: OPERATOR`
- Use `<HStack spacing={4} px={3} h="100%">` with `<Text>` segments.

## Cards / Panels
- Background: `#161616` or `#1c1c1c` (elevated)
- Border: `1px solid #333333`
- `borderRadius="sm"` (2px)
- `boxShadow="none"`
- Header: ALL CAPS label in cyan, `1px solid #333333` bottom border.
- Hover on interactive cards: `borderColor="#00ffff"` + `box-shadow: var(--do-glow-cyan)`.

## Modals
- Background: `#161616`
- Border: `1px solid #00ffff` + `box-shadow: var(--do-glow-cyan)`
- `borderRadius="sm"` (2px)
- Header: `[MODAL_TITLE]` uppercase cyan. Close button: `[X]` text button.
- `size="lg"` default (wider for data entry).
- No overlay blur — plain dark overlay `rgba(0,0,0,0.8)`.

## Z-Index — Chakra semantic tokens
| Layer      | Chakra token        | Note                   |
|------------|---------------------|------------------------|
| Sidebar    | `zIndex="sidebar"`  |                        |
| Header     | `zIndex="banner"`   |                        |
| Overlay    | `zIndex="overlay"`  |                        |
| Modal      | `zIndex="modal"`    |                        |
| Toast      | `zIndex="toast"`    | Bottom-left            |
| Tooltip    | `zIndex="tooltip"`  |                        |
| Status Bar | custom `var(--do-z-statusbar)` = 700 | Above all |

## Desktop Only Enforcement
```jsx
// In root layout:
<Box display={{ base: 'flex', md: 'none' }} 
     position="fixed" inset={0} 
     bg="#0f0f0f" 
     align="center" justify="center" 
     zIndex={99999}>
  <Text fontFamily="mono" color="cyan.400" letterSpacing="widest" fontSize="md">
    DESKTOP REQUIRED
  </Text>
</Box>
```
