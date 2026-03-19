# Material UI — layout.rules.md
> Layout philosophy, page shells, MUI Grid system, and standard page patterns.

---

## 1. Layout Philosophy

MUI layout is built on the **MUI component system** — use `Box`, `Stack`, `Grid`, and `Container` from `@mui/material` before writing custom CSS. The elevation system and responsive utilities are first-class citizens.

Three guiding rules:
1. **Use MUI layout primitives.** `Stack` for 1D, `Grid` for 2D, `Container` for max-width.
2. **Responsive via breakpoints, not media queries.** Use `sx={{ display: { xs: 'none', md: 'block' } }}`.
3. **Elevation = hierarchy.** AppBar=4, Drawer=16, Modal=24 — always check the stack.

---

## 2. MUI Layout Primitives

### Container
```jsx
<Container maxWidth="xl">   // xl = 1536px, lg = 1200px, md = 900px
  {children}
</Container>
```
- Standard enterprise apps: `maxWidth="xl"` with `disableGutters={false}`
- Content-focused pages: `maxWidth="md"` centered

### Box
```jsx
<Box sx={{ display: 'flex', gap: 2, p: 3 }}>
```
- Use for non-semantic wrappers and layout glue
- Never use `div` when `Box` provides the same result with theme access

### Stack
```jsx
<Stack direction="row" spacing={2} alignItems="center">
<Stack spacing={3}>   // column (default)
```
- Preferred over `Box flexbox` for 1D layouts
- `divider={<Divider />}` for separated stacks
- `useFlexGap` prop for consistent gap behavior with wrapping

### Grid v2 (MUI v5.10+)
```jsx
<Grid container spacing={3}>
  <Grid xs={12} md={8}>…</Grid>
  <Grid xs={12} md={4}>…</Grid>
</Grid>
```
- **Use Grid v2** (import from `@mui/material/Unstable_Grid2` or `@mui/material/Grid2`)
- 12-column base · `spacing` references MUI spacing scale
- `xs=12` always (mobile full-width default), then add responsive breakpoints

---

## 3. Page Shell

```
┌─────────────────────────────────────────────────────────────┐
│  AppBar  64px  (position="fixed", elevation=0, border-b)    │
├────────────┬────────────────────────────────────────────────┤
│            │  Toolbar spacer  64px  (matches AppBar height) │
│  Drawer    ├────────────────────────────────────────────────┤
│  240px     │  BREADCRUMBS  36px                             │
│  permanent │  (MUI Breadcrumbs component)                   │
│  variant   ├────────────────────────────────────────────────┤
│            │  PAGE CONTENT  (Box main, overflow-y: auto)    │
│            │  Container maxWidth="xl"                       │
│            │  pt: 3  px: 3                                  │
└────────────┴────────────────────────────────────────────────┘
```

### Shell implementation
```jsx
// Root layout
<Box sx={{ display: 'flex' }}>
  <AppBar position="fixed" elevation={0} sx={{ zIndex: theme.zIndex.drawer + 1 }}>
    <Toolbar>…</Toolbar>
  </AppBar>

  <Drawer variant="permanent" sx={{ width: 240, flexShrink: 0 }}>
    <Toolbar />  {/* spacer */}
    <Box sx={{ overflow: 'auto' }}>
      <List dense>…</List>
    </Box>
  </Drawer>

  <Box component="main" sx={{ flexGrow: 1, p: 3 }}>
    <Toolbar />  {/* spacer */}
    <Container maxWidth="xl">
      {children}
    </Container>
  </Box>
</Box>
```

- `zIndex: theme.zIndex.drawer + 1` on AppBar keeps it above Drawer
- `Toolbar` spacer is the canonical MUI pattern — **do not use `mt: 8`**

---

## 4. Responsive Shell Variants

### Mobile (`xs` to `sm`)
```jsx
<Drawer variant="temporary" open={mobileOpen} onClose={handleDrawerToggle}>
```
- Drawer becomes `temporary` (overlay) on mobile
- AppBar gets hamburger icon (`MenuIcon`) on left
- Bottom navigation optional for `xs`

