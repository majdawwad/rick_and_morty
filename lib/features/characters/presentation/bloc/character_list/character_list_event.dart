import 'package:equatable/equatable.dart';

import '../../../domain/entities/character_entity.dart';

abstract class CharacterListEvent extends Equatable {
  const CharacterListEvent();

  @override
  List<Object?> get props => [];
}

/// Initial load — resets to page 1.
class FetchCharactersEvent extends CharacterListEvent {
  const FetchCharactersEvent();
}

/// Triggered by scroll reaching the bottom — loads next page.
class FetchMoreCharactersEvent extends CharacterListEvent {
  const FetchMoreCharactersEvent();
}

/// Star/unstar a character from the character list.
class ToggleCharacterFavoriteEvent extends CharacterListEvent {
  final CharacterEntity character;

  const ToggleCharacterFavoriteEvent(this.character);

  @override
  List<Object?> get props => [character];
}
