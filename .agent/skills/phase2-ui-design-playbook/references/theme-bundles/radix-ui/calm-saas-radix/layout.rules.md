# Calm SaaS (Radix UI) — Layout Rules

> **Status:** LOCKED  
> **Version:** 1.0  
> **Difference from shadcn variant:** Layout is identical in structure. Key differences are token references (Radix Colors), component markup (Radix Primitives), and the addition of Radix-specific layout utilities like `ScrollArea`.

---

## 1. Layout Philosophy

Identical to Calm SaaS (shadcn variant):

- **One primary action per screen.**
- **Left-to-right reading flow.** Navigation → context → content → action.
- **Consistent vertical rhythm** on multiples of 8px.
- **No full-bleed content areas** except data tables.

The Radix variant adds one rule:
- **Layout regions that scroll must use `@radix-ui/react-scroll-area`** instead of native overflow scroll. This gives consistent cross-browser scrollbars that match the design token system.

---

## 2. Page Shell

Same structure as Calm SaaS (shadcn). Token references updated:

```
┌─────────────────────────────────────────────────┐
│  Topbar (64px)  OR  Sidebar (240px)              │
│  bg: var(--color-surface)                        │
│  border: var(--color-border)                     │
├─────────────────────────────────────────────────┤
│  Page Header (min 56px)                          │
│  bg: var(--color-background)                     │
│  border-bottom: var(--color-border)              │
├─────────────────────────────────────────────────┤
│  Content Area (scrollable, px-6 py-6)            │
│  bg: var(--color-background)                     │
└─────────────────────────────────────────────────┘
```

### Topbar (navStyle: topbar)
```jsx
<NavigationMenu.Root className="...">
  <NavigationMenu.List>
    {/* nav items */}
  </NavigationMenu.List>
</NavigationMenu.Root>
```

- Height: 64px
- Background: `var(--color-surface)`
- Border-bottom: `1px solid var(--color-border)`

### Sidebar (navStyle: sidebar)
```jsx
<ScrollArea.Root style={{ height: '100vh' }}>
  <ScrollArea.Viewport>
    <nav>
      {/* section headers + nav items */}
    </nav>
  </ScrollArea.Viewport>
  <ScrollArea.Scrollbar orientation="vertical" />
</ScrollArea.Root>
```

- Width: 240px
- Background: `var(--color-background-subtle)`
- Border-right: `1px solid var(--color-border)`

---

## 3. Content Grid

Identical to Calm SaaS (shadcn):

| Breakpoint | Max width | Padding | Grid |
|---|---|---|---|
| Desktop (≥1024px) | 1280px | `px-6 py-6` | 12-col, `gap-6` |
| Tablet (768–1023px) | — | `px-4 py-4` | 6-col, `gap-4` |
| Mobile (<768px) | — | `px-4 py-4` | 1-col |

---

## 4. Standard Layout Patterns

Same four patterns as Calm SaaS (shadcn). Radix markup notes added:

### Dashboard

```jsx
// KPI cards
<div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
  {kpis.map(kpi => <KpiCard key={kpi.id} {...kpi} />)}
</div>

// Chart + Widget row
<div className="grid grid-cols-12 gap-6 mt-6">
  <div className="col-span-8"><Chart /></div>
  <div className="col-span-4"><Widget /></div>
</div>

// Table (with Radix ScrollArea for horizontal scroll)
<ScrollArea.Root className="mt-6">
  <ScrollArea.Viewport><table>...</table></ScrollArea.Viewport>
  <ScrollArea.Scrollbar orientation="horizontal" />
</ScrollArea.Root>
```

### Settings

```jsx
<div className="grid grid-cols-12 gap-6">
  <aside className="col-span-3">
    <nav>
      {/* settings nav — Radix NavigationMenu or plain <a> */}
      {sections.map(s => (
        <a key={s.id} aria-current={active === s.id ? 'page' : undefined}>
          {s.label}
        </a>
      ))}
    </nav>
  </aside>
  <main className="col-span-9">
    {/* settings content */}
  </main>
</div>
```

### Form / Detail