### Tablet (`sm` to `md`)
- Drawer collapses to mini variant (72px) or temporary overlay
- Content area adjusts `ml` accordingly

### Desktop (`md+`)
- Full `permanent` Drawer at 240px
- AppBar at 64px

### Implementation pattern
```jsx
const drawerWidth = 240;
const miniDrawerWidth = 72;

// In sx
<Box sx={{
  ml: { xs: 0, md: `${drawerWidth}px` },
  transition: theme.transitions.create('margin', {
    easing: theme.transitions.easing.sharp,
    duration: theme.transitions.duration.leavingScreen,
  })
}}>
```

---

## 5. Standard Page Patterns

### 5.1 List / DataGrid Page
```jsx
// Page structure
<Box>
  {/* Page header */}
  <Stack direction="row" justifyContent="space-between" alignItems="center" mb={3}>
    <Typography variant="h5">Records</Typography>
    <Button variant="contained" startIcon={<AddIcon />}>New</Button>
  </Stack>

  {/* Filters */}
  <Paper variant="outlined" sx={{ p: 2, mb: 2 }}>
    <Stack direction="row" spacing={2}>
      <TextField size="small" placeholder="Search…" InputProps={{ startAdornment: <SearchIcon /> }} />
      <TextField select size="small" label="Status" sx={{ minWidth: 120 }}>…</TextField>
    </Stack>
  </Paper>

  {/* DataGrid */}
  <Paper elevation={0} variant="outlined" sx={{ height: 600 }}>
    <DataGrid rows={rows} columns={columns} density="compact" />
  </Paper>
</Box>
```

### 5.2 Dashboard Page
```jsx
<Box>
  <Typography variant="h5" mb={3}>Dashboard</Typography>

  {/* Metric cards */}
  <Grid container spacing={3} mb={3}>
    {metrics.map(m => (
      <Grid xs={12} sm={6} md={3}>
        <Card elevation={1}><CardContent>…</CardContent></Card>
      </Grid>
    ))}
  </Grid>

  {/* Charts row */}
  <Grid container spacing={3} mb={3}>
    <Grid xs={12} md={8}>
      <Card elevation={1}><CardContent>{/* primary chart */}</CardContent></Card>
    </Grid>
    <Grid xs={12} md={4}>
      <Card elevation={1}><CardContent>{/* secondary */}</CardContent></Card>
    </Grid>
  </Grid>

  {/* Recent activity */}
  <Card elevation={0} variant="outlined">
    <CardHeader title="Recent Activity" />
    <DataGrid rows={recent} columns={activityCols} density="compact" autoHeight />
  </Card>
</Box>
```

### 5.3 Settings Page
```jsx
<Grid container spacing={3}>
  {/* Settings nav */}
  <Grid xs={12} md={3}>
    <Paper variant="outlined">
      <List dense>
        <ListItemButton selected><ListItemText primary="Profile" /></ListItemButton>
        <ListItemButton><ListItemText primary="Security" /></ListItemButton>
      </List>
    </Paper>
  </Grid>

  {/* Settings content */}
  <Grid xs={12} md={9}>
    <Paper variant="outlined" sx={{ p: 3 }}>
      <Typography variant="h6" mb={2}>Profile Settings</Typography>
      <Divider sx={{ mb: 3 }} />
      <Stack spacing={3}>
        <TextField label="Full Name" fullWidth size="small" />
        <TextField label="Email" fullWidth size="small" />
      </Stack>
      <Box sx={{ mt: 3, display: 'flex', justifyContent: 'flex-end', gap: 1 }}>
        <Button>Cancel</Button>
        <Button variant="contained">Save Changes</Button>
      </Box>
    </Paper>
  </Grid>
</Grid>
```

