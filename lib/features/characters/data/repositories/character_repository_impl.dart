import '../../../../core/error/failures.dart';
import '../../domain/entities/character_entity.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/character_local_data_source.dart';
import '../datasources/character_remote_data_source.dart';
import '../models/character_model.dart';

/// Concrete implementation of [CharacterRepository].
///
/// Strategy:
///   1. Try the remote API first.
///   2. On success → cache the page locally, then return results
///      with favorite flags merged in.
///   3. On any network/server error → fall back to the local cache.
///   4. If cache is also empty on page 1 → throw [CacheFailure].
class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;
  final CharacterLocalDataSource localDataSource;

  const CharacterRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  // ─── Characters ───────────────────────────────────────────────────────────

  @override
  Future<List<CharacterEntity>> getCharacters({required int page}) async {
    try {
      final remoteList = await remoteDataSource.getCharacters(page: page);
      await localDataSource.cacheCharacters(remoteList, page);
      return await _withFavoriteFlags(remoteList);
    } catch (_) {
      final cached = await localDataSource.getCachedCharacters(page: page);
      if (cached.isEmpty && page == 1) {
        throw const CacheFailure();
      }
      return await _withFavoriteFlags(cached);
    }
  }

  // ─── Favorites ────────────────────────────────────────────────────────────

  @override
  Future<List<CharacterEntity>> getFavorites() {
    return localDataSource.getFavorites();
  }

  @override
  Future<void> toggleFavorite(CharacterEntity character) async {
    final alreadyFav = await localDataSource.isFavorite(character.id);
    if (alreadyFav) {
      await localDataSource.removeFromFavorites(character.id);
    } else {
      await localDataSource.addToFavorites(_toModel(character));
    }
  }

  @override
  Future<bool> isFavorite(int characterId) {
    return localDataSource.isFavorite(characterId);
  }

  // ─── Private helpers ──────────────────────────────────────────────────────

  /// Converts any [CharacterEntity] to [CharacterModel] for DB writes.
  CharacterModel _toModel(CharacterEntity e) => CharacterModel(
        id: e.id,
        name: e.name,
        status: e.status,
        species: e.species,
        type: e.type,
        gender: e.gender,
        originName: e.originName,
        locationName: e.locationName,
        image: e.image,
      );

  /// Merges favorite flags into a list of [CharacterModel]s by doing a
  /// single DB read and using a Set for O(1) lookups.
  Future<List<CharacterEntity>> _withFavoriteFlags(
    List<CharacterModel> characters,
  ) async {
    final favorites = await localDataSource.getFavorites();
    final favoriteIds = favorites.map((f) => f.id).toSet();
    return characters
        .map((c) => c.withFavoriteStatus(favoriteIds.contains(c.id)))
        .toList();
  }
}
