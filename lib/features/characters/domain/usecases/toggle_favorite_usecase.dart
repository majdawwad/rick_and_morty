import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

/// Use-case: toggle the favorite status of a character.
/// If currently a favorite → removes it. If not → adds it.
class ToggleFavoriteUseCase {
  final CharacterRepository repository;

  const ToggleFavoriteUseCase(this.repository);

  Future<void> call(CharacterEntity character) {
    return repository.toggleFavorite(character);
  }
}
