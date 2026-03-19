# Tailwind UI — Dark Ops Layout Rules

## Shell Structure
200px deepest-black sidebar. 44px header. 22px status bar pinned to bottom.
Desktop only. No responsive breakpoints below `md`.

```
┌─────────────────────────────────────────────────┐
│  Header  h-11  bg-[#161616]  border-b-[#333]    │
├────────────┬────────────────────────────────────┤
│  Sidebar   │  Main Content                      │
│  w-[200px] │  flex-1  overflow-y-auto           │
│  bg-[#0a0a0a] │  p-4  pb-[22px]               │
│  LOCKED    │  full width                        │
├────────────┴────────────────────────────────────┤
│  Status Bar  h-[22px]  bg-[#050505]  fixed      │
└─────────────────────────────────────────────────┘
```

## Outer Shell
```html
<!-- Add 'dark scanlines' to html for full effect -->
<html class="dark">
<body class="bg-[#0f0f0f] font-mono text-[#e8e8e8] overflow-hidden">

<div class="flex h-screen overflow-hidden">

  <!-- Sidebar — deepest black, LOCKED -->
  <aside class="w-[200px] flex-shrink-0 bg-[#0a0a0a]
                border-r border-[#1a1a1a]
                flex flex-col overflow-y-auto
                fixed top-[44px] bottom-[22px] left-0 z-[100]">
  </aside>

  <!-- Main area -->
  <div class="flex flex-col flex-1 ml-[200px]">

    <!-- Header -->
    <header class="h-[44px] flex items-center justify-between px-4
                   bg-[#161616] border-b border-[#333333]
                   fixed top-0 left-[200px] right-0 z-[200]">
    </header>

    <!-- Page content -->
    <main class="flex-1 overflow-y-auto mt-[44px] mb-[22px] p-4
                 bg-[#0f0f0f]">
    </main>
  </div>

  <!-- Status Bar — fixed at bottom, always visible -->
  <div class="fixed bottom-0 left-0 right-0 h-[22px] z-[700]
              bg-[#050505] border-t border-[#1a1a1a]
              flex items-center px-3 gap-4">
    <span class="font-mono text-[11px] text-[#00ffff]">[SYSTEM] STATUS: NOMINAL</span>
    <span class="text-[#333333]">|</span>
    <span class="font-mono text-[11px] text-[#666666]">USER: OPERATOR</span>
    <span class="ml-auto font-mono text-[11px] text-[#666666]" id="clock"></span>
  </div>
</div>
```

## Header
- Height: `h-[44px]` — LOCKED
- Background: `bg-[#161616]`
- Border: `border-b border-[#333333]`
- Fixed, above sidebar
- Left: `[APP_NAME]` — `font-mono text-[13px] font-semibold uppercase tracking-wider text-[#00ffff]`
- Right: `[USER: ADMIN]` + `[LOGOUT]` button

## Sidebar
- Width: `w-[200px]` — LOCKED. Narrowest in suite.
- Background: `bg-[#0a0a0a]` — LOCKED.
- Fixed: `top-[44px]` to `bottom-[22px]`

### Sidebar Nav Items
```html
<!-- Inactive -->
<a class="flex items-center gap-2 px-3 py-1.5 rounded-[2px]
          font-mono text-[13px] text-[#c8d0e0] uppercase tracking-wide
          hover:bg-[#00ffff]/[0.04] hover:text-[#00ffff]
          transition-colors duration-75">
  [REPORTS]
</a>

<!-- Active — cyan left accent bar -->
<a class="flex items-center gap-2 px-3 py-1.5 rounded-[2px]
          font-mono text-[13px] text-[#00ffff] uppercase tracking-wide
          border-l-2 border-[#00ffff] bg-[#00ffff]/[0.04]">
  [DASHBOARD]
</a>
```

## Cards / Panels
```html
<div class="rounded-[2px] bg-[#161616] border border-[#333333] p-4">
  <div class="border-b border-[#333333] pb-2 mb-4">
    <h3 class="font-mono text-xs uppercase tracking-wider text-[#00ffff]">
      [PANEL TITLE]
    </h3>
  </div>
  <!-- content -->
</div>
```
- Hover on interactive panels: add `hover:border-[#00ffff] hover:shadow-[var(--do-glow-cyan)]`

## Modals
```html
<dialog class="rounded-[2px] bg-[#161616]
               border border-[#00ffff] shadow-[var(--do-glow-cyan)]
               w-full max-w-2xl p-5
               backdrop:bg-black/80">
  <div class="font-mono text-[13px] uppercase tracking-wide text-[#00ffff] mb-4">
    [MODAL TITLE]
  </div>
  <!-- content -->
  <div class="flex justify-end gap-2 mt-4">
    <button class="... ">[CANCEL]</button>
    <button class="... ">[CONFIRM]</button>
  </div>
</dialog>
```

## Z-Index
| Layer      | Value       |
|------------|-------------|
| Sidebar    | `z-[100]`   |
| Header     | `z-[200]`   |
| Overlay    | `z-[300]`   |
| Modal      | `z-[400]`   |
| Toast      | `z-[500]`   |
| Tooltip    | `z-[600]`   |
| Status Bar | `z-[700]`   |

## Desktop-Only Enforcement
```html
<!-- React implementation -->
<div class="md:hidden fixed inset-0 z-[99999] bg-[#0f0f0f] 
            flex items-center justify-center">
  <span class="font-mono text-[#00ffff] text-base uppercase tracking-[0.2em]">
    DESKTOP REQUIRED
  </span>
</div>
```
