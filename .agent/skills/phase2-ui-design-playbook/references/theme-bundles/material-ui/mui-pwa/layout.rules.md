# MUI — PWA — layout.rules.md
> MUI v5 layout for touch-first enterprise PWA. Three-shell responsive system.

---

## 1. Layout Philosophy
Mobile shell is the canonical experience. Desktop is the enhancement. Safe-area tokens are required everywhere fixed chrome touches the screen edge. MUI's Bottom Navigation, AppBar, Drawer, and Fab are the only navigation primitives used.

---

## 2. Page Shell — Mobile (`xs` to `sm`)

```
┌─────────────────────────────────┐
│  AppBar  56px + safe-top        │  ← fixed, z-index 1100
│  [☰] [Title]      [🔔][🔍]     │
├─────────────────────────────────┤
│                                 │
│  Box component="main"           │  ← scrollable
│  pt: topBarHeight + safe-top    │
│  pb: bottomNavHeight + safe-bot │
│  px: 2                          │
│                                 │
├─────────────────────────────────┤
│  BottomNavigation  56px + safe  │  ← fixed, z-index 50
└─────────────────────────────────┘
       FAB ●  above bottom nav
```

```jsx
const TOP_BAR = 56;
const BOTTOM_NAV = 56;

// Mobile main wrapper
<Box component="main"
  sx={{
    pt: `calc(${TOP_BAR}px + var(--safe-top))`,
    pb: `calc(${BOTTOM_NAV}px + var(--safe-bottom) + 16px)`,
    px: 2,
    minHeight: '100dvh',
  }}>
  {children}
</Box>
```

---

## 3. Page Shell — Tablet (`md`)

```
┌──────────────────────────────────────────────┐
│  AppBar  64px                                 │
├──────────────┬───────────────────────────────┤
│  Drawer      │  Toolbar spacer               │
│  240px       │  Box main  px:3 pt:3          │
│  permanent   │                               │
└──────────────┴───────────────────────────────┘
               FAB ● bottom-right
```

```jsx
// Tablet shell
<Box sx={{ display: 'flex' }}>
  <AppBar position="fixed" sx={{ zIndex: (t) => t.zIndex.drawer + 1 }}>
    <Toolbar sx={{ minHeight: 64 }}>
      {/* Logo + page title + user actions */}
    </Toolbar>
  </AppBar>
  <Drawer variant="permanent" sx={{ width: 240 }}>
    <Toolbar sx={{ minHeight: 64 }} />
    <List>…</List>
  </Drawer>
  <Box component="main" sx={{ flexGrow: 1, ml: '240px', mt: '64px', p: 3 }}>
    {children}
  </Box>
</Box>
```

---

## 4. Page Shell — Desktop (`lg+`)

```
┌──────────────────────────────────────────────────┐
│  AppBar  64px  [Logo]               [🔔] [👤]    │
├────────────┬─────────────────────────────────────┤
│  Drawer    │  Toolbar spacer 64px                │
│  260px     │  Container maxWidth="xl"             │
│  permanent │  pt:3 px:4                          │
│            │                                     │
└────────────┴─────────────────────────────────────┘
```

---

## 5. Standard Page Patterns

### 5.1 List / Feed Page

