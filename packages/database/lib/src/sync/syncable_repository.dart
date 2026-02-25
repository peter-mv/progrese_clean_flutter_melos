/// An abstract repository for managing local-first entities.
///
/// This defines the standard interactions an application will have with
/// a specific Data Access Object (e.g., UserRepository) before synchronization
/// happens in the background.
abstract class SyncableRepository<T, InsertModel> {
  /// Fetch all active records (isDeleted == false).
  Future<List<T>> fetchAll();

  /// Fetch a single active record by UUID.
  Future<T?> fetchById(String id);

  /// Insert a new record into local SQLite.
  ///
  /// The underlying implementation MUST set `isDirty` to `true`
  /// and `lastSyncedAt` to `null`.
  Future<T> create(InsertModel model);

  /// Update an existing record in local SQLite.
  ///
  /// The underlying implementation MUST set `isDirty` to `true`,
  /// update `updatedAt` to now, and leave `lastSyncedAt` untouched.
  Future<T> updateLocal(String id, InsertModel model);

  /// Soft deletes a record from local SQLite.
  ///
  /// The underlying implementation MUST set `isDeleted` to `true`
  /// and `isDirty` to `true`. Returns the mutated object or a future completing when done.
  Future<void> deleteLocal(String id);

  /// Stream of data (for UI reactivity, e.g., Riverpod or StreamBuilder).
  /// Excludes soft-deleted records.
  Stream<List<T>> watchAll();
}
