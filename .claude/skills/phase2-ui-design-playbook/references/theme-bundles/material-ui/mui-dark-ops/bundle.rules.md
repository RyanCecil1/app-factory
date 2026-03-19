# MUI — Dark Ops — bundle.rules.md
> MUI v5 component contract. Dark, high-contrast, operator-grade. 2px radius. Monospace.

---

## 1. Design Principles
- **Operator terminal aesthetic.** Every UI element reads like a command-line tool built with MUI.
- **JetBrains Mono everywhere.** Override Roboto globally via `theme.typography.fontFamily`.
- **Color = status signal only.** Cyan/green/red are not decorative — they mean something.
- **Outline-first buttons.** `variant="outlined"` is the default; filled only for destructive confirms.
- **Zero light.** `data-mui-color-scheme` is always `"dark"` — no light toggle.

---

## 2. Global Theme Object Reference

```ts
const theme = extendTheme({
  defaultColorScheme: 'dark',
  colorSchemes: { dark: { palette: { ... } } },  // light scheme NOT provided
  shape: { borderRadius: 2 },
  typography: {
    fontFamily: "'JetBrains Mono', 'Fira Code', 'IBM Plex Mono', monospace",
    fontSize: 14,
    allVariants: { letterSpacing: '0.01em' },
    button: {
      textTransform: 'uppercase',   // operator convention — uppercase stays
      fontWeight: 500,
      letterSpacing: '0.06em',
    },
    h1: { fontSize: '1.25rem', fontWeight: 500 },
    h2: { fontSize: '1.125rem', fontWeight: 500 },
    h3: { fontSize: '1rem', fontWeight: 500 },
    h4: { fontSize: '1rem', fontWeight: 500 },
    h5: { fontSize: '0.9375rem', fontWeight: 500 },
    h6: { fontSize: '0.875rem', fontWeight: 600 },
    body1: { fontSize: '0.875rem' },
    body2: { fontSize: '0.8125rem' },
    caption: { fontSize: '0.6875rem', textTransform: 'uppercase', letterSpacing: '0.08em' },
  },
  components: {
    MuiButton: {
      defaultProps: { size: 'small', variant: 'outlined', disableElevation: true },
      styleOverrides: {
        outlined: { borderColor: 'currentColor' },
        containedPrimary: {
          backgroundColor: 'transparent',
          border: '1px solid',
          borderColor: 'primary.main',
          color: 'primary.main',
          '&:hover': { backgroundColor: 'action.hover', boxShadow: 'var(--border-glow-cyan)' },
        },
      }
    },
    MuiTextField: { defaultProps: { size: 'small', variant: 'outlined' } },
    MuiDataGrid: {
      defaultProps: { density: 'compact', disableRowSelectionOnClick: true },
      styleOverrides: { root: { fontFamily: 'inherit', fontSize: '0.8125rem' } }
    },
    MuiAppBar: {
      defaultProps: { elevation: 0, color: 'default' },
      styleOverrides: { root: { borderBottom: '1px solid var(--mui-palette-divider)', backgroundColor: 'var(--mui-palette-background-paper)' } }
    },
    MuiDrawer: {
      styleOverrides: { paper: { backgroundColor: 'var(--drawer-bg)', borderRight: '1px solid var(--drawer-border)' } }
    },
    MuiCard: {
      defaultProps: { variant: 'outlined', elevation: 0 },
      styleOverrides: { root: { backgroundColor: 'var(--mui-palette-background-paper)' } }
    },
    MuiChip: {
      defaultProps: { size: 'small', variant: 'outlined' },
    },
    MuiTooltip: {
      defaultProps: { arrow: true },
      styleOverrides: {
        tooltip: { fontFamily: 'inherit', fontSize: '0.75rem', backgroundColor: '#1A1A1A', border: '1px solid var(--mui-palette-divider)' }
      }
    }
  }
});
```

---

## 3. Buttons

| Scenario            | MUI Props                                      | Visual result             |
|---------------------|------------------------------------------------|---------------------------|
| Default action      | `variant="outlined" color="primary" size="small"` | Cyan border + text     |
| Confirm / submit    | `variant="outlined" color="secondary" size="small"` | Green border + text  |
| Destructive         | `variant="outlined" color="error" size="small"` | Red border + text        |
| Critical confirm    | `variant="contained" color="error" disableElevation` | Filled red          |
| Ghost / low-pri     | `variant="text" color="inherit" size="small"`  | Text only, no border      |
| Icon action         | `<IconButton size="small" color="primary">`    | Cyan icon, ripple         |

