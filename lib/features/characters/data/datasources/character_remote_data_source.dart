import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/network_client.dart';
import '../models/character_model.dart';

abstract class CharacterRemoteDataSource {
  /// Fetch page [page] from the Rick & Morty REST API.
  Future<List<CharacterModel>> getCharacters({required int page});
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final NetworkClient networkClient;

  const CharacterRemoteDataSourceImpl({required this.networkClient});

  @override
  Future<List<CharacterModel>> getCharacters({required int page}) async {
    final url =
        '${AppConstants.baseUrl}${AppConstants.characterEndpoint}?page=$page';

    final response = await networkClient.get(url);
    final results = response['results'] as List<dynamic>;

    return results
        .map((json) => CharacterModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
