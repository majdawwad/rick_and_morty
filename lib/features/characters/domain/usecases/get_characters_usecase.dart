import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

/// Use-case: fetch a single page of characters.
/// Encapsulates the business rule: "load characters page by page."
class GetCharactersUseCase {
  final CharacterRepository repository;

  const GetCharactersUseCase(this.repository);

  Future<List<CharacterEntity>> call({required int page}) {
    return repository.getCharacters(page: page);
  }
}
