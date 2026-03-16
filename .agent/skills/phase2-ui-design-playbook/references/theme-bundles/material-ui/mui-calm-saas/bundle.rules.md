# MUI — Calm SaaS — bundle.rules.md
> MUI v5 component contract. Light, clean, friendly. 10px radius, generous spacing.

---

## 1. Design Principles
- **Friendly, not corporate.** Soft indigo, teal accents, warm off-white backgrounds.
- **DM Sans throughout.** Override Roboto for a clean, modern humanist sans.
- **Generous whitespace.** Breathe. Never compress to fit more data — paginate or expand.
- **Elevation over borders.** Use `elevation={1–2}` cards over `variant="outlined"` for warmth.
- **One calm experience.** No intense colors, no red urgency unless truly needed.

---

## 2. Global Theme Object Reference

```ts
const theme = extendTheme({
  colorSchemes: {
    light: { palette: { ... } },
    dark:  { palette: { ... } }
  },
  shape: { borderRadius: 10 },
  typography: {
    fontFamily: "'DM Sans', 'Nunito', 'Helvetica', sans-serif",
    fontSize: 15,
    button: { textTransform: 'none', fontWeight: 500, letterSpacing: '0.01em' },
    h4: { fontSize: '1.5rem',   fontWeight: 700, letterSpacing: '-0.01em' },
    h5: { fontSize: '1.25rem',  fontWeight: 600 },
    h6: { fontSize: '1.0625rem', fontWeight: 600 },
    body1: { fontSize: '0.9375rem', lineHeight: 1.65 },
    body2: { fontSize: '0.875rem',  lineHeight: 1.6  },
    caption: { fontSize: '0.8125rem' },
    overline: { fontSize: '0.6875rem', fontWeight: 600, letterSpacing: '0.10em', textTransform: 'uppercase' },
  },
  components: {
    MuiButton: {
      defaultProps: { disableElevation: true },
      styleOverrides: {
        root: { borderRadius: 10, textTransform: 'none', fontWeight: 500, padding: '8px 20px' },
        sizeMedium: { height: 40 },
        sizeSmall:  { height: 32 },
        sizeLarge:  { height: 48 },
        containedPrimary: {
          boxShadow: '0 2px 8px rgba(92,107,192,0.30)',
          '&:hover': { boxShadow: '0 4px 14px rgba(92,107,192,0.35)' }
        }
      }
    },
    MuiTextField: {
      defaultProps: { variant: 'outlined' },
      styleOverrides: {
        root: { '& .MuiOutlinedInput-root': { borderRadius: 10 } }
      }
    },
    MuiCard: {
      defaultProps: { elevation: 2 },
      styleOverrides: { root: { borderRadius: 16, overflow: 'hidden' } }
    },
    MuiPaper: {
      styleOverrides: { rounded: { borderRadius: 12 } }
    },
    MuiChip: {
      styleOverrides: { root: { borderRadius: 8, fontWeight: 500 } }
    },
    MuiDialog: {
      styleOverrides: { paper: { borderRadius: 20, overflow: 'hidden' } }
    },
    MuiAppBar: {
      defaultProps: { elevation: 0, color: 'default' },
      styleOverrides: { root: {
        bgcolor: 'background.paper',
        borderBottom: '1px solid var(--mui-palette-divider)'
      }}
    },
    MuiListItemButton: {
      styleOverrides: { root: { borderRadius: 10 } }
    },
    MuiTab: {
      styleOverrides: { root: { textTransform: 'none', fontWeight: 500, fontSize: '0.9375rem' } }
    },
    MuiTooltip: {
      defaultProps: { arrow: true },
      styleOverrides: { tooltip: { borderRadius: 8, fontSize: '0.8125rem' } }
    },
    MuiAlert: {
      styleOverrides: { root: { borderRadius: 10 } }
    },
  }
});
```

---

## 3. Buttons

