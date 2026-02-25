# Clean Architecture & Monorepo Rules

- **Melos Structure:** Packages must be divided into `core`, `ui`, and `features`.
- **Clean Architecture Layers:**
  - **Domain:** Entities and contracts (interfaces). No external dependencies.
  - **Data:** Repository implementations, data sources (Drift/Supabase), and DTOs (Mappers).
  - **Presentation:** Flutter widgets and Riverpod providers.
- **Riverpod:** Use `@riverpod` annotations for automatic provider generation.
