# Tailwind UI — Calm SaaS Layout Rules

## Shell Structure
```
┌─────────────────────────────────────────────────┐
│  Navbar  h-16  bg-white shadow-brand-sm         │
├──────────────┬──────────────────────────────────┤
│  Sidebar     │  Main                            │
│  w-60        │  flex-1 overflow-y-auto          │
│  bg-white    │  pt-8 px-6                       │
│  sticky      │  max-w-6xl mx-auto               │
│  top-16      │                                  │
└──────────────┴──────────────────────────────────┘
```

## Outer Shell
```html
<div class="flex h-screen overflow-hidden bg-[#f7f8fc] dark:bg-[#181c2e]">
  <!-- Sidebar -->
  <aside class="hidden lg:flex lg:flex-col w-60 flex-shrink-0
                bg-white dark:bg-[#1e2240]
                border-r border-[var(--color-divider)]
                sticky top-0 h-screen overflow-y-auto">
    <!-- nav content -->
  </aside>

  <!-- Main area -->
  <div class="flex flex-col flex-1 overflow-hidden">
    <!-- Header -->
    <header class="h-16 flex items-center px-6 bg-white dark:bg-[#232847]
                   border-b border-[var(--color-divider)] shadow-brand-sm
                   sticky top-0 z-[200]">
    </header>

    <!-- Page content -->
    <main class="flex-1 overflow-y-auto pt-8 pb-12 px-6">
      <div class="max-w-6xl mx-auto">
        <!-- page -->
      </div>
    </main>
  </div>
</div>
```

## Header
- Height: `h-16` (64px)
- Background: `bg-white dark:bg-[#232847]`
- Border: `border-b border-[var(--color-divider)]`
- Shadow: `shadow-brand-sm`
- Sticky: `sticky top-0 z-[200]`
- Logo left, user avatar + actions right: `flex items-center justify-between`

## Sidebar
- Width: `w-60` (240px)
- Background: `bg-white dark:bg-[#1e2240]`
- Border: `border-r border-[var(--color-divider)]`
- Hidden below lg: `hidden lg:flex lg:flex-col`
- On mobile/tablet: slides in as `<dialog>` or off-canvas panel with `fixed inset-y-0 left-0 z-[100] w-60`

### Sidebar Nav Items
```html
<!-- Inactive -->
<a class="flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium
          text-gray-700 hover:bg-brand-50 hover:text-brand-700
          dark:text-gray-300 dark:hover:bg-brand-900/20 dark:hover:text-brand-300
          transition-colors duration-150">
  Home
</a>

<!-- Active -->
<a class="flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium
          bg-brand-50 text-brand-700
          dark:bg-brand-900/20 dark:text-brand-300">
  Dashboard
</a>
```

## Page Header Pattern
```html
<div class="mb-8">
  <h1 class="text-2xl font-heading font-bold text-gray-900 dark:text-white">Page Title</h1>
  <p class="mt-1 text-sm text-gray-500">Subtitle or description.</p>
</div>
```

## Card Grid
```html
<div class="grid grid-cols-1 gap-6 md:grid-cols-2 xl:grid-cols-3">
  <div class="rounded-2xl bg-white shadow-card p-6 dark:bg-[#232847]">
    <!-- card -->
  </div>
</div>
```

## Sections
- Between major sections: `mb-10` (40px)
- Between subsections: `mb-6` (24px)
- Card minimum padding: `p-6` (24px)

## Responsive Sidebar → Drawer (Mobile)
```html
<!-- Trigger -->
<button class="lg:hidden ..." @click="sidebarOpen = true">☰</button>

<!-- Overlay -->
<div class="fixed inset-0 z-[100] bg-black/40 lg:hidden"
     x-show="sidebarOpen" @click="sidebarOpen = false"></div>

<!-- Off-canvas sidebar -->
<aside class="fixed inset-y-0 left-0 z-[100] w-60 bg-white dark:bg-[#1e2240]
              transform transition-transform duration-300
              lg:hidden"
       :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full'">
  <!-- same nav content -->
</aside>
```

## Modal / Dialog
```html
<dialog class="rounded-[20px] bg-white dark:bg-[#232847] shadow-brand-lg
               w-full max-w-lg p-6 backdrop:bg-black/50">
  <!-- content -->
</dialog>
```
- Or use Headless UI `<Dialog>` component for React.
- `max-w-lg` default for data-entry. `max-w-2xl` for complex forms.

## Z-Index Scale (Tailwind arbitrary values)
| Layer   | Class          |
|---------|----------------|
| Sidebar | `z-[100]`      |
| Header  | `z-[200]`      |
| Overlay | `z-[300]`      |
| Modal   | `z-[400]`      |
| Toast   | `z-[500]`      |
| Tooltip | `z-[600]`      |

Define these in `tailwind.config.js` `extend.zIndex` to use without arbitrary values.
