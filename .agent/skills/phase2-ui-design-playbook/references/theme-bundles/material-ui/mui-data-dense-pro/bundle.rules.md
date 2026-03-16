# MUI — Data Dense Pro — bundle.rules.md
> MUI v5 component contract. Light, compact, enterprise-grade. 4px radius.

---

## 1. Design Principles
- **Information density first.** Every MUI component configured for maximum data per viewport.
- **Flat enterprise aesthetic.** Minimal elevation — borders over shadows.
- **IBM Plex Sans throughout.** Override MUI's Roboto default with `theme.typography.fontFamily`.
- **4px radius locked.** All components share `theme.shape.borderRadius = 4`.
- **Dark nav, light content.** Drawer stays dark navy even in light mode — creates clear hierarchy.

---

## 2. Global Theme Object Reference

```ts
const theme = extendTheme({
  colorSchemes: { light: { palette: {...} }, dark: { palette: {...} } },
  shape: { borderRadius: 4 },
  typography: {
    fontFamily: "'IBM Plex Sans', 'Geist', 'Helvetica', sans-serif",
    fontSize: 14,
    button: { textTransform: 'none', fontWeight: 500 },  // NO uppercase
  },
  components: {
    MuiButton:    { defaultProps: { size: 'small', disableElevation: true } },
    MuiTextField: { defaultProps: { size: 'small', variant: 'outlined' } },
    MuiChip:      { defaultProps: { size: 'small' } },
    MuiDataGrid:  { defaultProps: { density: 'compact', disableRowSelectionOnClick: true } },
    MuiTableCell: { styleOverrides: { root: { fontSize: '0.8125rem', padding: '6px 12px' } } },
    MuiAppBar:    { defaultProps: { elevation: 0 },
                   styleOverrides: { root: { borderBottom: '1px solid var(--mui-palette-divider)' } } },
    MuiCard:      { defaultProps: { variant: 'outlined', elevation: 0 } },
    MuiPaper:     { defaultProps: { variant: 'outlined', elevation: 0 } },
  }
});
```

**Critical override: `textTransform: 'none'` on buttons** — sentence case in enterprise data tools.

---

## 3. Buttons

| Variant     | MUI Props                              | Use                        |
|-------------|----------------------------------------|----------------------------|
| Primary     | `variant="contained" disableElevation` | Main CTA                   |
| Secondary   | `variant="outlined"`                   | Secondary action           |
| Ghost       | `variant="text"`                       | Inline / low-priority      |
| Destructive | `variant="contained" color="error" disableElevation` | Delete/remove |
| Icon        | `<IconButton size="small">`            | Table row actions          |

- **Size:** always `size="small"` (30px) in tables and toolbars · `size="medium"` (36px) in forms
- **`disableElevation`:** always true — no shadow on contained buttons
- **No uppercase:** `textTransform: 'none'` in theme override
- **Loading:** `<CircularProgress size={14} />` inside button, `disabled` during load
- **Button group:** `<ButtonGroup variant="outlined" size="small">` for segmented controls

---

## 4. Inputs — TextField

- `variant="outlined"` always · `size="small"` (40px height) always
- `fullWidth` on all fields inside forms and filter bars
- `InputProps={{ startAdornment: <SearchIcon fontSize="small" /> }}` for search fields
- **Filter bar inputs:** `size="small"` + `sx={{ minWidth: 160 }}`
- **Select:** `<TextField select size="small">` — never bare `<Select>` in forms
- **Autocomplete:** always `size="small"` + `disablePortal` inside modals
- **No floating labels in filter bars** — use `placeholder` only, no `label` prop for toolbar inputs
- **Error:** `error` prop + `helperText` — no toast for field errors

---

## 5. Cards & Paper

- Default: `<Card variant="outlined">` — no elevation
- `<CardHeader>` with `titleTypographyProps={{ variant: 'subtitle2' }}` for dense headers
- `<CardContent sx={{ p: 2, '&:last-child': { pb: 2 } }}>` — MUI adds pb:3 by default, override it
- **Metric card:**
  ```jsx
  <Card variant="outlined">
    <CardContent sx={{ p: 2 }}>
      <Typography variant="caption" color="text.secondary" display="block">REVENUE</Typography>
      <Typography variant="h5" fontWeight={600}>$42,800</Typography>
      <Typography variant="caption" color="success.main">▲ 3.2%</Typography>
    </CardContent>
  </Card>
  ```
- No `CardMedia` in data-dense context — data cards only
- **Panel wrapper:** `<Paper variant="outlined" sx={{ p: 0, overflow: 'hidden' }}>`

---

## 6. DataGrid

```jsx
<DataGrid
  density="compact"
  rows={rows}
  columns={columns}
  disableRowSelectionOnClick
  pageSizeOptions={[25, 50, 100]}
  initialState={{ pagination: { paginationModel: { pageSize: 25 } } }}
  sx={{
    border: 'none',
    fontSize: '0.8125rem',
    '& .MuiDataGrid-columnHeaders': {
      backgroundColor: 'action.hover',
      fontSize: '0.75rem',
      fontWeight: 600,
      textTransform: 'uppercase',
      letterSpacing: '0.04em',
    },
    '& .MuiDataGrid-row:hover': { backgroundColor: 'action.hover' },
    '& .MuiDataGrid-cell': { borderColor: 'divider' },
    '& .MuiDataGrid-footerContainer': { borderTop: '1px solid', borderColor: 'divider' },
  }}
/>
```