- **ALL labels uppercase** (`textTransform: 'uppercase'` in theme)
- **Ripple:** always on — use `color="primary"` ripple (cyan)
- **Hover glow:** add `sx={{ '&:hover': { boxShadow: 'var(--border-glow-cyan)' } }}`
- **Loading:** `<CircularProgress size={12} color="primary" sx={{ mr: 1 }} />` prefix

---

## 4. Inputs

- `variant="outlined"` always · `size="small"` always
- Focus ring: auto from MUI + cyan primary color = cyan outline on focus
- **Placeholder style:** `'& .MuiInputBase-input::placeholder': { color: 'rgba(255,255,255,0.28)', opacity: 1 }`
- **Label:** always uppercase via `InputLabelProps={{ sx: { textTransform: 'uppercase', fontSize: '0.75rem', letterSpacing: '0.06em' } }}`
- Error: `error` + `helperText` → red border + red 11px text

---

## 5. Cards

```jsx
// Standard dark ops card
<Card variant="outlined" sx={{ bgcolor: 'background.paper', borderColor: 'divider' }}>
  <CardHeader
    title="PANEL TITLE"
    titleTypographyProps={{ variant: 'caption', color: 'text.secondary' }}
    sx={{ borderBottom: '1px solid', borderColor: 'divider', py: 1, px: 2 }}
  />
  <CardContent sx={{ p: 2, '&:last-child': { pb: 2 } }}>
    {/* content */}
  </CardContent>
</Card>

// Active / alert card — cyan glow
<Card variant="outlined" sx={{ borderColor: 'primary.main', boxShadow: 'var(--border-glow-cyan)' }}>

// Critical card — red glow
<Card variant="outlined" sx={{ borderColor: 'error.main', boxShadow: 'var(--glow-red)' }}>
```

- **Metric card value:** `color: 'primary.main'` (cyan) + `className="glow-cyan"` for active metrics
- **Card titles:** always uppercase caption variant, `color: 'text.secondary'`
- **No `CardMedia`** in Dark Ops context

---

## 6. DataGrid — Operator Style

```jsx
<DataGrid
  density="compact"
  rows={rows}
  columns={columns}
  disableRowSelectionOnClick
  pageSizeOptions={[50, 100]}
  sx={{
    border: 'none',
    fontFamily: 'inherit',
    fontSize: '0.8125rem',
    color: 'text.primary',
    '& .MuiDataGrid-columnHeaders': {
      bgcolor: 'transparent',
      borderBottom: '2px solid',
      borderColor: 'primary.main',
      fontSize: '0.6875rem',
      textTransform: 'uppercase',
      letterSpacing: '0.08em',
      color: 'text.secondary',
    },
    '& .MuiDataGrid-row:hover': {
      bgcolor: 'action.hover',
      borderLeft: '2px solid',
      borderColor: 'primary.main',
    },
    '& .MuiDataGrid-cell': {
      borderColor: 'divider',
      py: '6px',
    },
    '& .MuiDataGrid-footerContainer': {
      borderTop: '1px solid',
      borderColor: 'divider',
      fontSize: '0.75rem',
    },
    // Critical row override
    '& .row--critical': {
      bgcolor: 'rgba(255,23,68,0.06)',
      borderLeft: '2px solid',
      borderColor: 'error.main',
    },
  }}
/>
```

- **Status cells:** `renderCell` returning text with color — `[OK]` in green, `[CRIT]` in red
- **Timestamp cells:** always monospace, `valueFormatter` for relative time

---

## 7. Navigation

### AppBar — operator bar
```jsx
<AppBar position="fixed" elevation={0} color="default"
  sx={{ zIndex: (t) => t.zIndex.drawer + 1,
        bgcolor: 'background.paper',
        borderBottom: '1px solid var(--mui-palette-divider)',
        height: 44 }}>
  <Toolbar variant="dense" sx={{ minHeight: 44, gap: 2 }}>
    <Typography variant="caption" fontWeight={600} color="primary.main" className="glow-cyan"
      sx={{ letterSpacing: '0.12em', textTransform: 'uppercase' }}>
      SYSTEM NAME
    </Typography>
    <Box flex={1} />
    {/* live clock, ping dot, user tag [USER@SYS] */}
    <Box sx={{ display: 'flex', alignItems: 'center', gap: 0.5 }}>
      <Box sx={{ width: 6, height: 6, borderRadius: '50%', bgcolor: 'success.main',
        animation: 'pulse 2s infinite', boxShadow: 'var(--glow-green)' }} />
      <Typography variant="caption" color="text.secondary">[USER@SYS]</Typography>
    </Box>
  </Toolbar>
</AppBar>
```

