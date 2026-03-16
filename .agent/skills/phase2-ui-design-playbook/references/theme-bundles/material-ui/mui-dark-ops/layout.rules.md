# MUI — Dark Ops — layout.rules.md
> MUI v5 layout for operator-grade dark terminals. Desktop only.

---

## 1. Layout Philosophy
Fill the viewport. No max-width cap. Status bar at bottom. AppBar minimal. Every panel earns its space by displaying live data.

---

## 2. Page Shell

```
┌─────────────────────────────────────────────────────────────┐
│  AppBar  44px  [SYSTEM]────────────────[●OK][USER@SYS]     │
├──────────┬──────────────────────────────────────────────────┤
│          │  Toolbar spacer 44px                             │
│ Drawer   ├──────────────────────────────────────────────────┤
│ 200px    │  Box component="main"                            │
│ deep     │  sx={{ pt: 2, px: 2.5, pb: '30px' }}            │
│ black    │  NO Container maxWidth — fills full width        │
│          │                                                  │
├──────────┴──────────────────────────────────────────────────┤
│  Status Bar  22px  [USER@SYS]  [LAST_ACTION]  [SYS:OK]     │
└─────────────────────────────────────────────────────────────┘
```

```jsx
const drawerWidth = 200;
const appBarHeight = 44;
const statusBarHeight = 22;

<Box sx={{ display: 'flex' }}>
  {/* AppBar */}
  <AppBar position="fixed" elevation={0} color="default"
    sx={{ zIndex: (t) => t.zIndex.drawer + 1, height: appBarHeight,
          bgcolor: 'background.paper', borderBottom: '1px solid var(--mui-palette-divider)' }}>
    <Toolbar variant="dense" sx={{ minHeight: appBarHeight }}>…</Toolbar>
  </AppBar>

  {/* Drawer */}
  <Drawer variant="permanent"
    sx={{ width: drawerWidth, flexShrink: 0,
          '& .MuiDrawer-paper': { width: drawerWidth, top: appBarHeight,
            height: `calc(100vh - ${appBarHeight}px - ${statusBarHeight}px)`,
            bgcolor: 'var(--drawer-bg)', borderRight: '1px solid var(--drawer-border)' } }}>
    <List dense disablePadding>{/* nav items */}</List>
  </Drawer>

  {/* Main content */}
  <Box component="main"
    sx={{ flexGrow: 1, ml: `${drawerWidth}px`, mt: `${appBarHeight}px`,
          mb: `${statusBarHeight}px`, minHeight: `calc(100vh - ${appBarHeight + statusBarHeight}px)`,
          overflow: 'auto' }}>
    <Box sx={{ p: 2.5 }}>
      {children}
    </Box>
  </Box>

  {/* Status Bar */}
  <Box sx={{ position: 'fixed', bottom: 0, left: 0, right: 0, height: statusBarHeight,
    zIndex: 30, bgcolor: 'background.paper', borderTop: '1px solid var(--mui-palette-divider)',
    display: 'flex', alignItems: 'center', px: 2, gap: 3 }}>
    {/* status items */}
  </Box>
</Box>
```

---

## 3. Grid System

- **MUI Grid2** — no `maxWidth` container — fills full content area
- `spacing={1.5}` (12px gutter) — tighter than standard
- Never center-align content — always left/top anchored

```jsx
<Grid container spacing={1.5}>
  <Grid xs={12} md={8}>{/* primary monitor */}</Grid>
  <Grid xs={12} md={4}>{/* status panel */}</Grid>
</Grid>
```

---

## 4. Standard Page Patterns

### 4.1 Monitor / Live Dashboard

