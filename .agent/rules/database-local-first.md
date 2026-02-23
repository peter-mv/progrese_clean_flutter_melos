# Database & Sync Strategy

- **Local Persistence:** All application logic must first interact with **Drift (SQLite)**.
- **Synchronization:**
  - Drift tables must reflect Supabase tables.
  - Use synchronization flags (e.g., `last_synced_at`, `is_dirty`) to manage data transmission to Supabase when the device is online.
- **Migrations:** Do not modify the local database manually. Use `supabase db diff` to generate SQL migrations.
