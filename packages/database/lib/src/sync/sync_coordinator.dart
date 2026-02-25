/// The core synchronization engine contract.
///
/// Each domain or module (e.g., User module, Tasks module) that requires
/// backend synchronization will implement this to manage the push/pull cycle.
abstract class SyncCoordinator {
  /// Entry point to trigger a full bi-directional sync cycle.
  Future<void> sync() async {
    await pushLocalChanges();
    await pullRemoteChanges();
  }

  /// Pushes local instances where `isDirty == true` or `isDeleted == true`
  /// to the remote server (e.g., Supabase).
  ///
  /// On success, the implementation MUST update local SQlite adjusting:
  /// - `isDirty` -> `false`
  /// - `lastSyncedAt` -> `now`
  /// - If `isDeleted` was true -> Hard Delete from local SQLite.
  Future<void> pushLocalChanges();

  /// Pulls remote instances where `updatedAt > MAX(lastSyncedAt)`.
  ///
  /// Safely resolves conflicts and upserts data into the local SQLite database.
  Future<void> pullRemoteChanges();
}
