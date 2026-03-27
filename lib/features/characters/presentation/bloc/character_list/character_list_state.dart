import 'package:equatable/equatable.dart';

import '../../../domain/entities/character_entity.dart';

abstract class CharacterListState extends Equatable {
  const CharacterListState();

  @override
  List<Object?> get props => [];
}

/// Before any data has been requested.
class CharacterListInitial extends CharacterListState {
  const CharacterListInitial();
}

/// Shown only on the very first load (empty screen spinner).
class CharacterListLoading extends CharacterListState {
  const CharacterListLoading();
}

/// Data is available. [isLoadingMore] drives the bottom spinner.
/// [hasReachedMax] stops further pagination requests.
class CharacterListLoaded extends CharacterListState {
  final List<CharacterEntity> characters;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const CharacterListLoaded({
    required this.characters,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  CharacterListLoaded copyWith({
    List<CharacterEntity>? characters,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return CharacterListLoaded(
      characters: characters ?? this.characters,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [characters, hasReachedMax, isLoadingMore];
}

/// Shown when both remote and cache requests have failed.
class CharacterListError extends CharacterListState {
  final String message;

  const CharacterListError(this.message);

  @override
  List<Object?> get props => [message];
}
