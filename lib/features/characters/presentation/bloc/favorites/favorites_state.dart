import 'package:equatable/equatable.dart';

import '../../../domain/entities/character_entity.dart';
import 'favorites_event.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {
  const FavoritesInitial();
}

/// Favorites are loaded and optionally sorted.
class FavoritesLoaded extends FavoritesState {
  final List<CharacterEntity> favorites;
  final FavoritesSortType sortType;

  const FavoritesLoaded({
    required this.favorites,
    this.sortType = FavoritesSortType.byName,
  });

  FavoritesLoaded copyWith({
    List<CharacterEntity>? favorites,
    FavoritesSortType? sortType,
  }) {
    return FavoritesLoaded(
      favorites: favorites ?? this.favorites,
      sortType: sortType ?? this.sortType,
    );
  }

  @override
  List<Object?> get props => [favorites, sortType];
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}
