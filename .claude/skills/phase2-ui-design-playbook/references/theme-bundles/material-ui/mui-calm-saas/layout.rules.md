# MUI — Calm SaaS — layout.rules.md
> MUI v5 layout for clean, friendly SaaS. Airy, generous, desktop-primary.

---

## 1. Layout Philosophy
Calm SaaS breathes. Wide margins, generous section gaps, max-width content. Unlike Data Dense Pro, content never fights for space — pagination or progressive disclosure handles overflow. The sidebar is light and friendly.

---

## 2. Page Shell

```
┌──────────────────────────────────────────────────────────────┐
│  AppBar  64px  [Logo]                         [🔔] [Avatar] │
├────────────┬─────────────────────────────────────────────────┤
│            │  Toolbar spacer  64px                           │
│  Drawer    ├─────────────────────────────────────────────────┤
│  256px     │  Box component="main"                           │
│  light     │  Container maxWidth="lg"                        │
│  sidebar   │  sx={{ pt: 4, px: 4 }}                          │
│            │                                                 │
└────────────┴─────────────────────────────────────────────────┘
```

```jsx
const drawerWidth = 256;

<Box sx={{ display: 'flex' }}>
  <AppBar position="fixed" elevation={0} color="default"
    sx={{ zIndex: (t) => t.zIndex.drawer + 1, bgcolor: 'background.paper',
          borderBottom: '1px solid var(--mui-palette-divider)' }}>
    <Toolbar sx={{ minHeight: 64 }}>
      {/* Logo · nav items (optional) · user */}
    </Toolbar>
  </AppBar>

  <Drawer variant="permanent"
    sx={{ width: drawerWidth, flexShrink: 0,
          '& .MuiDrawer-paper': { width: drawerWidth,
            bgcolor: 'background.paper',
            borderRight: '1px solid var(--drawer-border)',
            boxSizing: 'border-box', pt: 0 } }}>
    <Toolbar sx={{ minHeight: 64 }} />
    <Box sx={{ p: 1.5, flex: 1, overflow: 'auto' }}>
      <List disablePadding>{/* nav */}</List>
    </Box>
    <Divider />
    <Box sx={{ p: 1.5 }}>{/* user card / settings */}</Box>
  </Drawer>

  <Box component="main" sx={{ flexGrow: 1 }}>
    <Toolbar sx={{ minHeight: 64 }} />
    <Container maxWidth="lg" sx={{ pt: 4, px: 4, pb: 6 }}>
      {children}
    </Container>
  </Box>
</Box>
```

---

## 3. Grid System

- **MUI Grid2** · `spacing={3}` (24px) default · `spacing={4}` for page sections
- `maxWidth="lg"` Container (1200px) — Calm SaaS doesn't fill 100vw

```jsx
<Grid container spacing={3}>
  <Grid xs={12} sm={6} md={3}>{/* metric card */}</Grid>
</Grid>
```

---

## 4. Standard Page Patterns

### 4.1 Overview / Dashboard

```jsx
<Box>
  {/* Welcoming page header */}
  <Box mb={5}>
    <Typography variant="h4" fontWeight={700}>Good morning, Alex 👋</Typography>
    <Typography variant="body1" color="text.secondary" mt={1}>
      Here's what's happening today.
    </Typography>
  </Box>

  {/* 4-up metric cards */}
  <Grid container spacing={3} mb={5}>
    {metrics.map(m => (
      <Grid xs={12} sm={6} md={3} key={m.id}>
        <Card elevation={2} sx={{ borderRadius: 2, height: '100%' }}>
          <CardContent sx={{ p: 3 }}>
            <Typography variant="overline" color="text.secondary">{m.label}</Typography>
            <Typography variant="h4" fontWeight={700} mt={1} mb={1.5}>{m.value}</Typography>
            <Chip label={m.trend} color={m.up ? 'success' : 'error'} size="small" />
          </CardContent>
        </Card>
      </Grid>
    ))}
  </Grid>

  {/* Chart row */}
  <Grid container spacing={3} mb={5}>
    <Grid xs={12} md={8}>
      <Card elevation={2} sx={{ borderRadius: 2 }}>
        <CardHeader title="Performance Overview" titleTypographyProps={{ variant: 'h6' }}
          sx={{ pb: 0, pt: 3, px: 3 }} />
        <CardContent sx={{ p: 3, pt: 1.5 }}>{/* chart */}</CardContent>
      </Card>
    </Grid>
    <Grid xs={12} md={4}>
      <Card elevation={2} sx={{ borderRadius: 2 }}>
        <CardHeader title="Top Sources" titleTypographyProps={{ variant: 'h6' }}
          sx={{ pb: 0, pt: 3, px: 3 }} />
        <CardContent sx={{ p: 3, pt: 1.5 }}>{/* chart */}</CardContent>
      </Card>
    </Grid>
  </Grid>

  {/* Recent activity */}
  <Typography variant="h5" fontWeight={600} mb={3}>Recent Activity</Typography>
  <Card elevation={2} sx={{ borderRadius: 2 }}>
    <List disablePadding>{/* list items */}</List>
  </Card>
</Box>
```

