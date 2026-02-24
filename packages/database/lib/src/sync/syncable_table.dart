import 'package:drift/drift.dart';

/// A mixin that enforces local-first synchronization fields on any Drift Table.
/// Any app-specific table (e.g., Users, Posts) must implement this mixin
/// if they need to be synchronized with a remote API (like Supabase).
mixin SyncableTable on Table {
  /// The unique identifier of the record. Best practice is to use UUIDs.
  TextColumn get id => text()();

  /// The time this record was originally created on the device or remote server.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// The time this record was last updated.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  /// The exact timestamp of the last successful synchronization to/from the remote server.
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  /// **Core Sync Flag**: `true` if this record has been modified locally and needs
  /// to be pushed to the remote server. Defaults to `true` upon creation.
  BoolColumn get isDirty => boolean().withDefault(const Constant(true))();

  /// **Core Sync Flag**: `true` if this record was "deleted" locally by a user.
  /// Because we operate offline-first, we MUST not physically delete the row yet
  /// since the Sync Engine needs to tell the server about the deletion first.
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