```jsx
<Box>
  {/* Alert banner — only when CRIT/WARN active */}
  {hasCritical && (
    <Alert severity="error" variant="outlined" icon={false}
      sx={{ mb: 1.5, fontSize: '0.8125rem', fontFamily: 'inherit',
            borderColor: 'error.main', borderRadius: '2px' }}>
      [CRIT] 3 critical events require attention
    </Alert>
  )}

  {/* Page header */}
  <Stack direction="row" justifyContent="space-between" alignItems="center" mb={1.5}>
    <Stack direction="row" spacing={1.5} alignItems="center">
      <Typography variant="h6" color="primary.main" className="glow-cyan"
        sx={{ textTransform: 'uppercase', letterSpacing: '0.08em' }}>
        MONITOR
      </Typography>
      <Box sx={{ width: 6, height: 6, borderRadius: '50%', bgcolor: 'success.main',
        animation: 'pulse 2s infinite' }} />
      <Typography variant="caption" color="text.secondary">LIVE · 5s</Typography>
    </Stack>
    <Stack direction="row" spacing={1}>
      <Button size="small" variant="outlined" color="primary">[PAUSE]</Button>
      <Button size="small" variant="outlined">[EXPORT]</Button>
    </Stack>
  </Stack>

  {/* 6-up KPI strip */}
  <Grid container spacing={1.5} mb={1.5}>
    {kpis.map(kpi => (
      <Grid xs={12} sm={6} md={2} key={kpi.id}>
        <Card variant="outlined"
          sx={{ borderColor: kpi.status === 'crit' ? 'error.main' : 'divider',
                boxShadow: kpi.status === 'crit' ? 'var(--glow-red)' : 'none' }}>
          <CardContent sx={{ p: 1.5, '&:last-child': { pb: 1.5 } }}>
            <Typography variant="caption" color="text.secondary" display="block"
              textTransform="uppercase" letterSpacing="0.08em" mb={0.5}>
              {kpi.label}
            </Typography>
            <Typography variant="h5" fontWeight={600}
              color={kpi.status === 'crit' ? 'error.main' : 'primary.main'}
              className={kpi.status === 'crit' ? 'glow-red' : 'glow-cyan'}>
              {kpi.value}
            </Typography>
          </CardContent>
        </Card>
      </Grid>
    ))}
  </Grid>

  {/* Primary + secondary panels */}
  <Grid container spacing={1.5}>
    <Grid xs={12} md={8}>
      <Card variant="outlined" sx={{ height: 300 }}>
        <CardHeader title="FEED" titleTypographyProps={{ variant: 'caption' }}
          sx={{ py: 1, px: 2, borderBottom: '1px solid var(--mui-palette-divider)' }} />
        <CardContent sx={{ p: 0, height: 'calc(100% - 40px)', overflow: 'auto' }}>
          {/* auto-scrolling log list */}
        </CardContent>
      </Card>
    </Grid>
    <Grid xs={12} md={4}>
      <Card variant="outlined" sx={{ height: 300 }}>
        <CardHeader title="STATUS" titleTypographyProps={{ variant: 'caption' }}
          sx={{ py: 1, px: 2, borderBottom: '1px solid var(--mui-palette-divider)' }} />
        <CardContent sx={{ p: 0 }}>
          <List dense disablePadding>{/* status items */}</List>
        </CardContent>
      </Card>
    </Grid>
  </Grid>
</Box>
```

### 4.2 Log / Event Table

```jsx
<Box>
  <Stack direction="row" justifyContent="space-between" mb={1.5}>
    <Typography variant="h6" textTransform="uppercase" letterSpacing="0.06em"
      color="primary.main" className="glow-cyan">
      EVENT LOG
    </Typography>
    <Stack direction="row" spacing={1}>
      <Typography variant="caption" color="text.secondary" alignSelf="center">
        {count} RECORDS
      </Typography>
      <Button size="small" variant="outlined">[EXPORT]</Button>
      <Button size="small" variant="outlined">[FILTER]</Button>
    </Stack>
  </Stack>

  <Paper variant="outlined" sx={{ mb: 1.5, p: 1.5, borderRadius: '2px' }}>
    <Stack direction="row" spacing={1}>
      <TextField size="small" placeholder="SEARCH / REGEX…" sx={{ flex: 1 }} />
      <TextField select size="small" sx={{ minWidth: 110 }}>
        <MenuItem value="">ALL LEVELS</MenuItem>
        <MenuItem value="crit">[CRIT]</MenuItem>
        <MenuItem value="warn">[WARN]</MenuItem>
      </TextField>
    </Stack>
  </Paper>

  <Paper variant="outlined" sx={{ height: 520, overflow: 'hidden', borderRadius: '2px' }}>
    <DataGrid density="compact" rows={rows} columns={cols}
      pageSizeOptions={[50, 100]} disableRowSelectionOnClick
      getRowClassName={(p) => p.row.level === 'crit' ? 'row--critical' : ''}
      sx={{ border: 'none', fontFamily: 'inherit', fontSize: '0.8125rem' }} />
  </Paper>
</Box>
```

