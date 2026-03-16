---
name: phase2-ui-design-playbook
description: "Phase 2 UI Design: reads approved Phase 1 discovery pack, asks user to choose UI framework + theme bundle, produces all design artifacts including flow diagrams in one output file. Hard gate before Phase 3."
version: "0.3.0"
risk: low
source: custom
inputs:
  - discovery_pack.json (REQUIRED — must have approved: true)
outputs:
  - phase2_output.md (single file containing ALL artifacts)
  - phase2_handoff.json (machine-readable handoff for Phase 3)
---

# Phase 2 – UI Design Playbook

Read an approved Phase 1 Discovery Pack and produce all UI design artifacts — user flows, Mermaid flow diagram, screen inventory, theme bundle, screen specs, Stitch control prompt, and handoff JSON — in one output file: `phase2_output.md`.

## Use this skill when

- Phase 1 discovery is complete and approved (`approved: true` in `discovery_pack.json`)
- Starting UI design for a new product
- Running Phase 2 before implementation/architecture (Phase 3)
- A user says "let's design the screens" or "start Phase 2"

## Do not use this skill when

- Phase 1 is not complete or not approved
- You are in Phase 3 (implementation) or beyond
- The user only needs a quick UI fix, not a full design process

## Non-negotiables

1. DO NOT start unless `phase1-to-phase2-contract-validator` has already run and passed. If it has not run, run it now. If it fails, stop.
2. Every screen generated MUST map to a feature in `mvp_must_haves`.
3. DO NOT invent screens, features, flows, or transitions not present in Phase 1 output.
4. If something is unclear, add it to `open_questions`. Do not guess.
5. Output everything in ONE file: `phase2_output.md`.
6. End with approval gate: user must reply **APPROVE** or **EDITS**.

---

## Step 1 — Read Phase 1 Input

> **Prerequisite:** The `phase1-to-phase2-contract-validator` skill has already run and passed. The validated `discovery_pack.json` content is available. If you are here without validation, stop and run the validator first.

From the validated `discovery_pack.json`, extract and confirm these fields:

- `problem_statement`
- `persona`
- `mvp_must_haves` (ONLY allowed feature list — treat as law)
- `not_in_v1` (BANNED from all screens, flows, and diagrams)
- `capability_flags` (drives which modules and screens appear)
- `constraints` (platform, device, internet quality)

Print a "Phase 1 Summary Confirmed" block in this format:

```
=== PHASE 1 INPUT CONFIRMED ===
Project: [name]
Persona: [from Phase 1]
MVP Features: [numbered list from mvp_must_haves]
Banned (not_in_v1): [list]
Capabilities: [list of selected flags e.g. A, C, D]
Platform: [web/mobile/both]
Device: [phone/laptop/both]
Internet: [good/average/bad]
==============================
```

If any field is unexpectedly missing despite validation, stop and list what is missing.
Do not proceed until confirmed.

---

## Step 1B — Framework & Theme Selection

→ Read `references/theme-selection-guide.md` for the full selection flow.

After confirming Phase 1 inputs, ask the user to choose their UI framework and theme.

Present the choices:

```
Before I design the screens, I need to know your UI preferences.

**1. UI Framework** — which component library should the app use?

  A) ShadCN/ui — modern, composable (works best with Next.js)
  B) Material UI — enterprise-grade, mature
  C) Radix UI — accessible primitives
  D) Tailwind UI — utility-first, framework-agnostic
  E) Chakra UI — accessible, themeable

**2. Theme** — which visual style fits your product?

  1) Data Dense Pro — compact, enterprise, data-heavy
  2) Calm SaaS — spacious, friendly, consumer-facing
  3) Dark Ops — dark, technical, developer-oriented
  4) PWA Enterprise — mobile-first, offline-ready

Reply with a letter + number (e.g. "A2" for ShadCN + Calm SaaS)
or tell me your preference in your own words.
```

If the user says "just pick for me":

