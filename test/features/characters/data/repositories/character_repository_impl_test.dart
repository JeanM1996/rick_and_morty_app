import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:rick_and_morty_app/core/errors/failures.dart';
import 'package:rick_and_morty_app/features/characters/data/models/character_model.dart';
import 'package:rick_and_morty_app/features/characters/data/repositories/character_repository_impl.dart';
import 'package:rick_and_morty_app/features/characters/domain/entities/character.dart';

import '../../../../helpers/test_helper.mocks.dart';

void main() {
  late CharacterRepositoryImpl repository;
  late MockCharacterRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockCharacterRemoteDataSource();
    repository = CharacterRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
    );
  });

  const tCharacterModel = CharacterModel(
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

  final tCharacter = tCharacterModel;
  final tCharacterModelList = [tCharacterModel];
  final List<Character> tCharacterList = tCharacterModelList;

  group('getCharacters', () {
    test(
      'should return remote data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          mockRemoteDataSource.getCharacters(
            any,
            status: anyNamed('status'),
            gender: anyNamed('gender'),
          ),
        ).thenAnswer((_) async => tCharacterModelList);
        // act
        final result = await repository.getCharacters(page: 1);
        // assert
        verify(mockRemoteDataSource.getCharacters(1));
        expect(result, equals(Right(tCharacterList)));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
      () async {
        // arrange
        when(
          mockRemoteDataSource.getCharacters(
            any,
            status: anyNamed('status'),
            gender: anyNamed('gender'),
          ),
        ).thenThrow(ServerFailure('Server Failure'));
        // act
        final result = await repository.getCharacters(page: 1);
        // assert
        verify(mockRemoteDataSource.getCharacters(1));
        expect(result, equals(Left(ServerFailure('Server Failure'))));
      },
    );
  });

  group('searchCharacters', () {
    const tQuery = 'Rick';

    test(
      'should return remote data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          mockRemoteDataSource.searchCharacters(any),
        ).thenAnswer((_) async => tCharacterModelList);
        // act
        final result = await repository.searchCharacters(tQuery);
        // assert
        verify(mockRemoteDataSource.searchCharacters(tQuery));
        expect(result, equals(Right(tCharacterList)));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
      () async {
        // arrange
        when(
          mockRemoteDataSource.searchCharacters(any),
        ).thenThrow(ServerFailure('Server Failure'));
        // act
        final result = await repository.searchCharacters(tQuery);
        // assert
        verify(mockRemoteDataSource.searchCharacters(tQuery));
        expect(result, equals(Left(ServerFailure('Server Failure'))));
      },
    );
  });
}
