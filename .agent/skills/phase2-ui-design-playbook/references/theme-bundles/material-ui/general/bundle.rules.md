# Material UI — bundle.rules.md
> Component contract for MUI v5 enterprise applications.
> Follows Material Design 3 principles with MUI's opinionated component system.

---

## 1. Design Principles
- **Material Design 3 informed, not slavish.** Use MD3 elevation, state layers, and motion — skip pure MD2 flat patterns.
- **Component library first.** Use MUI built-ins before writing custom CSS. Override via `sx`, `styled`, or `theme.components`.
- **State layers over hard opacity.** Hover, focus, selected, and pressed states use alpha overlays, not color changes.
- **Elevation tells the story.** Paper depth communicates hierarchy — use the elevation scale intentionally.
- **Typography is a design system.** Use MUI's typographic variants consistently; don't create one-off sizes.

---

## 2. Typography — MUI Variants

| Variant     | Size       | Weight | Line Height | Usage                        |
|-------------|------------|--------|-------------|------------------------------|
| `h4`        | 2.125rem   | 400    | 1.235       | Page titles                  |
| `h5`        | 1.5rem     | 400    | 1.334       | Section headings             |
| `h6`        | 1.25rem    | 500    | 1.6         | Card titles, dialog titles   |
| `subtitle1` | 1rem       | 400    | 1.75        | Table headers, list subtext  |
| `subtitle2` | 0.875rem   | 500    | 1.57        | Secondary labels             |
| `body1`     | 1rem       | 400    | 1.5         | Primary body copy            |
| `body2`     | 0.875rem   | 400    | 1.43        | Dense body, list secondary   |
| `button`    | 0.875rem   | 500    | 1.75        | Button labels (uppercase)    |
| `caption`   | 0.75rem    | 400    | 1.66        | Helper text, timestamps      |
| `overline`  | 0.75rem    | 400    | 2.66        | Section labels (uppercase)   |

- **Font family:** Roboto (with fallbacks Helvetica, Arial)
- **Button text:** always uppercase letter-spacing 0.02857em — this is MUI default, **do not change**
- **Never combine `h1`–`h3` in app UI** — those are display-only

---

## 3. Buttons

### Contained (Primary Action)
```
variant="contained" color="primary"
```
- Background: `primary.main` · Text: `primary.contrastText` · shadow-2 at rest
- Hover: `primary.dark` bg + shadow-4
- Active: shadow-8
- Disabled: `action.disabledBackground` bg + `action.disabled` text

### Outlined (Secondary Action)
```
variant="outlined" color="primary"
```
- Border: `1px solid primary.main / 0.5` · Text: `primary.main`
- Hover: `action.hover` bg tint

### Text (Tertiary / Ghost)
```
variant="text" color="primary"
```
- No border, no background at rest
- Hover: `primary.main / 0.04` bg

### Sizes
| Prop     | Height | Padding    | Font  |
|----------|--------|------------|-------|
| `small`  | 30px   | `4px 10px` | 13px  |
| `medium` | 36px   | `6px 16px` | 14px  |
| `large`  | 42px   | `8px 22px` | 15px  |

- **Loading state:** use `CircularProgress` size 16–20 inside Button
- **Icon buttons:** `IconButton` — 40px touch target, ripple effect required
- **FAB:** `Fab` component — 56px, `extended` variant for labeled FAB
- **Ripple:** **never disable** — it is a core Material interaction affordance

---

## 4. Inputs & Forms — MUI TextField

### Variants
| Variant   | When to use                            |
|-----------|----------------------------------------|
| `outlined`| Default for most forms                 |
| `filled`  | Dense forms inside cards/table filters |
| `standard`| Deprecated for new enterprise UI       |

### Rules
- Default to `variant="outlined"` · `size="small"` for enterprise density
- `fullWidth` on all fields within form grids
- Always provide `label` prop — never rely on placeholder alone
- `helperText` for validation messages and hints
- `error` prop + `helperText` for field-level errors (not toast)
- **Select:** always use `TextField select` not bare `Select` for forms
- **Autocomplete:** use MUI `Autocomplete` with `renderInput` — never custom dropdown
- **Date/Time:** use `@mui/x-date-pickers` — `DatePicker`, `TimePicker`, `DateTimePicker`

