/// Local offline database entry point for Askora.
///
/// Storage schemas and persistence helpers will be added in upcoming phases.
class LocalDatabase {
  const LocalDatabase();

  static const String databaseName = 'askora_local.db';
  static const int databaseVersion = 1;
}