| Variant     | MUI Props                             | Shadow / Feel        |
|-------------|---------------------------------------|----------------------|
| Primary     | `variant="contained" color="primary" disableElevation={false}` | Soft indigo shadow |
| Secondary   | `variant="outlined" color="primary"`  | Indigo border only   |
| Tonal       | `variant="contained" color="inherit" sx={{ bgcolor: 'primary.50', color: 'primary.main' }}` | Soft tint |
| Ghost       | `variant="text" color="primary"`      | Hover tint only      |
| Danger      | `variant="outlined" color="error"`    | Red outline          |
| Danger fill | `variant="contained" color="error" disableElevation` | Rare — confirm only |

- **Primary contained** gets soft box-shadow — one of the rare cases in this bundle
- **No uppercase** — `textTransform: 'none'` globally
- **Radius:** 10px from theme (larger than data-dense)
- **Size:** `medium` (40px) default · `large` (48px) for page primary CTAs · `small` (32px) for filters
- **Icon buttons:** `<IconButton color="primary">` — rounded square, 10px radius

---

## 4. Inputs

- `variant="outlined"` · `borderRadius: 10px` via theme
- Size: `medium` (56px) for standard forms · no `size="small"` for primary forms
- Use `size="small"` (40px) only in filter bars and inline contexts
- `label` always present — above input (MUI default outlined behavior)
- `helperText` for hints and validation — 13px, no icon
- **Focused border:** indigo primary — should feel welcoming not harsh
- `Select` over bare HTML select always
- `Autocomplete` with `sx={{ '& .MuiAutocomplete-tag': { borderRadius: 6 } }}`

---

## 5. Cards

```jsx
// Standard content card
<Card elevation={2} sx={{ borderRadius: 2 }}>
  <CardContent sx={{ p: 3 }}>…</CardContent>
</Card>

// Card with header
<Card elevation={2} sx={{ borderRadius: 2 }}>
  <CardHeader
    title="Section Title"
    subheader="Optional subtitle"
    titleTypographyProps={{ variant: 'h6' }}
    action={<IconButton size="small"><MoreVertIcon /></IconButton>}
    sx={{ pb: 1 }}
  />
  <Divider />
  <CardContent sx={{ p: 3 }}>…</CardContent>
</Card>

// Metric / stat card
<Card elevation={2} sx={{ borderRadius: 2, background: 'linear-gradient(135deg, #EDE7F6 0%, #ffffff 100%)' }}>
  <CardContent sx={{ p: 3 }}>
    <Typography variant="overline" color="text.secondary">MONTHLY REVENUE</Typography>
    <Typography variant="h4" fontWeight={700} mt={0.5} mb={1}>$42,800</Typography>
    <Chip label="▲ 3.2%" color="success" size="small" />
  </CardContent>
</Card>

// Highlighted / featured card
<Card elevation={4} sx={{ borderRadius: 2, bgcolor: 'primary.main', color: 'primary.contrastText' }}>
  <CardContent sx={{ p: 3 }}>
    {/* colored feature card — rare, max 1 per page */}
  </CardContent>
</Card>
```

- **Generous padding:** `p: 3` (24px) inside all cards
- Subtle gradient on metric cards is allowed — keep soft
- Featured colored cards: max 1 per page section

---

## 6. Tables

- MUI `<Table>` component is acceptable for calm SaaS (unlike data-dense which requires DataGrid)
- For large datasets: `@mui/x-data-grid` with `density="standard"` (not compact)

```jsx
// Standard MUI Table (calm, generous)
<TableContainer component={Paper} elevation={2} sx={{ borderRadius: 2 }}>
  <Table>
    <TableHead>
      <TableRow sx={{ '& th': { fontWeight: 600, bgcolor: 'primary.50', color: 'text.primary' } }}>
        <TableCell>Name</TableCell>
        <TableCell align="right">Status</TableCell>
      </TableRow>
    </TableHead>
    <TableBody>
      {rows.map(row => (
        <TableRow key={row.id} hover sx={{ '&:last-child td': { border: 0 } }}>
          <TableCell>{row.name}</TableCell>
          <TableCell align="right">
            <Chip label={row.status} color="success" size="small" />
          </TableCell>
        </TableRow>
      ))}
    </TableBody>
  </Table>
</TableContainer>
```

- Row height: `standard` (52px) — never compact in calm context
- No uppercase column headers — sentence case
- Hover: `hoverRow` with `hover` prop