- Data-heavy/enterprise apps → A1 (ShadCN + Data Dense Pro)
- Consumer-facing apps → A2 (ShadCN + Calm SaaS)
- Developer tools → A3 (ShadCN + Dark Ops)
- Mobile-first / PWA → A4 (ShadCN + PWA)

Once the user chooses, load the 4 bundle files from `references/theme-bundles/{framework}/{theme}/`:

- `theme.css` — CSS variable system
- `bundle.rules.md` — component contract
- `layout.rules.md` — page patterns and grid system
- `flags.json` — configurable toggles

Read all 4 files. These are the source of truth for Steps 4, 5, and 6.

Record the selection:

```
=== THEME SELECTION ===
Framework: [selected framework]
Theme: [selected theme]
Bundle path: references/theme-bundles/[framework]/[theme]/
Bundle files loaded: theme.css, bundle.rules.md, layout.rules.md, flags.json
========================
```

## Do not proceed to Step 2 until a valid selection is made.

## Step 2 — Written User Flow Map

→ Read `references/flow-patterns.md` for reusable flow templates per capability flag.

Generate one flow per feature in `mvp_must_haves`.
For each capability flag that is `true`, adapt the matching flow template from `flow-patterns.md`.
Do not generate flows for anything in `not_in_v1`.

Format per flow:

```
FLOW: [Feature Name]
Entry point: [which screen the user starts from]
Steps:
  1. [user action]
  2. [system response]
  3. [next user action]
  ... (as many as needed, keep concise)
Success exit: [what the user sees when the flow completes]
Failure/edge cases:
  - [edge case 1 and what happens]
  - [edge case 2 and what happens]
  - [edge case 3 and what happens — max 3]
Screens touched: [comma-separated list of screen names used in this flow]
```

Required flows (always generate if the feature exists in Phase 1):

- Onboarding / first-time setup
- Core action (the primary thing the app does)
- Authentication (if capability_flag A is present)
- Upload flow (if capability_flag C is present)
- Search and filter (if capability_flag D is present)
- Offline fallback (if capability_flag L is present)

---

## Step 2B — Mermaid Flow Diagram

After all written flows are complete, generate ONE unified Mermaid flowchart that shows how ALL screens connect across ALL flows.

Rules for the diagram:

- Use `flowchart TD` (top-down direction).
- Every node is a screen name in square brackets e.g. `[Subject List]`.
- Every arrow label explains what triggers the transition, written in plain language e.g. `|taps subject|`.
- Decision points use curly braces e.g. `{New user?}` with Yes/No branches.
- Auth-guarded routes must be marked with a lock symbol in the label e.g. `[Paper Viewer 🔒]`.
- Dead ends (screens with no forward route) are marked explicitly e.g. `--> [END: Success State]`.
- Banned features from `not_in_v1` must NOT appear anywhere in the diagram.
- Every screen node in the diagram must also appear in the Screen Inventory in Step 3. No orphan nodes.
- Keep node names short and consistent — use the same name everywhere in this document.

Output format:

````
=== FLOW DIAGRAM ===
```mermaid
flowchart TD
  [agent generates the full diagram here]
````

After the diagram, print a "Diagram Integrity Check":

```
DIAGRAM INTEGRITY CHECK:
- Total screens in diagram: [n]
- Total screens in Phase 1 mvp_must_haves covered: [n]
- not_in_v1 violations in diagram: [list or NONE]
- Orphan nodes (no connections): [list or NONE]
```

If `not_in_v1` violations or orphan nodes exist, fix the diagram before continuing. Do not proceed to Step 3 until the check passes.

```
=== END FLOW DIAGRAM ===
```

---

## Step 3 — Screen Inventory

List every screen from the Mermaid diagram. Count must match "Total screens in diagram" from the integrity check.

Format per screen:

```
SCREEN: [Screen Name — must match diagram node exactly]
Route: [e.g. /dashboard, /papers/:id]
Purpose: [one sentence]
Phase 1 source: [which mvp_must_have this comes from]
Auth required: [yes/no]
Components needed:
  - [ComponentType] | purpose: [what it does on this screen]
  - [ComponentType] | purpose: [what it does on this screen]