- **Column rules:** always set `minWidth` · numbers `align="right"` · status = `renderCell` Chip
- **No vertical column lines** by default — `showColumnVerticalBorder={false}` (default)
- **Action column:** `renderCell` with `<IconButton size="small">` · always pin right
- **Toolbar:** `<GridToolbar>` for export/columns toggle · position above grid in `Paper`

---

## 7. Navigation

### AppBar + Toolbar
```jsx
<AppBar position="fixed" elevation={0} color="default"
  sx={{ zIndex: theme.zIndex.drawer + 1, borderBottom: '1px solid', borderColor: 'divider', bgcolor: 'background.paper' }}>
  <Toolbar variant="dense" sx={{ minHeight: 48 }}>
    …
  </Toolbar>
</AppBar>
```
- `color="default"` → `bgcolor: 'background.paper'` (white in light, dark surface in dark)
- `variant="dense"` Toolbar = 48px height (vs 64px standard)

### Drawer (dark navy, always)
```jsx
<Drawer variant="permanent"
  sx={{
    width: 220,
    '& .MuiDrawer-paper': {
      width: 220,
      bgcolor: 'var(--drawer-bg)',
      borderRight: '1px solid var(--drawer-border)',
      boxSizing: 'border-box',
    }
  }}>
  <Toolbar variant="dense" />  {/* spacer */}
  <List dense disablePadding>
    <ListSubheader sx={{ bgcolor: 'transparent', color: 'var(--drawer-section-label)',
      fontSize: '0.6875rem', textTransform: 'uppercase', letterSpacing: '0.06em', lineHeight: '32px' }}>
      MAIN
    </ListSubheader>
    <ListItemButton selected={active} sx={{
      pl: 2, py: 0.5, minHeight: 36,
      color: active ? 'var(--drawer-active-text)' : 'var(--drawer-text)',
      bgcolor: active ? 'var(--drawer-active-bg)' : 'transparent',
      borderLeft: active ? '2px solid var(--drawer-active-bar)' : '2px solid transparent',
      '&:hover': { bgcolor: 'var(--drawer-active-bg)', color: '#fff' },
    }}>
      <ListItemIcon sx={{ minWidth: 32, color: 'inherit' }}><Icon sx={{ fontSize: 16 }} /></ListItemIcon>
      <ListItemText primary="Label" primaryTypographyProps={{ fontSize: '0.8125rem' }} />
    </ListItemButton>
  </List>
</Drawer>
```

### Breadcrumbs
```jsx
<Breadcrumbs separator="›" sx={{ mb: 2, fontSize: '0.8125rem' }}>
  <Link color="inherit" href="…">Parent</Link>
  <Typography color="text.primary" fontSize="0.8125rem" fontWeight={500}>Current</Typography>
</Breadcrumbs>
```

---

## 8. Chips — Status Badges

```jsx
// Status chips in DataGrid cells
<Chip label="Active"  color="success" size="small" variant="outlined" />
<Chip label="Pending" color="warning" size="small" variant="outlined" />
<Chip label="Error"   color="error"   size="small" variant="outlined" />
```

- `size="small"` always in tables · `size="medium"` standalone
- `variant="outlined"` for status · `variant="filled"` for tags/categories
- No custom colors — use MUI semantic `color` prop only

---

## 9. Dialogs

```jsx
<Dialog maxWidth="sm" fullWidth open={open}>
  <DialogTitle sx={{ fontSize: '1rem', fontWeight: 600, pb: 1 }}>
    Title
    <IconButton onClick={onClose} sx={{ position: 'absolute', right: 8, top: 8 }}>
      <CloseIcon fontSize="small" />
    </IconButton>
  </DialogTitle>
  <Divider />
  <DialogContent sx={{ pt: 2 }}>…</DialogContent>
  <DialogActions sx={{ px: 3, py: 1.5 }}>
    <Button size="small" onClick={onClose}>Cancel</Button>
    <Button size="small" variant="contained" disableElevation>Save</Button>
  </DialogActions>
</Dialog>
```

| `maxWidth` | Use                           |
|------------|-------------------------------|
| `xs`       | Confirm/delete dialogs        |
| `sm`       | Standard create/edit forms    |
| `md`       | Multi-field forms, previews   |
| `lg`       | Code editors, data comparison |

---

## 10. Feedback

- **Snackbar:** `anchorOrigin={{ vertical: 'bottom', horizontal: 'right' }}` · `autoHideDuration={4000}`
- **Alert severity:** `success` / `warning` / `error` / `info` — never custom colors
- **LinearProgress:** full-width above Paper/Card content during loading
- **Skeleton:** `variant="rectangular"` matching element height — not full-page

---

## 11. Forbidden Patterns ✗

- ✗ No `textTransform: 'uppercase'` on buttons (override theme default)
- ✗ No `elevation > 2` on Card/Paper in data-dense context
- ✗ No HTML `<table>` — always `@mui/x-data-grid`
- ✗ No `variant="standard"` TextField
- ✗ No `size="large"` components in dense tables or toolbars
- ✗ No hardcoded color hex values in `sx` — use `theme.palette.*` or CSS vars
- ✗ No `borderRadius > 4px` on any component
- ✗ No gradient backgrounds on any surface
- ✗ No `Box` for semantic content — use `Typography`, `Stack`, `Paper`
- ✗ No white sidebar — Drawer stays dark navy in both light and dark mode
