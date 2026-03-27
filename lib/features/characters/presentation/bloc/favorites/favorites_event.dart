import 'package:equatable/equatable.dart';

import '../../../domain/entities/character_entity.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

/// Load (or reload) the full favorites list from the DB.
class LoadFavoritesEvent extends FavoritesEvent {
  const LoadFavoritesEvent();
}

/// Remove a character from favorites.
class RemoveFavoriteEvent extends FavoritesEvent {
  final CharacterEntity character;

  const RemoveFavoriteEvent(this.character);

  @override
  List<Object?> get props => [character];
}

/// Change the active sort order.
class SortFavoritesEvent extends FavoritesEvent {
  final FavoritesSortType sortType;

  const SortFavoritesEvent(this.sortType);

  @override
  List<Object?> get props => [sortType];
}

enum FavoritesSortType {
  byName,
  byStatus,
  bySpecies,
}

/// Human-readable label used in the PopupMenuButton.
extension FavoritesSortTypeLabel on FavoritesSortType {
  String get label {
    switch (this) {
      case FavoritesSortType.byName:
        return 'Sort by Name';
      case FavoritesSortType.byStatus:
        return 'Sort by Status';
      case FavoritesSortType.bySpecies:
        return 'Sort by Species';
    }
  }
}