**Mobile:**
```jsx
<Box>
  {/* Sticky search */}
  <Box sx={{ position: 'sticky', top: `calc(56px + var(--safe-top))`, zIndex: 10,
    bgcolor: 'background.default', pt: 2, pb: 1.5 }}>
    <TextField size="medium" placeholder="Search…" fullWidth
      InputProps={{ startAdornment: <SearchIcon sx={{ mr: 1, color: 'text.secondary' }} /> }} />
  </Box>

  {/* Filter chips — horizontal scroll */}
  <Box sx={{ display: 'flex', gap: 1, overflowX: 'auto', pb: 1.5, mt: 1,
    '&::-webkit-scrollbar': { display: 'none' } }}>
    {filters.map(f => <Chip key={f} label={f} variant={active === f ? 'filled' : 'outlined'}
      color={active === f ? 'primary' : 'default'} onClick={…} />)}
  </Box>

  {/* Card list */}
  <Stack spacing={1.5} mt={1}>
    {items.map(item => (
      <Card key={item.id} elevation={1} sx={{ borderRadius: 2 }}>
        <CardActionArea onClick={…}>
          <CardContent>
            <Stack direction="row" justifyContent="space-between" alignItems="flex-start">
              <Box>
                <Typography variant="body1" fontWeight={500}>{item.title}</Typography>
                <Typography variant="body2" color="text.secondary" noWrap mt={0.25}>
                  {item.subtitle}
                </Typography>
              </Box>
              <Stack alignItems="flex-end" spacing={0.5}>
                <Chip label={item.status} color="success" size="small" />
                <ChevronRightIcon fontSize="small" color="action" />
              </Stack>
            </Stack>
          </CardContent>
        </CardActionArea>
      </Card>
    ))}
  </Stack>
</Box>
```

**Desktop (`md+`):** Switch to `<DataGrid density="compact">` inside `<Paper variant="outlined">`.

### 5.2 Form / Create Page

**Mobile — full-screen with step indicator:**
```jsx
// In Dialog fullScreen on xs
<Dialog fullScreen open={open}>
  <AppBar position="relative" elevation={0} color="default">
    <Toolbar>
      <IconButton edge="start" onClick={onClose}><CloseIcon /></IconButton>
      <Typography variant="h6" sx={{ ml: 2, flex: 1 }}>Create Record</Typography>
      <Button color="primary" onClick={handleSubmit} disabled={loading}>Save</Button>
    </Toolbar>
  </AppBar>

  {/* Step indicator */}
  <MobileStepper variant="dots" steps={totalSteps} position="static" activeStep={step}
    sx={{ bgcolor: 'background.paper', justifyContent: 'center', pt: 2 }} />

  <Box sx={{ p: 3, pb: 10, overflowY: 'auto' }}>
    <Stack spacing={3}>
      <TextField label="Full Name" />
      <TextField label="Email" type="email" />
      {/* max 4 fields per step */}
    </Stack>
  </Box>

  {/* Sticky footer */}
  <Box sx={{ position: 'fixed', bottom: 0, left: 0, right: 0,
    pb: 'var(--safe-bottom)', p: 2, bgcolor: 'background.paper',
    borderTop: '1px solid', borderColor: 'divider' }}>
    <Stack direction="row" spacing={1.5}>
      <Button variant="outlined" fullWidth onClick={prevStep}>Back</Button>
      <Button variant="contained" fullWidth onClick={nextStep}>
        {isLastStep ? 'Submit' : 'Next'}
      </Button>
    </Stack>
  </Box>
</Dialog>
```

**Desktop:** `<Dialog maxWidth="sm" fullWidth>` — standard modal.

### 5.3 Dashboard Page

**Mobile:**
```jsx
<Box>
  <Typography variant="h5" fontWeight={700} mb={0.5}>Good morning, Alex</Typography>
  <Typography variant="body2" color="text.secondary" mb={3}>Friday, Feb 27</Typography>

  {/* 2-col metric grid */}
  <Grid container spacing={2} mb={3}>
    {metrics.map(m => (
      <Grid xs={6} key={m.id}>
        <Card elevation={1} sx={{ borderRadius: 2 }}>
          <CardContent sx={{ p: 2 }}>
            <Typography variant="caption" color="text.secondary">{m.label}</Typography>
            <Typography variant="h5" fontWeight={700} mt={0.5}>{m.value}</Typography>
          </CardContent>
        </Card>
      </Grid>
    ))}
  </Grid>

  {/* Chart */}
  <Card elevation={1} sx={{ borderRadius: 2, mb: 3 }}>
    <CardHeader title="Trend" titleTypographyProps={{ variant: 'h6' }}
      sx={{ pb: 0 }} />
    <CardContent>{/* chart, height 220 */}</CardContent>
  </Card>

  {/* Recent — card list */}
  <Typography variant="h6" fontWeight={600} mb={1.5}>Recent Activity</Typography>
  <Stack spacing={1}>{/* ListItemButton cards */}</Stack>
</Box>
```