```jsx
// Standalone form
<div className="max-w-[640px] mx-auto">
  <form>...</form>
</div>

// Side-by-side
<div className="grid grid-cols-12 gap-6">
  <section className="col-span-8"><form>...</form></section>
  <aside className="col-span-4"><HelpPanel /></aside>
</div>
```

### Master-Detail

```jsx
<div className="grid grid-cols-12 gap-0">
  <section className="col-span-4 border-r" style={{ borderColor: 'var(--color-border)' }}>
    <ScrollArea.Root style={{ height: 'calc(100vh - 64px)' }}>
      <ScrollArea.Viewport><List /></ScrollArea.Viewport>
      <ScrollArea.Scrollbar orientation="vertical" />
    </ScrollArea.Root>
  </section>
  <section className="col-span-8">
    <ScrollArea.Root style={{ height: 'calc(100vh - 64px)' }}>
      <ScrollArea.Viewport className="px-6 py-5"><Detail /></ScrollArea.Viewport>
      <ScrollArea.Scrollbar orientation="vertical" />
    </ScrollArea.Root>
  </section>
</div>
```

---

## 5. Page Header

```jsx
<header style={{ borderBottom: '1px solid var(--color-border)' }} className="px-6 py-4 flex items-center justify-between">
  <div>
    <nav aria-label="breadcrumb" className="text-sm" style={{ color: 'var(--color-text-secondary)' }}>
      <ol>...</ol>
    </nav>
    <h1 className="text-2xl font-semibold mt-0.5">{title}</h1>
  </div>
  <Button variant="primary">{ctaLabel}</Button>
</header>
```

Same sizing as Calm SaaS (shadcn): 72px with subtitle, 56px without.

---

## 6. Modal / Dialog Sizing (Radix Dialog)

```jsx
<Dialog.Root>
  <Dialog.Portal>
    <Dialog.Overlay className="fixed inset-0 bg-black/40" />
    <Dialog.Content
      style={{
        borderRadius: 'var(--radius-lg)',
        background: 'var(--color-surface)',
        boxShadow: 'var(--shadow-4)',
      }}
      className="fixed top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-full max-w-[560px] p-6"
    >
      <Dialog.Title />
      <Dialog.Description />
      {/* content */}
      <Dialog.Close />
    </Dialog.Content>
  </Dialog.Portal>
</Dialog.Root>
```

| Size | Width |
|---|---|
| `sm` | 400px |
| `md` | 560px |
| `lg` | 720px |

---

## 7. Section Spacing

Identical to Calm SaaS (shadcn):

| Between | Gap |
|---|---|
| Page header → first section | `mb-6` (24px) |
| Section → section | `space-y-8` (32px) |
| Card rows | `gap-6` (24px) |
| Within a card | `space-y-4` (16px) |
| Form field rows | `space-y-4` (16px) |
| Inline elements | `gap-2` (8px) |

---

## 8. Scrollable Regions

**Rule:** Any region with overflow scroll that is visible to the user must use `ScrollArea`:

```jsx
import * as ScrollArea from '@radix-ui/react-scroll-area';

<ScrollArea.Root className="h-[400px] overflow-hidden">
  <ScrollArea.Viewport className="h-full w-full">
    {children}
  </ScrollArea.Viewport>
  <ScrollArea.Scrollbar
    orientation="vertical"
    className="flex select-none touch-none p-0.5 w-2.5"
    style={{ background: 'var(--color-background-subtle)' }}
  >
    <ScrollArea.Thumb
      className="flex-1 rounded-full"
      style={{ background: 'var(--color-border-hover)' }}
    />
  </ScrollArea.Scrollbar>
</ScrollArea.Root>
```

Exceptions: full-page scroll (body scroll) uses native browser scroll — do NOT wrap the entire page in ScrollArea.

---

## 9. Empty States

Same as Calm SaaS (shadcn). Token update:

```css
icon: color: var(--color-text-disabled)
title: color: var(--color-text)
description: color: var(--color-text-secondary)
```

---

## 10. Loading States

Same as Calm SaaS (shadcn). Token update:

```css
skeleton: background: var(--color-background-subtle); animation: pulse;
```

---

## 11. Responsive Breakpoints

Same as Calm SaaS (shadcn) — Tailwind defaults.

---

*End of layout rules.*
