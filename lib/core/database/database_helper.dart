import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../constants/app_constants.dart';

/// Singleton wrapper around the SQFlite [Database].
/// All tables are created here in [_onCreate].
class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConstants.databaseName);

    return openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Table: paged character cache for offline support
    await db.execute('''
      CREATE TABLE ${AppConstants.cachedCharactersTable} (
        id            INTEGER PRIMARY KEY,
        name          TEXT    NOT NULL,
        status        TEXT    NOT NULL,
        species       TEXT    NOT NULL,
        type          TEXT    NOT NULL,
        gender        TEXT    NOT NULL,
        origin_name   TEXT    NOT NULL,
        location_name TEXT    NOT NULL,
        image         TEXT    NOT NULL,
        page          INTEGER NOT NULL
      )
    ''');

    // Table: user favorites with timestamp for default ordering
    await db.execute('''
      CREATE TABLE ${AppConstants.favoriteCharactersTable} (
        id            INTEGER PRIMARY KEY,
        name          TEXT    NOT NULL,
        status        TEXT    NOT NULL,
        species       TEXT    NOT NULL,
        type          TEXT    NOT NULL,
        gender        TEXT    NOT NULL,
        origin_name   TEXT    NOT NULL,
        location_name TEXT    NOT NULL,
        image         TEXT    NOT NULL,
        added_at      INTEGER NOT NULL
      )
    ''');
  }
}
