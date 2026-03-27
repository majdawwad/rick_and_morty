import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/character_entity.dart';
import '../../../domain/usecases/get_favorites_usecase.dart';
import '../../../domain/usecases/toggle_favorite_usecase.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  FavoritesBloc({
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
  }) : super(const FavoritesInitial()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<RemoveFavoriteEvent>(_onRemoveFavorite);
    on<SortFavoritesEvent>(_onSortFavorites);
  }

  // ─── Handlers ─────────────────────────────────────────────────────────────

  Future<void> _onLoadFavorites(
    LoadFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      final favorites = await getFavoritesUseCase();
      final sorted = _applySorting(favorites, FavoritesSortType.byName);
      emit(FavoritesLoaded(favorites: sorted));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<void> _onRemoveFavorite(
    RemoveFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    final current = state;
    if (current is! FavoritesLoaded) return;

    // Optimistic removal — remove from list immediately
    final updated =
        current.favorites.where((c) => c.id != event.character.id).toList();
    emit(current.copyWith(favorites: updated));

    // Persist to DB
    await toggleFavoriteUseCase(event.character);
  }

  void _onSortFavorites(
    SortFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) {
    final current = state;
    if (current is! FavoritesLoaded) return;

    final sorted = _applySorting(current.favorites, event.sortType);
    emit(current.copyWith(favorites: sorted, sortType: event.sortType));
  }

  // ─── Sorting helper ───────────────────────────────────────────────────────

  List<CharacterEntity> _applySorting(
    List<CharacterEntity> list,
    FavoritesSortType type,
  ) {
    final copy = List<CharacterEntity>.from(list);
    switch (type) {
      case FavoritesSortType.byName:
        copy.sort((a, b) =>
            a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case FavoritesSortType.byStatus:
        copy.sort((a, b) =>
            a.status.toLowerCase().compareTo(b.status.toLowerCase()));
      case FavoritesSortType.bySpecies:
        copy.sort((a, b) =>
            a.species.toLowerCase().compareTo(b.species.toLowerCase()));
    }
    return copy;
  }
}
