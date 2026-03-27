import '../entities/character_entity.dart';

/// Domain-layer contract. The data layer must implement this.
/// The presentation layer depends only on this interface — never on the impl.
abstract class CharacterRepository {
  /// Fetch one page of characters (remote first, cache fallback).
  Future<List<CharacterEntity>> getCharacters({required int page});

  /// Return all characters the user has starred.
  Future<List<CharacterEntity>> getFavorites();

  /// Add or remove [character] from favorites (toggle).
  Future<void> toggleFavorite(CharacterEntity character);

  /// Check whether a character is currently in favorites.
  Future<bool> isFavorite(int characterId);
}