### Sizing
| Size    | Height | Label size | Usage           |
|---------|--------|------------|-----------------|
| `small` | 40px   | 12px       | Dense, tables   |
| `medium`| 56px   | 16px       | Standard forms  |

---

## 5. Cards — MUI Paper / Card

### MUI Card anatomy
```jsx
<Card elevation={1}>
  <CardHeader title="…" subheader="…" action={<IconButton>…</IconButton>} />
  <CardMedia component="img" height="140" image="…" />
  <CardContent> <Typography>…</Typography> </CardContent>
  <CardActions> <Button>…</Button> </CardActions>
</Card>
```

| Variant    | Elevation | Use                                 |
|------------|-----------|-------------------------------------|
| Rest       | 1         | Default list cards                  |
| Raised     | 4         | Featured / selected cards           |
| Flat       | 0 + border| Tables, forms, secondary containers |
| Dialog     | 24        | Modal paper                         |

- **Card hover:** elevation 4 + `cursor: pointer` for clickable cards
- **No colored card backgrounds** — use `CardHeader` `sx` for accent strips if needed
- **Card media:** aspect-ratio 16:9 standard, 4:3 for compact
- **Action area:** use `CardActionArea` for fully-tappable cards

---

## 6. Data Grid / Tables

**Use `@mui/x-data-grid` for data-heavy tables, not bare HTML `<table>`.**

### DataGrid configuration defaults
```jsx
<DataGrid
  density="compact"           // compact | standard | comfortable
  pageSizeOptions={[25, 50, 100]}
  disableRowSelectionOnClick
  checkboxSelection={false}   // enable only for bulk-action tables
  autoHeight={false}          // always set explicit height container
/>
```

### Column rules
- `minWidth` on all columns — never let MUI default stretch columns
- `renderCell` for: status chips, action buttons, avatars, progress bars
- `valueFormatter` for: dates, currency, numbers
- Pinned columns: left pin = selection + ID · right pin = actions

### Row height
| Density       | Row height |
|---------------|------------|
| `compact`     | 36px       |
| `standard`    | 52px       |
| `comfortable` | 64px       |

- Default to `compact` for enterprise tools
- Use `comfortable` only for media-heavy rows

---

## 7. Navigation

### AppBar
```jsx
<AppBar position="fixed" elevation={0} sx={{ borderBottom: '1px solid', borderColor: 'divider' }}>
  <Toolbar>…</Toolbar>
</AppBar>
```
- `elevation={0}` + border-bottom — cleaner than shadow in enterprise
- `position="fixed"` always — sticky creates layout issues
- Toolbar height: 64px desktop · 56px tablet · 48px mobile
- Color: `primary` for branded top bars · `default` (`paper` bg) for neutral

### Drawer — Persistent Sidebar
```jsx
<Drawer variant="permanent" anchor="left" sx={{ width: 240 }}>
  <List dense>
    <ListItemButton selected={active}>
      <ListItemIcon><Icon /></ListItemIcon>
      <ListItemText primary="Label" />
    </ListItemButton>
  </List>
</Drawer>
```
- Width: 240px standard · 72px mini variant (icon-only)
- `dense` on List for enterprise
- `selected` state applies `action.selected` bg + primary text/icon color
- Section dividers: `<ListSubheader>` components, not manual `<Divider>`
- Bottom items: use `position: absolute; bottom: 0` pattern for settings/user

### Bottom Navigation (Mobile)
```jsx
<BottomNavigation showLabels value={value}>
  <BottomNavigationAction label="…" icon={<Icon />} />
</BottomNavigation>
```
- Max 5 tabs · `showLabels` always true (MUI hides labels > 3 by default — override)

### Tabs (in-page)
```jsx
<Tabs value={tab} onChange={…} indicatorColor="primary" textColor="primary">
  <Tab label="…" />
</Tabs>
```
- Always pair with `Divider` below or border-bottom
- Scrollable tabs: `variant="scrollable" scrollButtons="auto"`
- **Never use more than 7 tabs**

---

## 8. Dialogs / Modals

