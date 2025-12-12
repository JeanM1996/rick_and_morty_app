import 'package:hive/hive.dart';

import '../../../characters/domain/entities/character.dart';

part 'local_character_model.g.dart';

@HiveType(typeId: 0)
class LocalCharacterModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String status;

  @HiveField(3)
  final String species;

  @HiveField(4)
  final String type;

  @HiveField(5)
  final String gender;

  @HiveField(6)
  final String image;

  @HiveField(7)
  final String originName;

  @HiveField(8)
  final String locationName;

  @HiveField(9)
  final String customName;

  LocalCharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.image,
    required this.originName,
    required this.locationName,
    required this.customName,
  });

  factory LocalCharacterModel.fromCharacter(
    Character character,
    String customName,
  ) {
    return LocalCharacterModel(
      id: character.id,
      name: character.name,
      status: character.status,
      species: character.species,
      type: character.type,
      gender: character.gender,
      image: character.image,
      originName: character.originName,
      locationName: character.locationName,
      customName: customName,
    );
  }

  Character toCharacter() {
    return Character(
      id: id,
      name: customName.isNotEmpty
          ? customName
          : name, // Use custom name if available
      status: status,
      species: species,
      type: type,
      gender: gender,
      image: image,
      originName: originName,
      locationName: locationName,
    );
  }
}
