import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:rick_and_morty_app/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_app/features/characters/domain/usecases/get_characters.dart';

import '../../../../helpers/test_helper.mocks.dart';

void main() {
  late GetCharacters usecase;
  late MockCharacterRepository mockCharacterRepository;

  setUp(() {
    mockCharacterRepository = MockCharacterRepository();
    usecase = GetCharacters(mockCharacterRepository);
  });

  const tCharacter = Character(
    id: 1,
    name: 'Rick Sanchez',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Male',
    image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
    originName: 'Earth (C-137)',
    locationName: 'Citadel of Ricks',
  );

  final tCharacterList = [tCharacter];

  test(
    'should get list of characters from the repository',
    () async {
      // arrange
      when(mockCharacterRepository.getCharacters(
        page: anyNamed('page'),
        status: anyNamed('status'),
        gender: anyNamed('gender'),
      )).thenAnswer((_) async => Right(tCharacterList));
      // act
      final result = await usecase(const GetCharactersParams(page: 1));
      // assert
      expect(result, Right(tCharacterList));
      verify(mockCharacterRepository.getCharacters(page: 1));
      verifyNoMoreInteractions(mockCharacterRepository);
    },
  );
}
