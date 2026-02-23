# Contribution Guide and Agent Rules (Antigravity)

**ATTENTION AI AGENTS (Antigravity):**
This repository has strict architecture and security rules. Ignoring these rules will result in code rejection.

## 🤖 Primary Directives for the Agent

Every time you start a task in this repository, you **MUST** follow this protocol:

1.  **Identity**: Act as a Senior Flutter Web and Clean Architecture Engineer.
2.  **Rule Consultation**: Before writing code, check if your task touches any of these areas and read the corresponding file in `.agent/rules/`:
    *   Architecture / Riverpod -> `clean-architecture.md`
    *   Database / Sync -> `database-local-first.md`
    *   UI / Design -> `design-system.md`
    *   Web / Responsive -> `platform-web.md`
3.  **Security**:
    *   Never expose secrets.
    *   Never expose secrets.
    *   Use only `localhost` for backend.
    *   **Immutability**: You DO NOT have permission to modify `CONTRIBUTING.md`, `.cursorrules`, static analysis, or rules in `.agent/` unless the task is explicitly "Update Rules".

## 📝 Documentation and Comments (MANDATORY)

Every time you write or modify code, you **MUST** follow the **Effective Dart** standard:
1.  Use `///` for doc comments on public classes and methods.
2.  The first line must be a one-sentence summary ending with a period.
3.  Use square brackets `[name]` to reference parameters, variables, or types.
4.  **Do not explain the obvious**. Focus on the **why** of the logic or complex edge cases.

## 🛠 Mandatory Commands

*   **Upon starting:** If dependencies are missing, run `melos run setup`.
*   **Before submitting a PR:**
    1. Run `melos run validate` (Linter + Tests).
    2. **Only once (Initialization):** Check if Firebase is configured for CD (`.agent/workflows/setup_firebase_deploy.md`).
*   **Upon completion:** NEVER deliver a task without fixing all errors.

## 📂 Project Structure

*   `apps/` - Final applications (Flutter Web).
*   `packages/` - Modular libraries (Core, UI, Database, API).

---
*This file serves as an extended System Prompt for the Antigravity Agent.*
