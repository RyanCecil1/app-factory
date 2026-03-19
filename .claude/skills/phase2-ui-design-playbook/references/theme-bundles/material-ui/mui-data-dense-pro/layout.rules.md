# MUI — Data Dense Pro — layout.rules.md
> MUI v5 layout system for compact, enterprise data applications.

---

## 1. Layout Philosophy
Maximum information per viewport. Drawer is always 220px (no full collapse by default). `Toolbar variant="dense"` throughout. `Grid spacing={2}` (16px gutter) instead of MUI's default 3.

---

## 2. Page Shell

```
┌──────────────────────────────────────────────────────────────┐
│  AppBar  48px  (dense Toolbar, elevation=0, border-b)        │
├────────────┬─────────────────────────────────────────────────┤
│            │  dense Toolbar spacer  48px                     │
│  Drawer    ├─────────────────────────────────────────────────┤
│  220px     │  Box component="main"                           │
│  permanent │  Container maxWidth="xl"                        │
│            │  sx={{ pt: 2.5, px: 3 }}                        │
│            │                                                 │
└────────────┴─────────────────────────────────────────────────┘
```

```jsx
// Root layout
const drawerWidth = 220;

<Box sx={{ display: 'flex' }}>
  <AppBar position="fixed" elevation={0} color="default"
    sx={{ zIndex: (t) => t.zIndex.drawer + 1,
          borderBottom: '1px solid', borderColor: 'divider',
          bgcolor: 'background.paper' }}>
    <Toolbar variant="dense" sx={{ minHeight: 48 }}>
      {/* Logo · Search · User */}
    </Toolbar>
  </AppBar>

  <Drawer variant="permanent"
    sx={{ width: drawerWidth,
          flexShrink: 0,
          '& .MuiDrawer-paper': { width: drawerWidth, boxSizing: 'border-box',
            bgcolor: 'var(--drawer-bg)', borderRight: '1px solid var(--drawer-border)' } }}>
    <Toolbar variant="dense" />
    <Box sx={{ overflow: 'auto', flex: 1 }}>
      <List dense disablePadding>{/* nav items */}</List>
    </Box>
    <Divider sx={{ borderColor: 'var(--drawer-border)' }} />
    <List dense disablePadding>{/* bottom items: settings, user */}</List>
  </Drawer>

  <Box component="main" sx={{ flexGrow: 1, minWidth: 0 }}>
    <Toolbar variant="dense" />
    <Container maxWidth="xl" sx={{ pt: 2.5, px: 3, pb: 4 }}>
      {children}
    </Container>
  </Box>
</Box>
```

---

## 3. Grid System

- **MUI Grid2** — `import Grid from '@mui/material/Unstable_Grid2'`
- `spacing={2}` (16px) for data-dense · `spacing={3}` for dashboards
- `xs=12` always as mobile baseline

```jsx
<Grid container spacing={2}>
  <Grid xs={12} md={3}>{/* metric card */}</Grid>
  <Grid xs={12} md={3}>{/* metric card */}</Grid>
  <Grid xs={12} md={3}>{/* metric card */}</Grid>
  <Grid xs={12} md={3}>{/* metric card */}</Grid>
</Grid>
```

---

## 4. Standard Page Patterns

### 4.1 Data Table Page

```jsx
<Box>
  {/* Page header */}
  <Stack direction="row" justifyContent="space-between" alignItems="center" mb={2}>
    <Typography variant="subtitle1" fontWeight={600}>Records</Typography>
    <Button variant="contained" size="small" disableElevation startIcon={<AddIcon />}>New</Button>
  </Stack>

  {/* Filter toolbar */}
  <Paper variant="outlined" sx={{ p: 1.5, mb: 1.5 }}>
    <Stack direction="row" spacing={1.5} alignItems="center">
      <TextField size="small" placeholder="Search…" sx={{ width: 240 }}
        InputProps={{ startAdornment: <SearchIcon sx={{ fontSize: 16, mr: 0.5, color: 'text.secondary' }} /> }} />
      <TextField select size="small" label="" placeholder="Status" sx={{ minWidth: 130 }}>
        <MenuItem value="">All</MenuItem>
      </TextField>
      <Box flex={1} />
      <Button size="small" variant="outlined" startIcon={<DownloadIcon />}>Export</Button>
    </Stack>
  </Paper>

  {/* Grid */}
  <Paper variant="outlined" sx={{ height: 580, overflow: 'hidden' }}>
    <DataGrid density="compact" rows={rows} columns={columns}
      disableRowSelectionOnClick pageSizeOptions={[25, 50]}
      sx={{ border: 'none', fontSize: '0.8125rem' }} />
  </Paper>
</Box>
```

### 4.2 Dashboard Page