### 5.4 Detail / Record Page
```jsx
<Box>
  {/* Breadcrumb + header */}
  <Breadcrumbs sx={{ mb: 1 }}>…</Breadcrumbs>
  <Stack direction="row" justifyContent="space-between" mb={2}>
    <Box>
      <Typography variant="h5">Record Title</Typography>
      <Chip label="Active" color="success" size="small" sx={{ mt: 0.5 }} />
    </Box>
    <Stack direction="row" spacing={1}>
      <Button variant="outlined">Edit</Button>
      <Button variant="contained" color="error">Delete</Button>
    </Stack>
  </Stack>

  {/* Tab navigation */}
  <Tabs value={tab} onChange={…} sx={{ borderBottom: 1, borderColor: 'divider', mb: 3 }}>
    <Tab label="Overview" />
    <Tab label="Activity" />
    <Tab label="Settings" />
  </Tabs>

  {/* Tab content - two column */}
  <Grid container spacing={3}>
    <Grid xs={12} md={8}>{/* main content */}</Grid>
    <Grid xs={12} md={4}>{/* metadata sidebar */}</Grid>
  </Grid>
</Box>
```

---

## 6. Section Spacing

| Context                  | MUI spacing | Pixels |
|--------------------------|-------------|--------|
| Page content top         | `pt: 3`     | 24px   |
| Between major sections   | `mb: 4`     | 32px   |
| Between related cards    | `mb: 3`     | 24px   |
| Card internal padding    | `p: 2–3`    | 16–24px|
| Form field gap           | `spacing: 3`| 24px   |
| Inline element gap       | `spacing: 1`| 8px    |

---

## 7. Responsive Breakpoints

MUI breakpoints (theme.breakpoints):

| Key  | Width  | Description              |
|------|--------|--------------------------|
| `xs` | 0px    | Mobile (320–599px)       |
| `sm` | 600px  | Large mobile / tablet    |
| `md` | 900px  | Tablet landscape         |
| `lg` | 1200px | Desktop                  |
| `xl` | 1536px | Large desktop / 4K       |

### Usage in `sx`
```jsx
sx={{
  display: { xs: 'none', md: 'flex' },    // hide on mobile
  width: { xs: '100%', md: '50%' },       // responsive width
  p: { xs: 2, md: 3 },                    // responsive padding
}}
```

### Usage in Grid
```jsx
<Grid xs={12} sm={6} md={4} lg={3}>
```

### `useMediaQuery` for conditional rendering
```jsx
const isMobile = useMediaQuery(theme.breakpoints.down('md'));
```

---

## 8. Drawer Transition Pattern

MUI provides built-in transition utilities for responsive drawer:
```jsx
// Drawer open/close with smooth main content push
<Box sx={{
  transition: theme.transitions.create(['margin', 'width'], {
    easing: drawerOpen
      ? theme.transitions.easing.easeOut
      : theme.transitions.easing.sharp,
    duration: drawerOpen
      ? theme.transitions.duration.enteringScreen
      : theme.transitions.duration.leavingScreen,
  }),
  ml: drawerOpen ? `${drawerWidth}px` : 0,
}}>
```

---

## 9. Z-Index Stack

Always reference `theme.zIndex.*` — never hardcode:

| Layer               | `theme.zIndex.*`      | Value |
|---------------------|-----------------------|-------|
| MobileStepper       | `mobileStepper`       | 1000  |
| FAB                 | `fab`                 | 1050  |
| AppBar              | `appBar`              | 1100  |
| Drawer              | `drawer`              | 1200  |
| Modal / Dialog      | `modal`               | 1300  |
| Snackbar            | `snackbar`            | 1400  |
| Tooltip             | `tooltip`             | 1500  |

AppBar over Drawer: `sx={{ zIndex: theme.zIndex.drawer + 1 }}`

---

## 10. Performance Guidelines

- **Virtual scrolling:** Use `@mui/x-data-grid` built-in virtualization. Never render > 50 rows without it.
- **Lazy dialogs:** Mount `<Dialog>` only when `open` first becomes `true`, not on page load
- **Avoid layout thrash:** Don't mix `sx={{ style: value }}` with inline `style={{ ... }}` — pick one
- **Tree-shaking:** Always import from specific paths — `import Button from '@mui/material/Button'` not `@mui/material`
- **Emotion cache:** For SSR apps, set up Emotion cache before rendering to prevent FOUC
