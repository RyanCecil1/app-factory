# Theme Selection Guide

> The agent reads this during Step 1B to present framework and theme choices.
> The user picks one combination. The agent then loads the selected bundle files for all subsequent steps.

---

## Available Frameworks

| Framework       | Directory                    | Best for                                                  |
| --------------- | ---------------------------- | --------------------------------------------------------- |
| **ShadCN/ui**   | `theme-bundles/shadcn/`      | Next.js / React — modern, composable, Tailwind-based      |
| **Material UI** | `theme-bundles/material-ui/` | React — enterprise, mature ecosystem, built-in components |
| **Radix UI**    | `theme-bundles/radix-ui/`    | React — accessible primitives, headless + styled          |
| **Tailwind UI** | `theme-bundles/tailwind-ui/` | Any framework — utility-first, HTML-driven                |
| **Chakra UI**   | `theme-bundles/chakra/`      | React — accessible, themeable, component library          |

---

## Available Themes

| Theme                | Directory suffix                                              | Best for                                                    |
| -------------------- | ------------------------------------------------------------- | ----------------------------------------------------------- |
| **Data Dense Pro**   | `data-dense` / `data-dense-pro` / `mui-data-dense-pro` / etc. | Data-heavy SaaS, admin panels, dashboards, enterprise tools |
| **Calm SaaS**        | `calm-saas` / `mui-calm-saas` / `calm-saas-radix` / etc.      | Consumer-facing SaaS, content tools, portfolios             |
| **Dark Ops**         | `dark-ops` / `mui-dark-ops` / etc.                            | Developer tools, monitoring dashboards, technical products  |
| **PWA / Enterprise** | `pwa` / `mui-pwa` / `pwa-enterprise` / etc.                   | Progressive web apps, mobile-first, offline-capable         |

---

## How to Present the Choice

After validating Phase 1 inputs (Step 1), present this to the user:

```
Before I design the screens, I need to know your UI preferences.

**1. UI Framework** — which component library should the app use?

  A) ShadCN/ui — modern, composable (works best with Next.js)
  B) Material UI — enterprise-grade, mature
  C) Radix UI — accessible primitives
  D) Tailwind UI — utility-first, framework-agnostic
  E) Chakra UI — accessible, themeable

**2. Theme** — which visual style fits your product?

  1) Data Dense Pro — compact, enterprise, light, data-heavy
  2) Calm SaaS — spacious, friendly, consumer-facing
  3) Dark Ops — dark, technical, developer-oriented
  4) PWA Enterprise — mobile-first, offline-ready

Reply with a letter + number (e.g. "A2" for ShadCN + Calm SaaS)
or tell me your preference in your own words.
```

---

## How to Load the Selected Bundle

1. Parse the user's choice into `framework` + `theme`
2. Navigate to `references/theme-bundles/{framework}/{theme}/`
3. Read all 4 files:
   - `theme.css` — CSS variable system
   - `bundle.rules.md` — component contract
   - `layout.rules.md` — page patterns and grid system
   - `flags.json` — configurable toggles with defaults
4. Use these files as the source of truth for all subsequent design steps

### Directory mapping

| Choice                         | Path                                                 |
| ------------------------------ | ---------------------------------------------------- |
| A1 (ShadCN + Data Dense Pro)   | `theme-bundles/shadcn/data-dense/`                   |
| A2 (ShadCN + Calm SaaS)        | `theme-bundles/shadcn/calm-saas/`                    |
| A3 (ShadCN + Dark Ops)         | `theme-bundles/shadcn/dark-ops/`                     |
| A4 (ShadCN + PWA)              | `theme-bundles/shadcn/pwa/`                          |
| B1 (MUI + Data Dense Pro)      | `theme-bundles/material-ui/mui-data-dense-pro/`      |
| B2 (MUI + Calm SaaS)           | `theme-bundles/material-ui/mui-calm-saas/`           |
| B3 (MUI + Dark Ops)            | `theme-bundles/material-ui/mui-dark-ops/`            |
| B4 (MUI + PWA)                 | `theme-bundles/material-ui/mui-pwa/`                 |
| C1 (Radix + Data Dense Pro)    | `theme-bundles/radix-ui/Data-dense-pro/`             |
| C2 (Radix + Calm SaaS)         | `theme-bundles/radix-ui/calm-saas-radix/`            |
| C3 (Radix + Dark Ops)          | `theme-bundles/radix-ui/dark-ops/`                   |
| C4 (Radix + PWA)               | `theme-bundles/radix-ui/pwa-enterprise/`             |
| D1 (Tailwind + Data Dense Pro) | `theme-bundles/tailwind-ui/tailwind-data-dense-pro/` |
| D2 (Tailwind + Calm SaaS)      | `theme-bundles/tailwind-ui/tailwind-calm-saas/`      |
| D3 (Tailwind + Dark Ops)       | `theme-bundles/tailwind-ui/tailwind-dark-ops/`       |
| D4 (Tailwind + PWA)            | `theme-bundles/tailwind-ui/tailwind-pwa/`            |
| E1 (Chakra + Data Dense Pro)   | `theme-bundles/chakra/chakra-data-dense-pro/`        |
| E2 (Chakra + Calm SaaS)        | `theme-bundles/chakra/chakra-calm-saas/`             |
| E3 (Chakra + Dark Ops)         | `theme-bundles/chakra/chakra-dark-ops/`              |
| E4 (Chakra + PWA)              | `theme-bundles/chakra/chakra-pwa/`                   |

### Special case: Material UI "general"

Material UI also has a `theme-bundles/material-ui/general/` directory. This is a generic MUI setup without a specific theme persona. Use it if the user says "just Material UI, no specific theme."

---

## Defaults

If the user says "just pick for me" or doesn't have a preference:

- For data-heavy/enterprise apps → **A1** (ShadCN + Data Dense Pro)
- For consumer-facing apps → **A2** (ShadCN + Calm SaaS)
- For developer tools → **A3** (ShadCN + Dark Ops)
- For mobile-first / PWA → **A4** (ShadCN + PWA)

---

## Recording the Choice

Record the selection in `phase2_output.md` and `phase2_handoff.json`:

```json
{
  "theme_bundle": {
    "framework": "shadcn",
    "theme": "data-dense",
    "path": "references/theme-bundles/shadcn/data-dense/"
  }
}
```

This is passed to Phase 3 (architecture) and Phase 4 (build) so they know which CSS variables, component rules, and layout patterns to use when implementing.
