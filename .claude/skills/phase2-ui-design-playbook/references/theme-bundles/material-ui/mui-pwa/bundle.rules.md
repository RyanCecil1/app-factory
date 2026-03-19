# MUI — PWA — bundle.rules.md
> MUI v5 component contract. Touch-first, simple, enterprise PWA. 8px radius.

---

## 1. Design Principles
- **Touch-first, mouse-enhanced.** Every MUI component sized for 44px minimum tap target.
- **Plus Jakarta Sans.** Override Roboto for a modern, enterprise-friendly sans.
- **Simple and learnable.** One primary action per screen on mobile.
- **MUI Bottom Navigation** for mobile shell — not custom.
- **Accessible by default.** Leverage MUI's built-in ARIA; add labels everywhere.

---

## 2. Global Theme Object Reference

```ts
const theme = extendTheme({
  colorSchemes: {
    light: { palette: { ... } },
    dark:  { palette: { ... } }
  },
  shape: { borderRadius: 8 },
  typography: {
    fontFamily: "'Plus Jakarta Sans', 'DM Sans', 'Helvetica', sans-serif",
    fontSize: 15,
    button: { textTransform: 'none', fontWeight: 500, fontSize: '0.9375rem' },
    h4: { fontSize: '1.375rem', fontWeight: 700 },
    h5: { fontSize: '1.125rem', fontWeight: 600 },
    h6: { fontSize: '1rem',     fontWeight: 600 },
    body1: { fontSize: '0.9375rem' },
    body2: { fontSize: '0.875rem'  },
    caption: { fontSize: '0.8125rem' },
  },
  components: {
    MuiButton: {
      defaultProps: { disableElevation: false },
      styleOverrides: {
        root: { borderRadius: 8, minHeight: 44, paddingLeft: 20, paddingRight: 20 },
        sizeMedium: { minHeight: 44 },
        sizeSmall:  { minHeight: 36 },     // desktop only — never use in mobile primary actions
        sizeLarge:  { minHeight: 52 },
      }
    },
    MuiIconButton: {
      styleOverrides: { root: { minWidth: 44, minHeight: 44, borderRadius: 8 } }
    },
    MuiTextField: {
      defaultProps: { variant: 'outlined', fullWidth: true },
      styleOverrides: {
        root: {
          '& .MuiInputBase-root': { minHeight: 48, fontSize: '0.9375rem', borderRadius: 8 }
        }
      }
    },
    MuiCard: {
      defaultProps: { elevation: 1 },
      styleOverrides: { root: { borderRadius: 12 } }
    },
    MuiListItemButton: {
      styleOverrides: { root: { minHeight: 56, borderRadius: 8 } }
    },
    MuiBottomNavigation: {
      styleOverrides: { root: { height: 'calc(56px + var(--safe-bottom))' } }
    },
    MuiAppBar: {
      defaultProps: { elevation: 0, color: 'default' },
      styleOverrides: { root: {
        borderBottom: '1px solid var(--mui-palette-divider)',
        bgcolor: 'background.paper',
      }}
    },
    MuiChip: {
      styleOverrides: { root: { borderRadius: 6 } }
    },
    MuiDialog: {
      styleOverrides: { paper: { borderRadius: 16, margin: 16 } }
    },
    MuiFab: {
      styleOverrides: { root: { borderRadius: 16 } }
    }
  }
});
```

---

## 3. Buttons

| Context           | MUI Props                                      | Height  |
|-------------------|------------------------------------------------|---------|
| Primary mobile    | `variant="contained" size="large" fullWidth`   | 52px    |
| Primary desktop   | `variant="contained" size="medium"`            | 44px    |
| Secondary         | `variant="outlined" size="medium"`             | 44px    |
| Tertiary / ghost  | `variant="text" size="medium"`                 | 44px    |
| Danger            | `variant="contained" color="error" size="medium"` | 44px |
| Icon              | `<IconButton size="medium">` (44px touch target) | 44px  |
| FAB               | `<Fab color="primary">` 56px circle · `extended` for labeled | 56px |

- **Always `disableElevation={false}`** on contained buttons — subtle shadow is intentional for PWA depth
- **`fullWidth` on mobile** for all primary and secondary actions
- **`textTransform: 'none'`** globally — sentence case
- **Loading:** `<CircularProgress size={20} color="inherit" sx={{ mr: 1 }} />`

---

## 4. Inputs

- `variant="outlined"` · `fullWidth` · default size (not `size="small"`)
- Input height: **48px minimum** on mobile · 44px on desktop
- `InputProps={{ style: { borderRadius: 8 } }}` (or via theme override)
- `label` always present — never rely on placeholder alone
- **Mobile DatePicker:** `<MobileDatePicker>` from `@mui/x-date-pickers` (bottom sheet)
- **Desktop DatePicker:** `<DatePicker>` (popover)
- Multi-step forms: max 4 fields per step, `<MobileStepper>` for progress

---

## 5. Cards & List Items

### Cards
```jsx
// Standard content card
<Card elevation={1} sx={{ borderRadius: 2 }}>
  <CardContent sx={{ p: 2.5 }}>…</CardContent>
</Card>

// Tappable card — tap ripple + chevron
<Card elevation={1} sx={{ borderRadius: 2 }}>
  <CardActionArea onClick={…} sx={{ p: 0 }}>
    <CardContent>
      <Stack direction="row" justifyContent="space-between" alignItems="center">
        <Box>{/* content */}</Box>
        <ChevronRightIcon color="action" />
      </Stack>
    </CardContent>
  </CardActionArea>
</Card>

// Metric card
<Card elevation={1} sx={{ borderRadius: 2 }}>
  <CardContent sx={{ p: 2.5 }}>
    <Typography variant="body2" color="text.secondary" mb={0.5}>Total Revenue</Typography>
    <Typography variant="h4" fontWeight={700}>$42,800</Typography>
    <Typography variant="body2" color="success.main" mt={0.5}>▲ 3.2% this month</Typography>
  </CardContent>
</Card>
```

