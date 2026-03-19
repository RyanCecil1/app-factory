# Tailwind UI — PWA Layout Rules

## Three-Shell Pattern (Tailwind breakpoints)
- `base` → mobile (< 768px): Bottom navigation
- `md` → tablet (768px–1023px): Drawer sidebar  
- `lg` → desktop (1024px+): Persistent sidebar

## Shell 1 — Mobile
```html
<div class="flex flex-col h-screen overflow-hidden bg-[#f8f9fb] dark:bg-[#121826]">

  <!-- Header -->
  <header class="flex-shrink-0 flex items-center justify-between
                 h-[56px] px-4 pt-safe
                 bg-white dark:bg-[#1c2436]
                 border-b border-gray-200 dark:border-gray-700
                 sticky top-0 z-[200]">
    <button class="tap-target flex items-center justify-center rounded-lg
                   text-gray-600 dark:text-gray-300 hover:bg-gray-100 dark:hover:bg-gray-800"
            aria-label="Menu">
      <!-- hamburger icon -->
    </button>
    <span class="font-semibold text-gray-900 dark:text-white">App Name</span>
    <button class="tap-target flex items-center justify-center rounded-lg">
      <!-- avatar -->
    </button>
  </header>

  <!-- Main content — padded for bottom nav -->
  <main class="flex-1 overflow-y-auto pull-scroll
               pb-[calc(var(--bottom-nav-height)+var(--safe-bottom))]">
    <div class="p-4"><!-- page content --></div>
  </main>

  <!-- FAB -->
  <button class="fixed right-4 bottom-fab z-[250]
                 w-14 h-14 rounded-full bg-brand-500 text-white shadow-lg
                 flex items-center justify-center hover:bg-brand-600
                 lg:hidden">+</button>

  <!-- Bottom Navigation -->
  <nav class="flex-shrink-0 fixed bottom-0 left-0 right-0
              h-bottom-nav pt-2 pb-safe
              bg-white dark:bg-[#1c2436]
              border-t border-gray-200 dark:border-gray-700
              flex items-start justify-around
              z-[100] lg:hidden">
    <!-- 4 tabs -->
    <a class="tap-target flex flex-col items-center gap-1 px-3
              text-gray-500 dark:text-gray-400 text-xs font-medium">
      <!-- icon + label -->
    </a>
  </nav>
</div>
```

## Shell 2 — Tablet (md, Drawer)
```html
<!-- Off-canvas drawer -->
<div class="fixed inset-0 z-[100] md:hidden" x-show="open">
  <div class="fixed inset-0 bg-black/40" @click="open=false"></div>
  <aside class="fixed inset-y-0 left-0 w-60 bg-white dark:bg-[#1c2436]
                border-r border-gray-200 dark:border-gray-700
                overflow-y-auto transform transition-transform duration-300"
         :class="open ? 'translate-x-0' : '-translate-x-full'">
    <!-- nav -->
  </aside>
</div>
```

## Shell 3 — Desktop (lg+, Persistent Sidebar)
```html
<div class="flex h-screen overflow-hidden">
  <!-- Persistent sidebar -->
  <aside class="hidden lg:flex lg:flex-col w-64 flex-shrink-0
                bg-white dark:bg-[#1c2436]
                border-r border-gray-200 dark:border-gray-700
                sticky top-0 h-screen overflow-y-auto">
    <!-- nav -->
  </aside>

  <div class="flex flex-col flex-1 overflow-hidden">
    <header class="h-[56px] flex items-center px-6
                   bg-white dark:bg-[#1c2436]
                   border-b border-gray-200 dark:border-gray-700
                   sticky top-0 z-[200]">
    </header>
    <main class="flex-1 overflow-y-auto pt-6 pb-12 px-6">
      <!-- content -->
    </main>
  </div>
</div>
```

## Sidebar Nav Items (All Shells)
```html
<!-- Inactive -->
<a class="tap-target flex items-center gap-3 rounded-lg px-3 font-medium text-sm
          text-gray-700 hover:bg-gray-100 dark:text-gray-300 dark:hover:bg-gray-800
          transition-colors duration-150">
  <!-- icon + label -->
</a>

<!-- Active -->
<a class="tap-target flex items-center gap-3 rounded-lg px-3 font-medium text-sm
          bg-brand-50 text-brand-700 dark:bg-brand-900/20 dark:text-brand-300">
  <!-- icon + label -->
</a>
```

## Mobile Card List
```html
<div class="divide-y divide-gray-100 dark:divide-gray-800">
  <a class="flex items-center gap-4 px-4 py-3 tap-target
            bg-white dark:bg-[#1c2436]
            hover:bg-gray-50 dark:hover:bg-gray-800
            transition-colors duration-100">
    <!-- card content -->
    <svg class="ml-auto h-4 w-4 text-gray-400"><!-- chevron --></svg>
  </a>
</div>
```

## Desktop Table
```html
<div class="hidden lg:block overflow-x-auto rounded-lg border
            border-gray-200 dark:border-gray-700">
  <table class="w-full text-sm">
    <thead class="bg-gray-50 dark:bg-gray-800">
      <tr>
        <th class="h-11 px-4 text-left text-xs font-semibold
                   text-gray-500 uppercase tracking-wider">Col</th>
      </tr>
    </thead>
    <tbody class="divide-y divide-gray-100 dark:divide-gray-800 bg-white dark:bg-[#1c2436]">
      <tr class="h-11 hover:bg-gray-50 dark:hover:bg-gray-800 transition-colors">
        <td class="px-4">value</td>
      </tr>
    </tbody>
  </table>
</div>
```

## Bottom Sheet (Mobile Forms)
```html
<div class="lg:hidden fixed inset-x-0 bottom-0 z-[400]
            sheet-radius bg-white dark:bg-[#1c2436] shadow-xl pb-safe">
  <div class="mx-auto my-3 h-1 w-12 rounded-full bg-gray-300 dark:bg-gray-600"></div>
  <div class="px-4 pb-4">
    <!-- form content -->
  </div>
</div>

<!-- Desktop: standard modal instead -->
<dialog class="hidden lg:block rounded-xl bg-white dark:bg-[#1c2436]
               w-full max-w-lg p-6 shadow-xl backdrop:bg-black/50">
  <!-- form -->
</dialog>
```

## Z-Index
| Layer      | Value      |
|------------|------------|
| Bottom nav | `z-[100]`  |
| Drawer     | `z-[100]`  |
| Header     | `z-[200]`  |
| FAB        | `z-[250]`  |
| Overlay    | `z-[300]`  |
| Sheet      | `z-[400]`  |
| Modal      | `z-[400]`  |
| Toast      | `z-[600]`  |
| Offline    | `z-[700]`  |
