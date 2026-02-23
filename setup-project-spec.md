# Master Specification: Flutter Project Setup 2026

## 1. Objective
Initialize a professional development environment for **Flutter Web** under the "Local-First" and "Protected Production" model.
This document is the **source of truth** for the project configuration.

## 2. Monorepo Structure (Melos)
The project is organized as a Monorepo to separate logic layers:

- **/packages/core_ui**: Reusable components, Design, and shared Riverpod.
- **/packages/database**: Local database logic (Drift/SQLite) and models.
- **/packages/api_client**: Connection with Supabase and network logic.
- **/apps/flutter_app**: Main application that orchestrates the packages.

### Internal Package Structure
Each package follows **Clean Architecture**:
- `domain/`: Entities and use cases.
- `infrastructure/`: Repositories and data sources.
- `presentation/`: Riverpod providers and Widgets.

### Navigation
- **Main Router**: `GoRouter` for standard route handling and Deep Links.
- **State Flows**: `flow_builder` for wizards or complex nested flows.

## 3. Backend Configuration (Local Supabase)
**CRITICAL RULE**: Development is strictly LOCAL.
- **URL**: `http://127.0.0.1:54321` (Or `10.0.2.2` for Android emulator).
- **FORBIDDEN**: Configuring external URLs in development.

### Start Steps
1. **Docker**: Ensure Docker Desktop is running.
2. **Supabase**: Run `supabase start`.
3. **Studio**: Verify access to `http://localhost:54323`.

## 4. State and Data Management
- **Riverpod**: Used for dependency injection and state management.
- **Drift**: Local persistence (Offline-First).
- **Supabase**: Remote backend with synchronization (manual or via repository).

## 5. Activation Commands (Workflow)
Execute in order to configure a new machine:

1. **Install Global Tools**:
   ```bash
   dart pub global activate melos
   ```

2. **Bootstrapping**:
   Links all local packages.
   ```bash
   melos bootstrap
   ```

3. **Code Generation**:
   Runs `build_runner` in all packages.
   ```bash
   melos run build:runner
   ```

4. **Validation**:
   Runs analysis and tests.
   ```bash
   melos run analyze
   melos run test
   ```

## 6. CI/CD (GitHub Actions)
The pipeline validates:
- Format (`melos run analyze`)
- Tests (`melos run test`)
- Supabase migrations.

---
**Note for the Agent**: Read this file before making structural or configuration changes.