### List Items (mobile-optimized)
```jsx
<List disablePadding>
  <ListItemButton onClick={…} sx={{ minHeight: 56, py: 1.5 }}>
    <ListItemAvatar>
      <Avatar sx={{ bgcolor: 'primary.50', color: 'primary.main' }}>
        <Icon />
      </Avatar>
    </ListItemAvatar>
    <ListItemText
      primary={<Typography variant="body1" fontWeight={500}>Title</Typography>}
      secondary={<Typography variant="body2" color="text.secondary" noWrap>Subtitle</Typography>}
    />
    <ListItemSecondaryAction>
      <Chip label="Active" color="success" size="small" />
    </ListItemSecondaryAction>
  </ListItemButton>
  <Divider component="li" />
</List>
```

---

## 6. Navigation

### Mobile — Bottom Navigation
```jsx
<BottomNavigation showLabels value={activeTab} onChange={handleChange}
  sx={{ position: 'fixed', bottom: 0, left: 0, right: 0, zIndex: 50,
        height: 'calc(56px + var(--safe-bottom))',
        pb: 'var(--safe-bottom)',
        borderTop: '1px solid', borderColor: 'divider',
        bgcolor: 'background.paper' }}>
  <BottomNavigationAction label="Home"    icon={<HomeIcon />} />
  <BottomNavigationAction label="Records" icon={<ListIcon />} />
  <BottomNavigationAction label="Reports" icon={<BarChartIcon />} />
  <BottomNavigationAction label="Profile" icon={<PersonIcon />} />
</BottomNavigation>
```
- `showLabels` always true
- Max 5 tabs — use icon-only with active dot if 5
- Active color inherits `primary.main`

### FAB (primary create action)
```jsx
<Fab color="primary" aria-label="add"
  sx={{ position: 'fixed', bottom: 'calc(72px + var(--safe-bottom))', right: 16, zIndex: 60 }}>
  <AddIcon />
</Fab>
```

### Top App Bar (mobile)
```jsx
<AppBar position="fixed" elevation={0} color="default"
  sx={{ zIndex: 50, bgcolor: 'background.paper',
        borderBottom: '1px solid', borderColor: 'divider',
        pt: 'var(--safe-top)' }}>
  <Toolbar sx={{ minHeight: 56 }}>
    <IconButton edge="start" onClick={…}><MenuIcon /></IconButton>
    <Typography variant="h6" sx={{ flexGrow: 1, textAlign: { xs: 'center', md: 'left' } }}>
      Page Title
    </Typography>
    <IconButton><SearchIcon /></IconButton>
    <IconButton><NotificationsIcon /></IconButton>
  </Toolbar>
</AppBar>
```

### Tablet+ — Drawer
```jsx
// Tablet md+: permanent narrow drawer 240px
<Drawer variant={isMobile ? 'temporary' : 'permanent'}
  sx={{ width: 240, '& .MuiDrawer-paper': { width: 240, borderRight: '1px solid var(--mui-palette-divider)' } }}>
  <Toolbar />
  <List>{/* nav items, minHeight 48px each */}</List>
</Drawer>
```

---

## 7. Dialogs & Sheets

- **Mobile forms:** `<Dialog fullScreen>` on `xs` breakpoint
- **Confirmation:** `<Dialog maxWidth="xs" fullWidth>` — native dialog, not bottom sheet
- **MUI bottom sheet:** use `<Drawer anchor="bottom">` with `borderRadius: '16px 16px 0 0'`

```jsx
// Bottom sheet pattern
<Drawer anchor="bottom" open={open} onClose={handleClose}
  sx={{ '& .MuiDrawer-paper': { borderRadius: '16px 16px 0 0', pb: 'var(--safe-bottom)',
        maxHeight: '90vh', overflow: 'auto' } }}>
  <Box sx={{ width: 40, height: 4, bgcolor: 'divider', borderRadius: 2, mx: 'auto', mt: 1.5, mb: 2 }} />
  {children}
</Drawer>
```

---

## 8. Feedback

- **Snackbar:** `anchorOrigin={{ vertical: 'bottom', horizontal: 'center' }}` on mobile
- `anchorOrigin={{ vertical: 'bottom', horizontal: 'right' }}` on desktop
- `autoHideDuration={4000}` · max 2 stacked
- **Offline `<Alert>`:** persistent, `severity="warning"`, `variant="filled"`, top of content area

---

## 9. Forbidden Patterns ✗

- ✗ No `size="small"` components as primary actions on mobile
- ✗ No `minHeight < 44px` on any tappable element on mobile
- ✗ No font size below `0.8125rem` (13px) anywhere
- ✗ No hover-only affordances for important information
- ✗ No `@mui/x-data-grid` on mobile — use card/list view below `md`
- ✗ No `Dialog` without `fullScreen` on `xs` for multi-field forms
- ✗ No `variant="standard"` TextField
- ✗ No horizontal overflow on `xs/sm`
- ✗ No fixed-width containers on mobile — everything `width: '100%'`
- ✗ No custom z-index values — use `theme.zIndex.*`
- ✗ No `borderRadius > 16px` on cards (12px card, 16px sheet, 50% avatar only)