### Drawer — deep black
```jsx
<Drawer variant="permanent"
  sx={{ width: 200, '& .MuiDrawer-paper': { width: 200, bgcolor: 'var(--drawer-bg)',
    borderRight: '1px solid var(--drawer-border)' } }}>
  <Toolbar variant="dense" sx={{ minHeight: 44 }} />
  <List dense disablePadding>
    <ListSubheader sx={{ bgcolor: 'transparent', color: 'var(--drawer-section-label)',
      fontSize: '0.6875rem', textTransform: 'uppercase', letterSpacing: '0.10em', lineHeight: '28px' }}>
      MODULES
    </ListSubheader>
    <ListItemButton selected={active} sx={{
      py: 0.5, pl: 2, minHeight: 32,
      color: active ? 'var(--drawer-active-text)' : 'var(--drawer-text)',
      bgcolor: active ? 'var(--drawer-active-bg)' : 'transparent',
      borderLeft: active ? '2px solid var(--drawer-active-bar)' : '2px solid transparent',
      borderRadius: 0,
      '&:hover': { bgcolor: 'rgba(0,229,255,0.06)', color: 'rgba(255,255,255,0.85)' },
    }}>
      <ListItemIcon sx={{ minWidth: 28, color: 'inherit' }}>
        <Icon sx={{ fontSize: 14 }} />
      </ListItemIcon>
      <ListItemText primary="MODULE" primaryTypographyProps={{ fontSize: '0.8125rem', textTransform: 'uppercase', letterSpacing: '0.04em' }} />
    </ListItemButton>
  </List>
</Drawer>
```

### Status Bar (bottom, optional)
```jsx
<Box sx={{ position: 'fixed', bottom: 0, left: 0, right: 0, height: 22,
  bgcolor: 'background.paper', borderTop: '1px solid var(--mui-palette-divider)',
  display: 'flex', alignItems: 'center', px: 2, gap: 3, zIndex: 30 }}>
  <Typography variant="caption" color="text.secondary" fontSize="0.6875rem">
    [USER@SYS]
  </Typography>
  <Typography variant="caption" color="success.main" fontSize="0.6875rem">
    [OK] NOMINAL
  </Typography>
</Box>
```

---

## 8. Feedback & Status

```jsx
// Status chip — bracket notation
<Chip label="[OK]"     size="small" variant="outlined" color="success" />
<Chip label="[WARN]"   size="small" variant="outlined" color="warning" />
<Chip label="[CRIT]"   size="small" variant="outlined" color="error"   />
<Chip label="[PEND]"   size="small" variant="outlined" color="primary" />
<Chip label="[OFFLINE]" size="small" variant="outlined" sx={{ color: 'text.disabled', borderColor: 'divider' }} />

// Snackbar — bottom left (operator convention)
<Snackbar anchorOrigin={{ vertical: 'bottom', horizontal: 'left' }} autoHideDuration={5000}>
  <Alert severity="error" variant="outlined" icon={false}
    sx={{ fontFamily: 'inherit', fontSize: '0.8125rem',
          '&::before': { content: '"[CRIT] "', color: 'error.main' } }}>
    Message
  </Alert>
</Snackbar>
```

---

## 9. Forbidden Patterns ✗

- ✗ No light color scheme — Dark Ops is always dark
- ✗ No filled/contained buttons except `color="error"` confirmations
- ✗ No `borderRadius > 4px` anywhere (theme sets 2px)
- ✗ No sans-serif font — monospace only via theme override
- ✗ No gradient backgrounds
- ✗ No skeleton loaders — use `[LOADING...]` Typography with `animate-pulse` indicator
- ✗ No MUI `Snackbar anchorOrigin bottom-right` — operator style is bottom-left
- ✗ No color used decoratively — cyan/green/red mean status
- ✗ No ripple disable — keep MUI ripple with `color="primary"` (cyan)
- ✗ No `CardMedia` — data only, no images
