import 'package:dio/dio.dart';
import 'package:mockito/annotations.dart';
import 'package:rick_and_morty_app/features/characters/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_app/features/characters/domain/repositories/character_repository.dart';
import 'package:rick_and_morty_app/features/characters/domain/usecases/get_characters.dart';
import 'package:rick_and_morty_app/features/characters/domain/usecases/search_characters.dart';

@GenerateMocks(
  [
    Dio,
    CharacterRemoteDataSource,
    CharacterRepository,
    GetCharacters,
    SearchCharacters,
  ],
)
void main() {}