```jsx
<Dialog open={open} onClose={handleClose} maxWidth="sm" fullWidth>
  <DialogTitle>Title</DialogTitle>
  <DialogContent>…</DialogContent>
  <DialogActions>
    <Button onClick={handleClose}>Cancel</Button>
    <Button variant="contained">Confirm</Button>
  </DialogActions>
</Dialog>
```

| `maxWidth` | Width  | Use                            |
|------------|--------|--------------------------------|
| `xs`       | 444px  | Confirm dialogs                |
| `sm`       | 600px  | Standard forms                 |
| `md`       | 900px  | Complex forms, data views      |
| `lg`       | 1200px | Code editors, comparisons      |
| `xl`       | 1536px | Full-screen workflows          |

- **`fullScreen` on mobile** (`useMediaQuery(theme.breakpoints.down('sm'))`)
- `DialogTitle` includes close `IconButton` top-right for all non-confirmation dialogs
- `DialogContent` gets `dividers` prop when content is scrollable

---

## 9. Feedback & Status

### Snackbar + Alert (Toast equivalent)
```jsx
<Snackbar anchorOrigin={{ vertical: 'bottom', horizontal: 'right' }} autoHideDuration={4000}>
  <Alert severity="success" variant="filled" onClose={…}>Message</Alert>
</Snackbar>
```
- `anchorOrigin`: `bottom-right` desktop · `bottom-center` mobile
- `variant="filled"` for highest visibility · `variant="outlined"` for passive info
- Never stack more than 3 snackbars

### Alert (Inline)
```jsx
<Alert severity="error" icon={<ErrorIcon />}>{message}</Alert>
```
- Use inside forms for field group errors
- Use for page-level warnings (full-width above content)
- `action` prop for dismiss or action button within alert

### Chips — Status Badges
```jsx
<Chip label="Active" color="success" size="small" variant="outlined" />
```
- `size="small"` in tables · `size="medium"` standalone
- `variant="outlined"` for status · `variant="filled"` for selectable tags
- `color`: use semantic colors — `success` / `warning` / `error` / `info` / `default`

### LinearProgress / CircularProgress
- `LinearProgress` for page/section loading (top of container)
- `CircularProgress` size 20–24 for inline button loading
- `CircularProgress` size 40–48 for card/panel loading states

---

## 10. Icons

- **Library:** `@mui/icons-material` — always prefer over Lucide for MUI projects
- **Size:** `fontSize="small"` (20px) inline · `fontSize="medium"` (24px, default) · `fontSize="large"` (35px)
- **Never mix icon libraries** within one project
- **SvgIcon** for custom icons — maintain consistent viewBox="0 0 24 24"
- Color: inherits from parent `color` prop; use `color="action"` for muted icons

---

## 11. Spacing — MUI 8px Grid

| Spacing value | Pixels | Tailwind approx |
|---------------|--------|-----------------|
| 0.5           | 4px    | gap-1           |
| 1             | 8px    | gap-2           |
| 1.5           | 12px   | gap-3           |
| 2             | 16px   | gap-4           |
| 3             | 24px   | gap-6           |
| 4             | 32px   | gap-8           |
| 5             | 40px   | gap-10          |
| 6             | 48px   | gap-12          |

All `sx={{ m: N, p: N, gap: N }}` values reference this scale.

---

## 12. Forbidden Patterns ✗

- ✗ **Never disable ripple** — it's a Material core interaction signal
- ✗ Never use `variant="standard"` TextField in new enterprise UI
- ✗ Never use bare HTML `<table>` — use `@mui/x-data-grid` or MUI Table components
- ✗ Never hardcode colors — always reference theme tokens via `theme.palette.*` or `sx` color prop
- ✗ Never use `!important` in `sx` styles — restructure the override instead
- ✗ Never create custom dropdown/select — use MUI `Select` or `Autocomplete`
- ✗ Never use `position: fixed` for non-AppBar/Drawer/FAB elements
- ✗ Never stack more than 2 elevation levels in a single card hierarchy
- ✗ Never use `Box` component for semantic elements — use `Typography`, `Stack`, `Paper`
- ✗ No custom color outside the MUI palette — always add to `theme.palette.custom.*`
- ✗ No `z-index` values outside the MUI z-index scale (`--mui-zIndex-*`)
