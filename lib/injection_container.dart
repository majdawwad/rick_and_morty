import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'core/database/database_helper.dart';
import 'core/network/network_client.dart';
import 'features/characters/data/datasources/character_local_data_source.dart';
import 'features/characters/data/datasources/character_remote_data_source.dart';
import 'features/characters/data/repositories/character_repository_impl.dart';
import 'features/characters/domain/repositories/character_repository.dart';
import 'features/characters/domain/usecases/get_characters_usecase.dart';
import 'features/characters/domain/usecases/get_favorites_usecase.dart';
import 'features/characters/domain/usecases/toggle_favorite_usecase.dart';
import 'features/characters/presentation/bloc/character_list/character_list_bloc.dart';
import 'features/characters/presentation/bloc/favorites/favorites_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ─── BLoCs (registerFactory → new instance every time) ───────────────────
  sl.registerFactory(
    () => CharacterListBloc(
      getCharactersUseCase: sl(),
      toggleFavoriteUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => FavoritesBloc(
      getFavoritesUseCase: sl(),
      toggleFavoriteUseCase: sl(),
    ),
  );

  // ─── Use Cases ────────────────────────────────────────────────────────────
  sl.registerLazySingleton(() => GetCharactersUseCase(sl()));
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl()));

  // ─── Repository ───────────────────────────────────────────────────────────
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // ─── Data Sources ─────────────────────────────────────────────────────────
  sl.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDataSourceImpl(networkClient: sl()),
  );

  sl.registerLazySingleton<CharacterLocalDataSource>(
    () => CharacterLocalDataSourceImpl(databaseHelper: sl()),
  );

  // ─── Core ─────────────────────────────────────────────────────────────────
  sl.registerLazySingleton(() => NetworkClient(client: sl()));
  sl.registerLazySingleton(() => DatabaseHelper.instance);
  sl.registerLazySingleton(() => http.Client());
}