### 4.2 List / Records Page

```jsx
<Box>
  <Stack direction="row" justifyContent="space-between" alignItems="center" mb={4}>
    <Box>
      <Typography variant="h4" fontWeight={700}>Customers</Typography>
      <Typography variant="body2" color="text.secondary" mt={0.5}>
        {count} total records
      </Typography>
    </Box>
    <Button variant="contained" size="large" startIcon={<AddIcon />}>
      Add Customer
    </Button>
  </Stack>

  {/* Search + filter */}
  <Stack direction={{ xs: 'column', sm: 'row' }} spacing={2} mb={4}>
    <TextField placeholder="Search customers…" sx={{ flex: 1 }}
      InputProps={{ startAdornment: <SearchIcon sx={{ mr: 1, color: 'text.secondary' }} /> }} />
    <TextField select label="Status" sx={{ minWidth: 160 }}>
      <MenuItem value="">All</MenuItem>
      <MenuItem value="active">Active</MenuItem>
    </TextField>
    <Button variant="outlined" startIcon={<FilterListIcon />}>Filters</Button>
  </Stack>

  {/* Table */}
  <TableContainer component={Paper} elevation={2} sx={{ borderRadius: 2 }}>
    <Table>
      <TableHead>
        <TableRow sx={{ '& th': { fontWeight: 600, bgcolor: 'primary.50' } }}>
          <TableCell>Name</TableCell>
          <TableCell>Email</TableCell>
          <TableCell>Status</TableCell>
          <TableCell align="right">Actions</TableCell>
        </TableRow>
      </TableHead>
      <TableBody>
        {rows.map(r => (
          <TableRow key={r.id} hover sx={{ '&:last-child td': { border: 0 }, cursor: 'pointer' }}>
            <TableCell>{r.name}</TableCell>
            <TableCell color="text.secondary">{r.email}</TableCell>
            <TableCell><Chip label={r.status} color="success" size="small" /></TableCell>
            <TableCell align="right">
              <IconButton size="small"><MoreVertIcon /></IconButton>
            </TableCell>
          </TableRow>
        ))}
      </TableBody>
    </Table>
    <TablePagination component="div" count={total} page={page}
      onPageChange={handlePage} rowsPerPage={25} onRowsPerPageChange={handleRows} />
  </TableContainer>
</Box>
```

### 4.3 Settings Page

```jsx
<Box>
  <Typography variant="h4" fontWeight={700} mb={1}>Settings</Typography>
  <Typography variant="body1" color="text.secondary" mb={5}>
    Manage your account and preferences.
  </Typography>

  <Grid container spacing={4}>
    <Grid xs={12} md={3}>
      <List disablePadding sx={{ position: 'sticky', top: 80 }}>
        {sections.map(s => (
          <ListItemButton key={s} selected={s === active}
            sx={{ borderRadius: 1.5, mb: 0.5 }}>
            <ListItemText primary={s} primaryTypographyProps={{ fontWeight: active === s ? 500 : 400 }} />
          </ListItemButton>
        ))}
      </List>
    </Grid>

    <Grid xs={12} md={9}>
      <Card elevation={2} sx={{ borderRadius: 2 }}>
        <CardHeader title="Profile" titleTypographyProps={{ variant: 'h6' }}
          sx={{ borderBottom: '1px solid var(--mui-palette-divider)', px: 4, py: 3 }} />
        <CardContent sx={{ p: 4 }}>
          <Stack spacing={3.5} maxWidth={500}>
            <TextField label="Full Name" />
            <TextField label="Email address" type="email" />
            <TextField label="Company" />
          </Stack>
        </CardContent>
        <Divider />
        <Box sx={{ px: 4, py: 2.5, display: 'flex', justifyContent: 'flex-end', gap: 1.5 }}>
          <Button variant="outlined">Cancel</Button>
          <Button variant="contained">Save changes</Button>
        </Box>
      </Card>
    </Grid>
  </Grid>
</Box>
```