---

## 7. Navigation

### AppBar — clean white top bar
```jsx
<AppBar position="fixed" elevation={0} color="default"
  sx={{ bgcolor: 'background.paper', borderBottom: '1px solid var(--mui-palette-divider)',
        zIndex: (t) => t.zIndex.drawer + 1 }}>
  <Toolbar sx={{ minHeight: 64, gap: 2 }}>
    <Typography variant="h6" fontWeight={700} color="primary.main">Logo</Typography>
    <Box flex={1} />
    <IconButton color="default"><NotificationsIcon /></IconButton>
    <Avatar sx={{ width: 32, height: 32, cursor: 'pointer' }}>A</Avatar>
  </Toolbar>
</AppBar>
```

### Drawer — light sidebar
```jsx
<Drawer variant="permanent"
  sx={{ width: 256, '& .MuiDrawer-paper': { width: 256,
    bgcolor: 'var(--drawer-bg)', borderRight: '1px solid var(--drawer-border)' } }}>
  <Toolbar sx={{ minHeight: 64 }} />
  <Box sx={{ p: 1.5, flex: 1, overflow: 'auto' }}>
    <List disablePadding>
      <ListSubheader sx={{ bgcolor: 'transparent', color: 'var(--drawer-section-label)',
        fontSize: '0.6875rem', fontWeight: 600, textTransform: 'uppercase',
        letterSpacing: '0.08em', lineHeight: '32px', px: 1 }}>
        Main
      </ListSubheader>
      <ListItemButton selected={active} sx={{
        borderRadius: '10px', mb: 0.25, py: 0.875,
        color: active ? 'var(--drawer-active-text)' : 'var(--drawer-text)',
        bgcolor: active ? 'var(--drawer-active-bg)' : 'transparent',
        '&.Mui-selected': { bgcolor: 'var(--drawer-active-bg)', color: 'var(--drawer-active-text)' },
        '&:hover': { bgcolor: 'action.hover' },
      }}>
        <ListItemIcon sx={{ minWidth: 36, color: 'inherit' }}><Icon /></ListItemIcon>
        <ListItemText primary="Dashboard" primaryTypographyProps={{ fontSize: '0.9375rem', fontWeight: active ? 500 : 400 }} />
      </ListItemButton>
    </List>
  </Box>
</Drawer>
```

- **Light sidebar** — no dark inversion (unlike Data Dense Pro)
- Active items: indigo tinted background + indigo text, no border bar
- Rounded list items: `borderRadius: 10px`
- Padding inside drawer for items: `p: 1.5`

### Tabs
```jsx
<Tabs value={tab} onChange={setTab} sx={{
  '& .MuiTab-root': { textTransform: 'none', fontSize: '0.9375rem', fontWeight: 500 },
  '& .MuiTabs-indicator': { height: 3, borderRadius: '3px 3px 0 0' }
}}>
```

---

## 8. Feedback

- **Snackbar:** `anchorOrigin={{ vertical: 'bottom', horizontal: 'right' }}`
- `Alert variant="filled"` for success · `variant="outlined"` for info/warning
- `Alert` always `sx={{ borderRadius: 10 }}` from theme
- **No alert banners at page top** for minor info — use snackbars
- **Linear progress:** only for multi-step operations, not page loading
- **Skeleton:** `borderRadius: 10px` to match card shapes

---

## 9. Forbidden Patterns ✗

- ✗ No dark sidebar — Drawer stays light (white/paper) in this theme
- ✗ No `variant="outlined"` as default Card style — use `elevation={2}` for warmth
- ✗ No `textTransform: 'uppercase'` anywhere (not even overline in buttons)
- ✗ No `density="compact"` DataGrid — use `standard` or `comfortable`
- ✗ No harsh red banners for non-critical events
- ✗ No `borderRadius < 8px` on cards, dialogs, or chips
- ✗ No monospace font for UI chrome (reserved for code blocks only)
- ✗ No `CardMedia` with dark overlays
- ✗ No more than 1 colored (non-white) card per section
- ✗ No `size="small"` TextField as primary form input — only for filters
- ✗ No `disableElevation` on primary contained buttons (shadow is intentional here)
