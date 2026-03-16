# App Factory Process Overview

The App Factory operates on a "Shift-Left" quality philosophy: we catch errors in design and architecture before a single line of application code is written.

## Handoff Gates

Each phase ends with a **Contract Validator**. This is a hard gate that prevents the next agent from starting unless specific conditions are met:
- **Phase 1 ➔ 2**: Requires a signed-off `discovery_pack.json`.
- **Phase 2 ➔ 3**: Requires UI screen specs and theme approval.
- **Phase 3 ➔ 4**: Requires locked-in ERDs and API contracts.
- **Phase 4 ➔ 5**: Requires 100% test pass rate and alpha-gate verification.

## Architecture Standards

We default to **Modern Clean Architecture**:
- **Domain Layer**: Pure business logic, no dependencies.
- **Application Layer**: Use cases and service orchestration.
- **Infrastructure Layer**: DB, external APIs, and UI.

## Testing Standards (TDD)

All code in Phase 4 must follow the **Red-Green-Refactor** cycle:
1.  Write a failing test (`tdd-workflows-tdd-red`).
2.  Write the minimal code to pass (`tdd-workflows-tdd-green`).
3.  Clean up the code (`tdd-workflows-tdd-refactor`).
