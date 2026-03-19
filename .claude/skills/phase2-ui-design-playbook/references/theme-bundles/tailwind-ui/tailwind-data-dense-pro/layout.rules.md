# Tailwind UI — Data Dense Pro Layout Rules

## Shell Structure
220px dark navy sidebar (persistent in both modes). 48px dense toolbar. Full-width content.

```
┌─────────────────────────────────────────────────────┐
│  Toolbar  h-12  bg-white  border-b                  │
├─────────────────┬───────────────────────────────────┤
│  Sidebar        │  Main Content                     │
│  w-[220px]      │  flex-1  overflow-y-auto          │
│  bg-[#1E2636]   │  p-4  (no max-width)              │
│  ALWAYS DARK    │  12-col grid layout               │
│  sticky top-12  │                                   │
└─────────────────┴───────────────────────────────────┘
```

## Outer Shell
```html
<div class="flex h-screen overflow-hidden bg-[#f5f6f8] dark:bg-[#111820]">

  <!-- Sidebar — always dark navy, no dark: variant -->
  <aside class="hidden lg:flex lg:flex-col w-[220px] flex-shrink-0
                bg-[#1E2636] sticky top-0 h-screen overflow-y-auto
                border-r border-[#151d2b]">
  </aside>

  <div class="flex flex-col flex-1 overflow-hidden">
    <!-- Toolbar -->
    <header class="toolbar-dense flex items-center px-4 bg-white dark:bg-[#1a2233]
                   border-b border-gray-200 dark:border-gray-700
                   sticky top-0 z-[200] flex-shrink-0">
    </header>

    <!-- Content -->
    <main class="flex-1 overflow-y-auto p-4">
      <!-- full width — no max-w container -->
    </main>
  </div>
</div>
```

## Toolbar
- Height: `h-12` = 48px (`toolbar-dense` utility)
- Left: logo + app name (`text-[13px] font-semibold text-gray-800 dark:text-gray-100`)
- Right: search `input`, notification icon, user avatar — all `text-xs` / `size-sm`

## Sidebar
- Width: `w-[220px]` — LOCKED
- Background: `bg-[#1E2636]` — no dark: modifier. LOCKED.
- Text: `text-[#c8d0e0]` inactive. `text-white` active.

### Sidebar Nav Items
```html
<!-- Inactive -->
<a class="flex items-center gap-2.5 rounded px-3 py-1.5 text-[13px] font-medium
          text-[#c8d0e0] hover:bg-white/[0.06] transition-colors duration-75">
  Reports
</a>

<!-- Active -->
<a class="flex items-center gap-2.5 rounded px-3 py-1.5 text-[13px] font-medium
          bg-brand-500 text-white">
  Dashboard
</a>
```

## Table Page Pattern (primary layout)
```html
<div class="flex flex-col gap-3">
  <!-- Table toolbar -->
  <div class="flex items-center justify-between">
    <div class="flex items-center gap-2">
      <!-- filters -->
    </div>
    <div class="flex items-center gap-2">
      <!-- actions -->
    </div>
  </div>

  <!-- Table container -->
  <div class="overflow-x-auto rounded border border-gray-200 dark:border-gray-700
              bg-white dark:bg-[#1a2233]">
    <table class="w-full text-[13px]">
      <!-- ... -->
    </table>
  </div>

  <!-- Pagination -->
  <div class="flex items-center justify-between text-xs text-gray-500">
    <span>Showing 1–25 of 1,204</span>
    <!-- pagination controls -->
  </div>
</div>
```

## 12-Column Grid (for dashboard pages)
```html
<div class="grid grid-cols-12 gap-4">
  <div class="col-span-12 lg:col-span-8"><!-- main --></div>
  <div class="col-span-12 lg:col-span-4"><!-- sidebar panel --></div>
</div>
```

## Cards / Stat Panels
```html
<div class="rounded bg-white shadow-sm p-4 dark:bg-[#1a2233]">
  <p class="text-xs text-gray-500 uppercase tracking-wider">Total Revenue</p>
  <p class="mt-1 text-2xl font-semibold text-gray-900 dark:text-white">$48,295</p>
</div>
```

## Modals
```html
<dialog class="rounded-md bg-white dark:bg-[#1a2233] shadow-xl
               w-full max-w-2xl p-5 backdrop:bg-black/50">
  <h2 class="text-sm font-semibold text-gray-900 dark:text-white mb-4">Edit Record</h2>
  <!-- content -->
</dialog>
```

## Mobile Sidebar → Drawer
- Sidebar hidden below `lg`. On mobile: off-canvas with `fixed inset-y-0 left-0 z-[100] w-[220px] bg-[#1E2636]`
- Same background as desktop sidebar — LOCKED.

## Z-Index
| Layer   | Value      |
|---------|------------|
| Sidebar | `z-[100]`  |
| Header  | `z-[200]`  |
| Overlay | `z-[300]`  |
| Modal   | `z-[400]`  |
| Toast   | `z-[500]`  |
| Tooltip | `z-[600]`  |