**Desktop:** Standard 4-col metric grid + `Grid` chart row + `DataGrid`.

### 5.4 Detail Page

**Mobile:**
```jsx
// Full screen, back arrow in AppBar
<Box>
  {/* Hero */}
  <Card elevation={1} sx={{ borderRadius: 2, mb: 2 }}>
    <CardContent sx={{ p: 2.5 }}>
      <Stack direction="row" justifyContent="space-between" alignItems="flex-start">
        <Box>
          <Typography variant="h5" fontWeight={700}>{record.title}</Typography>
          <Chip label={record.status} color="success" size="small" sx={{ mt: 0.75 }} />
        </Box>
        <IconButton><MoreVertIcon /></IconButton>
      </Stack>
    </CardContent>
  </Card>

  {/* Tabs */}
  <Tabs value={tab} onChange={setTab} variant="scrollable" scrollButtons={false}
    sx={{ bgcolor: 'background.paper', mb: 2, borderRadius: 2,
          '& .MuiTab-root': { minHeight: 48, textTransform: 'none', fontSize: '0.9375rem' } }}>
    <Tab label="Overview" />
    <Tab label="Timeline" />
    <Tab label="Files" />
  </Tabs>

  {/* Tab content */}
  {tab === 0 && <Box>{/* details */}</Box>}
</Box>
```

---

## 6. Section Spacing

| Context               | Mobile `sx`  | Desktop `sx` |
|-----------------------|--------------|--------------|
| Page top padding      | `pt: 2`      | `pt: 3`      |
| Between sections      | `mb: 3`      | `mb: 4`      |
| Between cards         | `spacing: 2` | `spacing: 3` |
| Card padding          | `p: 2–2.5`   | `p: 2.5–3`   |
| Form field gap        | `spacing: 3` | `spacing: 2.5`|

---

## 7. Responsive Breakpoints

| MUI Key | Width  | Shell                              |
|---------|--------|------------------------------------|
| `xs`    | 0px    | Mobile — BottomNavigation          |
| `sm`    | 600px  | Mobile large — BottomNavigation    |
| `md`    | 900px  | Tablet — permanent Drawer 240px    |
| `lg`    | 1200px | Desktop — Drawer 260px             |
| `xl`    | 1536px | Large desktop — Container maxWidth |

```jsx
// Shell switching
const isMobile = useMediaQuery(theme.breakpoints.down('md'));

// Content switching: list cards on mobile, DataGrid on desktop
{isMobile ? <CardList items={items} /> : <DataGrid rows={items} columns={cols} />}
```

---

## 8. PWA-Specific Viewport

```html
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover" />
<meta name="theme-color" content="#FFFFFF" media="(prefers-color-scheme: light)" />
<meta name="theme-color" content="#1A2535"  media="(prefers-color-scheme: dark)" />
```

- `overscroll-behavior: none` on `<body>` — prevent pull-to-refresh default browser behavior
- Use `IntersectionObserver` for infinite scroll — not `onScroll` events
- Route transitions: `opacity 0→1 + translateY(8px→0)` 200ms on page enter

---

## 9. Z-Index Stack

| Layer            | Value  |
|------------------|--------|
| Sticky filters   | 10     |
| FAB              | 60     |
| Bottom nav       | 50     |
| AppBar           | 1100   |
| Drawer           | 1200   |
| Dialog           | 1300   |
| Snackbar         | 1400   |
| Tooltip          | 1500   |
