import 'package:equatable/equatable.dart';

/// Pure domain entity. No Flutter or package dependencies allowed here.
/// This is the core business object that all layers share.
class CharacterEntity extends Equatable {
  final int id;
  final String name;
  final String status;   // "Alive" | "Dead" | "unknown"
  final String species;
  final String type;     // subspecies / variant, can be empty
  final String gender;   // "Female" | "Male" | "Genderless" | "unknown"
  final String originName;
  final String locationName;
  final String image;    // full URL
  final bool isFavorite;

  const CharacterEntity({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.originName,
    required this.locationName,
    required this.image,
    this.isFavorite = false,
  });

  CharacterEntity copyWith({
    int? id,
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
    String? originName,
    String? locationName,
    String? image,
    bool? isFavorite,
  }) {
    return CharacterEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      type: type ?? this.type,
      gender: gender ?? this.gender,
      originName: originName ?? this.originName,
      locationName: locationName ?? this.locationName,
      image: image ?? this.image,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        status,
        species,
        type,
        gender,
        originName,
        locationName,
        image,
        isFavorite,
      ];
}
