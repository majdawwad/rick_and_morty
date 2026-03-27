import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

/// Use-case: load all favorited characters from local storage.
class GetFavoritesUseCase {
  final CharacterRepository repository;

  const GetFavoritesUseCase(this.repository);

  Future<List<CharacterEntity>> call() {
    return repository.getFavorites();
  }
}
