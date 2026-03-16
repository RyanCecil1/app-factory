# 🏭 App Factory - Industry Standard Application Accelerator

Welcome to the **App Factory**, a centralized repository of agentic skills and workflows designed to build high-quality, industry-standard applications through a structured 5-phase pipeline.

## 🚀 Overview

The App Factory uses a rigorous, gate-controlled process to ensure every piece of software is well-designed, architecturally sound, and thoroughly tested.

### The 5 Phases:
1.  **Phase 1: Discovery** 🔍
    -   *Agent:* `phase1-discovery-interviewer`
    -   *Focus:* Requirement gathering, capability selection, and product definition.
    -   *Output:* Approved Discovery Pack (`discovery_pack.json`).
2.  **Phase 2: UI/UX Design** 🎨
    -   *Agent:* `phase2-ui-design-agent`
    -   *Focus:* Visual identity, screen specs, and user flows.
    -   *Output:* Approved UI Design Bundle.
3.  **Phase 3: Architecture** 🏗️
    -   *Agent:* `phase3-architecture-agent`
    -   *Focus:* ERDs, API contracts (OpenAPI), Security/RLS, and Infrastructure.
    -   *Output:* Approved Architecture Artifacts.
4.  **Phase 4: Build** 🛠️
    -   *Agent:* `phase4-build-agent`
    -   *Focus:* TDD-driven implementation, feature-by-feature construction.
    -   *Output:* Tested, Alpha-grade Codebase.
5.  **Phase 5: QA & Release** 🚢
    -   *Agent:* `phase5-qa-release-agent`
    -   *Focus:* Performance checks, security scanning, and deployment.
    -   *Output:* Production-ready Application.

## 🧰 Skills Included

This repo contains a suite of specialized skills located in `.agent/skills/`:
- **Phase Playbooks**: Instructions for each agent phase.
- **Contract Validators**: Automated gates that ensure each phase is approved before moving forward.
- **UI/UX Pro Max**: Advanced design patterns and palettes.
- **TDD Workflow**: Full suite for Red-Green-Refactor testing cycles.
- **Architecture Patterns**: Implementations for Clean and Hexagonal architectures.

## 🛠️ Usage

1.  Clone this repository or point your agent to this directory.
2.  Start with the Discovery Phase by running the `/phase1-discovery-interviewer` workflow.
3.  Follow the prompts and approval gates to move through the pipeline.

---
*Built for excellence.*
