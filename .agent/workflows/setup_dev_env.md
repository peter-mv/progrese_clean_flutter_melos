---
description: Initializes and validates the development environment. IF THIS PROCESS FAILS, THE AGENT MUST CONSULT 'TROUBLESHOOTING.md' AND NOT ATTEMPT TO MODIFY CODE.
---

1. Validate System Prerequisites (CRITICAL)
   - Verify `mise` installation (`mise --version`). If missing, ask the user to install it.
   - Trust and install tools: `mise trust && mise install`.
   - Verify Flutter via mise: `mise x -- flutter --version`.
   - Verify Docker installation (`docker --version`). If it fails, ABORT and ask the user to install Docker Desktop.
   - Verify Supabase CLI installation (`supabase --version`).

2. Project Bootstrapping
   // turbo
   - Run `mise x -- dart pub global activate melos`
   // turbo
   - Run `mise x -- melos bootstrap`

3. Backend Configuration (Local)
   // turbo
   - Run `supabase start` to ensure the local backend is running.

4. Code Generation
   // turbo
   - Run `mise x -- melos run build:runner` to generate base *.g.dart and *.freezed.dart files.

5. Final Validation
   // turbo
   - Run `mise x -- melos run validate` to confirm there are no static errors.

6. Confirmation and Execution
   - Run `cd apps/flutter_app && flutter run -d chrome`
   - Verify that "Environment Fully Installed" appears on the screen.