States:
  - Loading: [skeleton or spinner — pick one and stay consistent]
  - Empty: [what shows when there is no data]
  - Error: [what shows on failure]
  - Filled: [normal state description]
Transitions out:
  - [action] → [destination screen] (must match diagram arrows)
not_in_v1 guard: PASS
```

---

## Step 4 — Theme Bundle (from selected bundle)

Output the full theme from the **selected bundle's `theme.css`** (loaded in Step 1B).

Paste the complete `:root` block (and `.dark` block if present) from the selected `theme.css`.

**Component contract** — read from the selected `bundle.rules.md`:

Copy the component rules exactly as defined in the bundle. This includes:

- Button sizes, variants, and radius
- Input heights and padding
- Table density, borders, and header behaviour
- Card padding, border style, and shadow rules
- Icon library, sizes, and stroke width
- Navigation style and dimensions
- Typography scale and font family
- Spacing scale
- Forbidden patterns

Do not invent component rules. Everything comes from `bundle.rules.md`.

**Allowed flags** — read from the selected `flags.json`:

List all configurable flags from `flags.json` with their defaults.
Anything not in `flags.json` is FORBIDDEN.

**Layout patterns** — read from the selected `layout.rules.md`:

The standard page patterns (data table page, dashboard, settings, detail/record) come from `layout.rules.md`. Use these patterns in Step 5 when generating screen specs.

---

## Step 5 — Screen Specs

Generate one spec per screen from Step 3.
Screens must appear in the same order as the Mermaid diagram flow.

Format per screen:

```
---
SCREEN SPEC: [Screen Name — must match Step 3 and diagram exactly]
Layout: [centered-card | sidebar-main | full-width | split-panel]
Nav state: [which nav item is active, or "none" for auth screens]
Components:
  - [ComponentType] | variant: [x] | content: [what it shows]
  - [ComponentType] | variant: [x] | content: [what it shows]
Copy:
  - Heading: [exact text]
  - Subheading: [exact text or "none"]
  - Primary CTA label: [exact button text]
Empty state: [exact message shown when no data]
Error state: [exact message shown on failure]
Loading state: [skeleton | spinner — must be consistent across all screens]
Transitions out:
  - [user action] → [screen name] (must match diagram)
Phase 1 source: [mvp_must_have this maps to]
not_in_v1 check: PASS
---
```

---

## Step 6 — Stitch Control Prompt

Generate a single ready-to-paste Stitch prompt built from all artifacts above.
The prompt uses the **selected bundle** — not a hardcoded theme.

```
=== STITCH CONTROL PROMPT ===

You are rendering UI screens for [PROJECT NAME].

DESIGN BUNDLE (LOCKED — [SELECTED THEME NAME]):
Framework: [selected framework]
Apply these CSS variables exactly.
No new colors. No gradients. No shadows outside this system.

[paste full :root block from selected theme.css]
[paste .dark block if present]

COMPONENT RULES (LOCKED):
[paste all component rules from selected bundle.rules.md]

LAYOUT PATTERNS:
[paste standard page patterns from selected layout.rules.md]

ALLOWED FLAGS:
[paste all flags from selected flags.json with defaults]
Any change not in this list must NOT be made.

FORBIDDEN PATTERNS:
[paste forbidden patterns section from selected bundle.rules.md]

SCREEN FLOW (generate in this order):
[list all screen names from the Mermaid diagram in flow order]

NAVIGATION MAP:
[paste the Mermaid diagram here as plain text arrows
e.g. Auth Screen → Curriculum Selection → Subject List → Paper List]

