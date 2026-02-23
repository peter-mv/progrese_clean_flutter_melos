---
description: Validates the code against CI/CD rules to ensure it won't break the pipeline on upload.
---

This workflow **MUST** be executed before the agent considers a task "Completed".

1. **Code Generation**
   // turbo
   - Run `melos run build:runner`
   *Reason:* Ensures all *.g.dart and *.freezed.dart files are up to date and no references are missing.

2. **Auto-Fix (Linter)**
   // turbo
   - Run `melos exec -- "dart fix --apply"`
   *Reason:* Automatically resolves simple linting issues and updates deprecated APIs.

3. **Static Analysis (Linter)**
   // turbo
   - Run `melos run analyze`
   *Reason:* Verifies `analysis_options.yaml` rules (Very Good Analysis + Fail Fast + Design System).
   *Action if fails:* The agent MUST correct linter errors before continuing.

4. **Code Formatting**
   // turbo
   - Run `melos exec -- "dart format ."`
   *Reason:* Ensures consistent code style (120 chars) and avoids diff noise.

5. **Testing (Tests)**
   // turbo
   - Run `melos run test`
   *Reason:* Ensures changes didn't break existing logic.
   *Action if fails:* Diagnose and fix the failing test.

6. **Database Verification (If applicable)**
   - If there were changes in `packages/database`, verify migrations.
   *Note:* Local Supabase must be active.

7. **Final Approval**
   - If steps 3 and 5 pass successfully -> The code is safe to Commit/Push.