### 4.4 Detail / Record Page

```jsx
<Box>
  <Stack direction="row" spacing={2} alignItems="center" mb={1}>
    <IconButton onClick={goBack} sx={{ color: 'text.secondary' }}><ArrowBackIcon /></IconButton>
    <Typography variant="body2" color="text.secondary">Back to Customers</Typography>
  </Stack>

  <Stack direction={{ xs: 'column', sm: 'row' }} justifyContent="space-between"
    alignItems={{ sm: 'center' }} mb={4} spacing={2}>
    <Box>
      <Typography variant="h4" fontWeight={700}>{record.name}</Typography>
      <Stack direction="row" spacing={1} mt={1}>
        <Chip label="Active" color="success" />
        <Chip label="Pro Plan" variant="outlined" />
      </Stack>
    </Box>
    <Stack direction="row" spacing={1.5}>
      <Button variant="outlined">Edit</Button>
      <Button variant="contained">Send Message</Button>
    </Stack>
  </Stack>

  <Tabs value={tab} onChange={setTab}
    sx={{ borderBottom: '2px solid var(--mui-palette-divider)', mb: 4,
          '& .MuiTabs-indicator': { height: 3, borderRadius: '3px 3px 0 0' } }}>
    <Tab label="Overview" />
    <Tab label="Activity" />
    <Tab label="Billing" />
  </Tabs>

  <Grid container spacing={4}>
    <Grid xs={12} md={8}>{/* main content */}</Grid>
    <Grid xs={12} md={4}>
      <Stack spacing={3}>
        <Card elevation={2} sx={{ borderRadius: 2 }}>
          <CardHeader title="Details" titleTypographyProps={{ variant: 'h6' }}
            sx={{ pb: 1.5 }} />
          <CardContent sx={{ pt: 0 }}>
            {/* key-value metadata */}
          </CardContent>
        </Card>
      </Stack>
    </Grid>
  </Grid>
</Box>
```

---

## 5. Section Spacing — Generous

| Context                  | `sx` value   | Pixels |
|--------------------------|--------------|--------|
| Page content top         | `pt: 4`      | 32px   |
| Page title block bottom  | `mb: 5`      | 40px   |
| Between major sections   | `mb: 5`      | 40px   |
| Between related cards    | `spacing: 3` | 24px   |
| Card padding             | `p: 3–4`     | 24–32px|
| Form field gap           | `spacing: 3.5`| 28px  |
| Inline pair gap          | `spacing: 1.5`| 12px  |

---

## 6. Responsive Breakpoints

| MUI Key | Width  | Behavior                          |
|---------|--------|-----------------------------------|
| `xs`    | 0px    | Mobile — temporary Drawer         |
| `sm`    | 600px  | Tablet small — 2-col metric grid  |
| `md`    | 900px  | Tablet — permanent Drawer 256px   |
| `lg`    | 1200px | Desktop — `Container maxWidth="lg"`|
| `xl`    | 1536px | Large desktop                     |

```jsx
const isMobile = useMediaQuery(theme.breakpoints.down('md'));
<Drawer variant={isMobile ? 'temporary' : 'permanent'} … />
```

---

## 7. Z-Index Stack

| Layer    | Value |
|----------|-------|
| AppBar   | 1101  |
| Drawer   | 1200  |
| Dialog   | 1300  |
| Snackbar | 1400  |
| Tooltip  | 1500  |