STEP 1 — GENERATE UI KIT SCREEN FIRST:
Before any app screen, generate a UI Kit page showing:
- All button variants defined in the bundle
- Text input and form input with error state
- Table with sample rows at default density
- Card in default style
- Navigation in default style
- Modal dialog at md size
- Badge and tag components
- Loading skeleton example

Wait for explicit approval of the UI Kit before generating
any other screen. All subsequent screens MUST reuse these
components exactly with no deviations.

SCREEN SPECS:
[paste all screen specs from Step 5 here, one block per screen]

OUTPUT RULE:
If you cannot comply with any rule above, output a warning
message instead of guessing or improvising.

=== END OF STITCH CONTROL PROMPT ===
```

---

## Step 7 — Phase 2 → Phase 3 Handoff JSON

Output this as the final block in `phase2_output.md`.

→ Validate against `assets/phase2_handoff_schema.json` before writing.

```json
{
  "phase": 2,
  "project_id": "[from Phase 1]",
  "project_name": "[from Phase 1]",
  "approved": false,
  "theme_bundle": {
    "framework": "[selected framework e.g. shadcn]",
    "theme": "[selected theme e.g. data-dense]",
    "path": "references/theme-bundles/[framework]/[theme]/"
  },
  "nav_style": "[from selected flags.json default]",
  "screen_specs": [],
  "flows": [],
  "sitemap": [],
  "component_map": [],
  "mermaid_diagram_included": true,
  "total_screens": 0,
  "component_contract_version": "0.1.0",
  "phase1_features_covered": [],
  "not_in_v1_violations": [],
  "open_questions": [],
  "stitch_prompt_generated": true,
  "ui_kit_approved": false
}
```

**Filling rules:**

- `screens`: array of all screen names from Step 3
- `flows`: array of all flow names from Step 2
- `total_screens`: must match diagram integrity check count
- `phase1_features_covered`: must match `mvp_must_haves` exactly — if any feature is missing, list it in `open_questions`
- `not_in_v1_violations`: must be an empty array. If it is not empty, STOP. Do not present the approval gate. Report every violation and ask the user how to resolve it.
- `ui_kit_approved`: stays `false` until user confirms Stitch UI Kit is approved separately

---

## Approval Gate

End every Phase 2 run with this exact block:

```
=== PHASE 2 APPROVAL GATE ===
All Phase 2 artifacts are ready for review.

Please check:
  ✓ Written flow map covers all Phase 1 MVP features
  ✓ Mermaid diagram has no orphan nodes or not_in_v1 violations
  ✓ Screen inventory matches diagram node count
  ✓ Screen specs include all states (loading/empty/error/filled)
  ✓ Stitch control prompt is complete and ready to paste
  ✓ Handoff JSON has no not_in_v1_violations

Reply with:
  APPROVE — to lock Phase 2 and proceed to Phase 3
  EDITS: [describe what to change] — to revise and regenerate

Phase 3 will not start until APPROVE is given.
Note: After APPROVE here, paste the Stitch Control Prompt into
Stitch and approve the UI Kit screen separately before Phase 3 begins.
=== END GATE ===
```

---

## Reference Files

| When doing...                        | Read this file                                          |
| ------------------------------------ | ------------------------------------------------------- |
| Choosing framework + theme (Step 1B) | `references/theme-selection-guide.md`                   |
| Generating user flows (Step 2)       | `references/flow-patterns.md`                           |
| Loading component rules (Step 4)     | `references/theme-bundles/{fw}/{theme}/bundle.rules.md` |
| Loading page layouts (Step 4, 5)     | `references/theme-bundles/{fw}/{theme}/layout.rules.md` |
| Loading CSS variables (Step 4)       | `references/theme-bundles/{fw}/{theme}/theme.css`       |
| Loading config flags (Step 4)        | `references/theme-bundles/{fw}/{theme}/flags.json`      |
| Validating handoff JSON (Step 7)     | `assets/phase2_handoff_schema.json`                     |
