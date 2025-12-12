// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_character_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocalCharacterModelAdapter extends TypeAdapter<LocalCharacterModel> {
  @override
  final int typeId = 0;

  @override
  LocalCharacterModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocalCharacterModel(
      id: fields[0] as int,
      name: fields[1] as String,
      status: fields[2] as String,
      species: fields[3] as String,
      type: fields[4] as String,
      gender: fields[5] as String,
      image: fields[6] as String,
      originName: fields[7] as String,
      locationName: fields[8] as String,
      customName: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, LocalCharacterModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.species)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.gender)
      ..writeByte(6)
      ..write(obj.image)
      ..writeByte(7)
      ..write(obj.originName)
      ..writeByte(8)
      ..write(obj.locationName)
      ..writeByte(9)
      ..write(obj.customName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalCharacterModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
