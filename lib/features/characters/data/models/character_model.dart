import '../../domain/entities/character_entity.dart';

/// Data-layer model that extends [CharacterEntity].
/// Knows how to:
///   - Deserialise from the Rick & Morty REST API JSON
///   - Serialise to/from the SQFlite cache tables
class CharacterModel extends CharacterEntity {
  const CharacterModel({
    required super.id,
    required super.name,
    required super.status,
    required super.species,
    required super.type,
    required super.gender,
    required super.originName,
    required super.locationName,
    required super.image,
    super.isFavorite = false,
  });

  // ─── FROM API JSON ────────────────────────────────────────────────────────
  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String,
      species: json['species'] as String,
      type: (json['type'] as String?) ?? '',
      gender: json['gender'] as String,
      originName: (json['origin'] as Map<String, dynamic>)['name'] as String,
      locationName:
          (json['location'] as Map<String, dynamic>)['name'] as String,
      image: json['image'] as String,
    );
  }

  // ─── FROM DB ROW ──────────────────────────────────────────────────────────
  factory CharacterModel.fromMap(
    Map<String, dynamic> map, {
    bool isFavorite = false,
  }) {
    return CharacterModel(
      id: map['id'] as int,
      name: map['name'] as String,
      status: map['status'] as String,
      species: map['species'] as String,
      type: (map['type'] as String?) ?? '',
      gender: map['gender'] as String,
      originName: map['origin_name'] as String,
      locationName: map['location_name'] as String,
      image: map['image'] as String,
      isFavorite: isFavorite,
    );
  }

  // ─── TO DB ROW — cache table ──────────────────────────────────────────────
  Map<String, dynamic> toCacheMap(int page) => {
    'id': id,
    'name': name,
    'status': status,
    'species': species,
    'type': type,
    'gender': gender,
    'origin_name': originName,
    'location_name': locationName,
    'image': image,
    'page': page,
  };

  // ─── TO DB ROW — favorites table ─────────────────────────────────────────
  Map<String, dynamic> toFavoriteMap() => {
    'id': id,
    'name': name,
    'status': status,
    'species': species,
    'type': type,
    'gender': gender,
    'origin_name': originName,
    'location_name': locationName,
    'image': image,
    'added_at': DateTime.now().millisecondsSinceEpoch,
  };

  // ─── Helpers ──────────────────────────────────────────────────────────────
  CharacterModel withFavoriteStatus(bool fav) => CharacterModel(
    id: id,
    name: name,
    status: status,
    species: species,
    type: type,
    gender: gender,
    originName: originName,
    locationName: locationName,
    image: image,
    isFavorite: fav,
  );
}