```jsx
<Box>
  <Stack direction="row" justifyContent="space-between" alignItems="center" mb={2.5}>
    <Typography variant="subtitle1" fontWeight={600}>Dashboard</Typography>
    <TextField size="small" select sx={{ minWidth: 140 }}>
      <MenuItem>Last 30 days</MenuItem>
    </TextField>
  </Stack>

  {/* 4-up metrics */}
  <Grid container spacing={2} mb={2}>
    {[...Array(4)].map((_, i) => (
      <Grid xs={12} sm={6} md={3} key={i}>
        <Card variant="outlined">
          <CardContent sx={{ p: 2, '&:last-child': { pb: 2 } }}>
            <Typography variant="caption" color="text.secondary" textTransform="uppercase"
              letterSpacing="0.06em" display="block" mb={0.5}>Label</Typography>
            <Typography variant="h5" fontWeight={600} lineHeight={1.2}>42,800</Typography>
            <Typography variant="caption" color="success.main">▲ 3.2% vs last period</Typography>
          </CardContent>
        </Card>
      </Grid>
    ))}
  </Grid>

  {/* Charts */}
  <Grid container spacing={2} mb={2}>
    <Grid xs={12} md={8}>
      <Card variant="outlined" sx={{ height: 280 }}>
        <CardHeader title="Trend" titleTypographyProps={{ variant: 'subtitle2', fontWeight: 600 }}
          sx={{ pb: 0, borderBottom: '1px solid', borderColor: 'divider' }} />
        <CardContent>{/* chart */}</CardContent>
      </Card>
    </Grid>
    <Grid xs={12} md={4}>
      <Card variant="outlined" sx={{ height: 280 }}>
        <CardHeader title="Breakdown" titleTypographyProps={{ variant: 'subtitle2', fontWeight: 600 }}
          sx={{ pb: 0, borderBottom: '1px solid', borderColor: 'divider' }} />
        <CardContent>{/* chart */}</CardContent>
      </Card>
    </Grid>
  </Grid>

  {/* Recent */}
  <Paper variant="outlined" sx={{ height: 320, overflow: 'hidden' }}>
    <DataGrid density="compact" rows={recent} columns={recentCols} hideFooter
      sx={{ border: 'none', fontSize: '0.8125rem' }} />
  </Paper>
</Box>
```

### 4.3 Settings Page

```jsx
<Grid container spacing={2}>
  <Grid xs={12} md={3}>
    <Paper variant="outlined">
      <List dense disablePadding>
        {['Profile', 'Security', 'Notifications', 'Billing'].map((item) => (
          <ListItemButton key={item} selected={item === active}
            sx={{ py: 0.75, borderLeft: '2px solid',
                  borderColor: active === item ? 'primary.main' : 'transparent' }}>
            <ListItemText primary={item} primaryTypographyProps={{ fontSize: '0.875rem' }} />
          </ListItemButton>
        ))}
      </List>
    </Paper>
  </Grid>

  <Grid xs={12} md={9}>
    <Paper variant="outlined" sx={{ p: 3 }}>
      <Typography variant="subtitle1" fontWeight={600} mb={0.5}>Profile</Typography>
      <Typography variant="body2" color="text.secondary" mb={2}>Manage your account information.</Typography>
      <Divider sx={{ mb: 3 }} />
      <Stack spacing={2.5} maxWidth={520}>
        <TextField label="Full Name" size="small" fullWidth />
        <TextField label="Email" size="small" fullWidth />
      </Stack>
      <Stack direction="row" justifyContent="flex-end" spacing={1} mt={3}>
        <Button size="small">Cancel</Button>
        <Button size="small" variant="contained" disableElevation>Save</Button>
      </Stack>
    </Paper>
  </Grid>
</Grid>
```

### 4.4 Detail / Record Page

```jsx
<Box>
  <Breadcrumbs separator="›" sx={{ mb: 1, fontSize: '0.8125rem' }}>
    <Link color="inherit">Records</Link>
    <Typography fontSize="0.8125rem" color="text.primary">Record #1042</Typography>
  </Breadcrumbs>

  <Stack direction="row" justifyContent="space-between" alignItems="flex-start" mb={2}>
    <Box>
      <Typography variant="h6" fontWeight={600} lineHeight={1.3}>Record Title</Typography>
      <Chip label="Active" color="success" size="small" variant="outlined" sx={{ mt: 0.5 }} />
    </Box>
    <Stack direction="row" spacing={1}>
      <Button size="small" variant="outlined">Edit</Button>
      <Button size="small" variant="outlined" color="error">Delete</Button>
    </Stack>
  </Stack>

  <Tabs value={tab} onChange={setTab} sx={{ borderBottom: 1, borderColor: 'divider', mb: 2,
    '& .MuiTab-root': { minHeight: 40, fontSize: '0.8125rem', textTransform: 'none' } }}>
    <Tab label="Overview" />
    <Tab label="Activity" />
    <Tab label="Settings" />
  </Tabs>

  <Grid container spacing={2}>
    <Grid xs={12} md={8}>{/* main content */}</Grid>
    <Grid xs={12} md={4}>
      <Paper variant="outlined" sx={{ p: 2 }}>
        {/* metadata rows: 12px label above 14px value, 28px row height */}
      </Paper>
    </Grid>
  </Grid>
</Box>
```

---

## 5. Section Spacing (MUI spacing units)

| Context                  | `sx` value  | Pixels |
|--------------------------|-------------|--------|
| Page content top         | `pt: 2.5`   | 20px   |
| Between major sections   | `mb: 3`     | 24px   |
| Between related cards    | `mb: 2`     | 16px   |
| Card internal padding    | `p: 2`      | 16px   |
| Form field gap           | `spacing: 2.5` | 20px|
| Toolbar item gap         | `spacing: 1.5` | 12px|

---

## 6. Responsive Breakpoints

| MUI Key | Width  | Behavior                           |
|---------|--------|------------------------------------|
| `xs`    | 0px    | Drawer hidden (temporary)          |
| `sm`    | 600px  | Drawer mini (72px icons)           |
| `md`    | 900px  | Full drawer 220px appears          |
| `lg`    | 1200px | Optimal — full layout              |
| `xl`    | 1536px | Max content width                  |

```jsx
// Responsive drawer toggle
const isMobile = useMediaQuery(theme.breakpoints.down('md'));
<Drawer variant={isMobile ? 'temporary' : 'permanent'} … />
```

---

## 7. Z-Index Stack

Always use `theme.zIndex.*`:

| Layer     | Value |
|-----------|-------|
| AppBar    | 1100  |
| Drawer    | 1200  |
| Modal     | 1300  |
| Snackbar  | 1400  |
| Tooltip   | 1500  |

AppBar: `zIndex: (t) => t.zIndex.drawer + 1` (= 1201)