### 4.3 Config / System Settings

```jsx
<Grid container spacing={1.5}>
  <Grid xs={12} md={3}>
    <Paper variant="outlined" sx={{ borderRadius: '2px' }}>
      <List dense disablePadding>
        {sections.map(s => (
          <ListItemButton key={s} selected={s === active}
            sx={{ py: 0.75, minHeight: 32, textTransform: 'uppercase',
                  fontSize: '0.8125rem', letterSpacing: '0.04em',
                  borderLeft: s === active ? '2px solid var(--drawer-active-bar)' : '2px solid transparent',
                  color: s === active ? 'primary.main' : 'text.secondary',
                  '&.Mui-selected': { bgcolor: 'action.selected' } }}>
            <ListItemText primaryTypographyProps={{ fontSize: '0.8125rem', textTransform: 'uppercase' }}
              primary={s} />
          </ListItemButton>
        ))}
      </List>
    </Paper>
  </Grid>
  <Grid xs={12} md={9}>
    <Paper variant="outlined" sx={{ p: 2.5, borderRadius: '2px' }}>
      <Stack spacing={2} maxWidth={560}>
        <TextField label="CONFIG KEY" size="small" fullWidth
          InputLabelProps={{ sx: { textTransform: 'uppercase', fontSize: '0.75rem' } }} />
      </Stack>
      <Stack direction="row" justifyContent="flex-end" spacing={1} mt={2.5}>
        <Button size="small" variant="outlined">[REVERT]</Button>
        <Button size="small" variant="outlined" color="secondary">[SAVE]</Button>
      </Stack>
    </Paper>
  </Grid>
</Grid>
```

---

## 5. Section Spacing

| Context               | `sx` value   | Pixels |
|-----------------------|--------------|--------|
| Page content top      | `pt: 2`      | 16px   |
| Between sections      | `mb: 2`      | 16px   |
| Between panels        | `mb: 1.5`    | 12px   |
| Card padding          | `p: 1.5–2`   | 12–16px|
| Toolbar item gap      | `spacing: 1` | 8px    |

---

## 6. Responsive — Desktop Only

Dark Ops is a **desktop-only** tool.

| MUI Key | Width  | Behavior                                 |
|---------|--------|------------------------------------------|
| `md`    | 900px  | Minimum supported — drawer icon-rail 48px|
| `lg`    | 1200px | Standard target                          |
| `xl`    | 1536px | Optimal — full grid                      |

```jsx
// Below md: show "DESKTOP REQUIRED" overlay
const isMobile = useMediaQuery(theme.breakpoints.down('md'));
{isMobile && (
  <Box sx={{ position: 'fixed', inset: 0, bgcolor: 'background.default', zIndex: 9999,
    display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
    <Typography color="error.main" variant="h6" textTransform="uppercase">
      [ERROR] DESKTOP VIEWPORT REQUIRED
    </Typography>
  </Box>
)}
```

---

## 7. Z-Index Stack

| Layer       | Value  |
|-------------|--------|
| Drawer      | 1200   |
| AppBar      | 1201   |
| Status bar  | 30     |
| Modal       | 1300   |
| Snackbar    | 1400   |
| Tooltip     | 1500   |
