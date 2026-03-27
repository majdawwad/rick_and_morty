import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_characters_usecase.dart';
import '../../../domain/usecases/toggle_favorite_usecase.dart';
import 'character_list_event.dart';
import 'character_list_state.dart';

class CharacterListBloc
    extends Bloc<CharacterListEvent, CharacterListState> {
  final GetCharactersUseCase getCharactersUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  int _currentPage = 1;

  CharacterListBloc({
    required this.getCharactersUseCase,
    required this.toggleFavoriteUseCase,
  }) : super(const CharacterListInitial()) {
    on<FetchCharactersEvent>(_onFetchCharacters);
    on<FetchMoreCharactersEvent>(_onFetchMoreCharacters);
    on<ToggleCharacterFavoriteEvent>(_onToggleFavorite);
  }

  // ─── Handlers ─────────────────────────────────────────────────────────────

  Future<void> _onFetchCharacters(
    FetchCharactersEvent event,
    Emitter<CharacterListState> emit,
  ) async {
    emit(const CharacterListLoading());
    _currentPage = 1;

    try {
      final characters = await getCharactersUseCase(page: _currentPage);
      emit(CharacterListLoaded(
        characters: characters,
        hasReachedMax: characters.isEmpty,
      ));
    } catch (e) {
      emit(CharacterListError(e.toString()));
    }
  }

  Future<void> _onFetchMoreCharacters(
    FetchMoreCharactersEvent event,
    Emitter<CharacterListState> emit,
  ) async {
    final current = state;
    if (current is! CharacterListLoaded) return;
    if (current.hasReachedMax || current.isLoadingMore) return;

    // Show bottom spinner immediately
    emit(current.copyWith(isLoadingMore: true));
    _currentPage++;

    try {
      final newCharacters =
          await getCharactersUseCase(page: _currentPage);

      if (newCharacters.isEmpty) {
        emit(current.copyWith(hasReachedMax: true, isLoadingMore: false));
      } else {
        emit(current.copyWith(
          characters: [...current.characters, ...newCharacters],
          isLoadingMore: false,
        ));
      }
    } catch (_) {
      // Roll back page counter and hide spinner — don't lose existing data
      _currentPage--;
      emit(current.copyWith(isLoadingMore: false));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleCharacterFavoriteEvent event,
    Emitter<CharacterListState> emit,
  ) async {
    final current = state;
    if (current is! CharacterListLoaded) return;

    // Optimistic update — flip the flag instantly in the UI
    final updated = current.characters.map((c) {
      return c.id == event.character.id
          ? c.copyWith(isFavorite: !c.isFavorite)
          : c;
    }).toList();

    emit(current.copyWith(characters: updated));

    // Persist to DB
    await toggleFavoriteUseCase(event.character);
  }
}
