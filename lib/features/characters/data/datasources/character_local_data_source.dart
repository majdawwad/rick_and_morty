import 'package:sqflite/sqflite.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../models/character_model.dart';

abstract class CharacterLocalDataSource {
  Future<List<CharacterModel>> getCachedCharacters({required int page});
  Future<void> cacheCharacters(List<CharacterModel> characters, int page);
  Future<List<CharacterModel>> getFavorites();
  Future<void> addToFavorites(CharacterModel character);
  Future<void> removeFromFavorites(int characterId);
  Future<bool> isFavorite(int characterId);
}

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  final DatabaseHelper databaseHelper;

  const CharacterLocalDataSourceImpl({required this.databaseHelper});

  // ─── Cache ────────────────────────────────────────────────────────────────

  @override
  Future<List<CharacterModel>> getCachedCharacters({required int page}) async {
    final db = await databaseHelper.database;
    final rows = await db.query(
      AppConstants.cachedCharactersTable,
      where: 'page = ?',
      whereArgs: [page],
    );
    return rows.map((row) => CharacterModel.fromMap(row)).toList();
  }

  @override
  Future<void> cacheCharacters(
    List<CharacterModel> characters,
    int page,
  ) async {
    final db = await databaseHelper.database;
    final batch = db.batch();

    for (final character in characters) {
      batch.insert(
        AppConstants.cachedCharactersTable,
        character.toCacheMap(page),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  // ─── Favorites ────────────────────────────────────────────────────────────

  @override
  Future<List<CharacterModel>> getFavorites() async {
    final db = await databaseHelper.database;
    final rows = await db.query(
      AppConstants.favoriteCharactersTable,
      orderBy: 'added_at DESC',
    );
    return rows
        .map((row) => CharacterModel.fromMap(row, isFavorite: true))
        .toList();
  }

  @override
  Future<void> addToFavorites(CharacterModel character) async {
    final db = await databaseHelper.database;
    await db.insert(
      AppConstants.favoriteCharactersTable,
      character.toFavoriteMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> removeFromFavorites(int characterId) async {
    final db = await databaseHelper.database;
    await db.delete(
      AppConstants.favoriteCharactersTable,
      where: 'id = ?',
      whereArgs: [characterId],
    );
  }

  @override
  Future<bool> isFavorite(int characterId) async {
    final db = await databaseHelper.database;
    final rows = await db.query(
      AppConstants.favoriteCharactersTable,
      columns: ['id'],
      where: 'id = ?',
      whereArgs: [characterId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }
}
