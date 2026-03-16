# Chakra UI — Calm SaaS Layout Rules

## Shell Architecture
Single shell layout, light sidebar. Responsive across all breakpoints.

```
┌─────────────────────────────────────────────────┐
│  Header / Navbar  (64px, shadow="sm")           │
├──────────────┬──────────────────────────────────┤
│  Sidebar     │  Main Content Area               │
│  240px       │  flex-1, overflow-y: auto        │
│  light bg    │  pt={8} px={6}                   │
│  pos: sticky │  maxW="container.xl" centered    │
│  top: 64px   │                                  │
│  h: 100vh    │                                  │
└──────────────┴──────────────────────────────────┘
```

## Breakpoints (Chakra defaults)
- `sm`: 480px
- `md`: 768px — sidebar collapses to `Drawer`
- `lg`: 992px — sidebar visible again
- `xl`: 1280px
- `2xl`: 1536px

## Header
- Height: `64px`
- Background: `var(--cs-surface)` / white
- `boxShadow="sm"` (tinted shadow)
- `position="sticky"` `top={0}` `zIndex="banner"` (Chakra semantic z-index)
- Logo left, user avatar + actions right

## Sidebar
- Width: `240px` (desktop `lg+`)
- Background: `var(--cs-sidebar-bg)` = `#ffffff`
- Right border: `1px solid var(--cs-sidebar-border)`
- `position="sticky"` `top="64px"` `height="calc(100vh - 64px)"` `overflowY="auto"`
- On `md` and below: collapsed into `<Drawer placement="left" size="xs">`
- Drawer width: `240px`
- Nav items: `borderRadius="md"` hover `bg="brand.50"` active `bg="brand.100"` `color="brand.700"`

## Main Content
- `flex="1"` `overflowY="auto"`
- Page padding: `pt={8} pb={12} px={6}`
- Content max width: `<Container maxW="container.xl">` (1200px), centered
- Section gaps: `<VStack spacing={10}>` between major sections

## Cards
- `borderRadius="lg"` (16px)
- `boxShadow="var(--cs-shadow-card)"`
- `bg="white"` / dark: `bg="gray.800"`
- Padding: `p={6}` minimum
- Grid layout for card grids: `<SimpleGrid columns={{ base: 1, md: 2, xl: 3 }} spacing={6}>`

## Page Header Pattern
```jsx
<Box mb={8}>
  <Heading size="lg" fontFamily="heading" mb={2}>Page Title</Heading>
  <Text color="gray.500" fontSize="md">Subtitle or description</Text>
</Box>
```

## Dividers
- Use `<Divider borderColor="var(--cs-divider)" />` — always tinted, never default gray.
- `my={6}` spacing around section dividers.

## Modals & Drawers
- Modal `borderRadius`: `xl` (20px) — apply via `contentProps` or theme override.
- `size="lg"` default for data-entry modals.
- `isCentered` always on Modal.
- Bottom sheet pattern: `<Drawer placement="bottom">` with `borderTopRadius="xl"`.

## Z-Index — Always use Chakra semantic tokens
| Layer     | Chakra token        |
|-----------|---------------------|
| Sidebar   | `zIndex="sidebar"`  |
| Header    | `zIndex="banner"`   |
| Overlay   | `zIndex="overlay"`  |
| Modal     | `zIndex="modal"`    |
| Toast     | `zIndex="toast"`    |
| Tooltip   | `zIndex="tooltip"`  |

Never use raw numeric z-index values.
