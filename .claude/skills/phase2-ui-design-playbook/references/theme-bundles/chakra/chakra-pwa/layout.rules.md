# Chakra UI — PWA Layout Rules

## Three-Shell Overview

### Shell 1 — Mobile (base → md, < 768px)
```
┌─────────────────────────┐
│  Header (56px + safe-top) │
├─────────────────────────┤
│  Main Content           │
│  flex-1, overflow-y     │
│  pb=calc(56px+safe)     │
│         [FAB]           │
├─────────────────────────┤
│  Bottom Nav (56px +     │
│  safe-bottom)           │
└─────────────────────────┘
```

### Shell 2 — Tablet (md → lg, 768px–991px)
```
┌─────────────────────────────────────┐
│  Header (56px)                      │
├────────────────┬────────────────────┤
│ Drawer (240px) │  Main Content      │
│ fixed, left    │  flex-1            │
│ openable       │  ml={0} (shifts)   │
└────────────────┴────────────────────┘
```

### Shell 3 — Desktop (lg+, 992px+)
```
┌─────────────────────────────────────┐
│  Header (56px)                      │
├────────────────┬────────────────────┤
│ Sidebar (260px)│  Main Content      │
│ persistent     │  flex-1            │
│ sticky         │  px={6} pt={6}     │
└────────────────┴────────────────────┘
```

## Shell Switching Hook
```jsx
const shell = useBreakpointValue({ base: 'mobile', md: 'tablet', lg: 'desktop' });
```

## Header (All Shells)
- Height: `56px` + `paddingTop="var(--safe-top)"` on mobile
- Background: `var(--pwa-surface)`
- `boxShadow="sm"`
- `position="sticky"` `top={0}` `zIndex="banner"`
- Left: hamburger (mobile/tablet) or logo (desktop). Right: search, notifications, avatar.
- All header interactive elements: `minH="44px"` touch target.

## Bottom Navigation (Mobile Only)
```jsx
// Render only when shell === 'mobile'
<Box
  position="fixed"
  bottom={0}
  left={0}
  right={0}
  height={`calc(56px + var(--safe-bottom))`}
  paddingBottom="var(--safe-bottom)"
  bg="var(--pwa-surface)"
  borderTop="1px solid"
  borderColor="gray.200"
  zIndex="sticky"
>
  {/* 4 nav tabs, each minH="56px" */}
</Box>
```
- 4 tabs max. Labels + icons. Active: `color="brand.500"`.
- Main content: `paddingBottom={`calc(56px + var(--safe-bottom))`}` to avoid overlap.

## Tablet Drawer
- `<Drawer placement="left" size="xs">` (Chakra xs = 240px)
- Opened via hamburger button in header.
- Overlay (`<DrawerOverlay>`) with `backdropFilter="blur(4px)"`.
- Nav items: `minH="44px"` `borderRadius="md"`.

## Desktop Sidebar
- Width: `260px`
- `position="sticky"` `top="56px"` `height="calc(100vh - 56px)"` `overflowY="auto"`
- Background: `var(--pwa-sidebar-bg)` (white / dark surface — light sidebar)
- Right border: `1px solid` `borderColor="gray.200"`
- Nav items: `minH="44px"` `borderRadius="md"`. Active: `bg="brand.50"` `color="brand.700"`.

## Main Content Area
- Mobile: `pt={2} pb={`calc(var(--pwa-bottom-nav-height) + var(--safe-bottom) + 16px)`} px={4}`
- Tablet: `pt={4} pb={8} px={5}`
- Desktop: `pt={6} pb={12} px={6}`
- No explicit max-width (full available width).

## FAB
```jsx
<IconButton
  icon={<AddIcon />}
  aria-label="Create new"
  colorScheme="brand"
  borderRadius="full"
  size="lg"
  position="fixed"
  bottom="var(--pwa-fab-bottom)"
  right="16px"
  zIndex="var(--pwa-z-fab)"
  boxShadow="lg"
/>
```
- `display={{ lg: 'none' }}` on desktop (use header button instead).

## Card List (Mobile) ↔ Table (Desktop)
```jsx
// In component:
<Box display={{ base: 'block', lg: 'none' }}>
  {items.map(item => <ItemCard key={item.id} item={item} />)}
</Box>
<Box display={{ base: 'none', lg: 'block' }}>
  <ItemTable items={items} />
</Box>
```

## Modals & Sheets
- Form modals: `size={{ base: 'full', md: 'lg' }}`
- Bottom sheet: `<Drawer placement="bottom">` content has `borderTopRadius="xl"` (16px)
- `isCentered` on Modal for tablet+. Not needed for `size="full"`.

## Z-Index — Chakra semantic tokens
| Layer       | Token              | CSS var                 |
|-------------|--------------------|-------------------------|
| Header      | `zIndex="banner"`  |                         |
| Sidebar     | `zIndex="sidebar"` |                         |
| Overlay     | `zIndex="overlay"` |                         |
| Sheet       | `zIndex="modal"`   |                         |
| Modal       | `zIndex="modal"`   |                         |
| Toast       | `zIndex="toast"`   |                         |
| Offline bar | custom             | `var(--pwa-z-offline)`  |

Never hardcode z-index numbers.
