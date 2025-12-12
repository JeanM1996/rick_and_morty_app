import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:rick_and_morty_app/core/errors/failures.dart';
import 'package:rick_and_morty_app/core/utils/constants.dart';
import 'package:rick_and_morty_app/features/characters/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_app/features/characters/data/models/character_model.dart';

import '../../../../helpers/test_helper.mocks.dart';

void main() {
  late CharacterRemoteDataSourceImpl dataSource;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    dataSource = CharacterRemoteDataSourceImpl(dio: mockDio);
  });

  group('getCharacters', () {
    final tCharacterModelList = [
      const CharacterModel(
        id: 1,
        name: 'Rick Sanchez',
        status: 'Alive',
        species: 'Human',
        type: '',
        gender: 'Male',
        image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        originName: 'Earth (C-137)',
        locationName: 'Citadel of Ricks',
      )
    ];

    test(
      'should return List<CharacterModel> when the response code is 200',
      () async {
        // arrange
        when(mockDio.get(
          any,
          queryParameters: anyNamed('queryParameters'),
        )).thenAnswer(
          (_) async => Response(
            data: {
              'results': [
                {
                  "id": 1,
                  "name": "Rick Sanchez",
                  "status": "Alive",
                  "species": "Human",
                  "type": "",
                  "gender": "Male",
                  "origin": {
                    "name": "Earth (C-137)",
                    "url": "https://rickandmortyapi.com/api/location/1"
                  },
                  "location": {
                    "name": "Citadel of Ricks",
                    "url": "https://rickandmortyapi.com/api/location/3"
                  },
                  "image":
                      "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
                  "episode": [
                    "https://rickandmortyapi.com/api/episode/1",
                    "https://rickandmortyapi.com/api/episode/2"
                  ],
                  "url": "https://rickandmortyapi.com/api/character/1",
                  "created": "2017-11-04T18:48:46.250Z"
                }
              ]
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );
        // act
        final result = await dataSource.getCharacters(1);
        // assert
        expect(result, equals(tCharacterModelList));
      },
    );

    test(
      'should throw ServerFailure when the response code is not 200',
      () async {
        // arrange
        when(mockDio.get(
          any,
          queryParameters: anyNamed('queryParameters'),
        )).thenAnswer(
          (_) async => Response(
            data: 'Something went wrong',
            statusCode: 404,
            requestOptions: RequestOptions(path: ''),
          ),
        );
        // act
        final call = dataSource.getCharacters;
        // assert
        expect(() => call(1), throwsA(const TypeMatcher<ServerFailure>()));
      },
    );
  });

  group('searchCharacters', () {
    final tCharacterModelList = [
      const CharacterModel(
        id: 1,
        name: 'Rick Sanchez',
        status: 'Alive',
        species: 'Human',
        type: '',
        gender: 'Male',
        image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        originName: 'Earth (C-137)',
        locationName: 'Citadel of Ricks',
      )
    ];

    test(
      'should return List<CharacterModel> when the response code is 200',
      () async {
        // arrange
        when(mockDio.get(
          any,
          queryParameters: anyNamed('queryParameters'),
        )).thenAnswer(
          (_) async => Response(
            data: {
              'results': [
                {
                  "id": 1,
                  "name": "Rick Sanchez",
                  "status": "Alive",
                  "species": "Human",
                  "type": "",
                  "gender": "Male",
                  "origin": {
                    "name": "Earth (C-137)",
                    "url": "https://rickandmortyapi.com/api/location/1"
                  },
                  "location": {
                    "name": "Citadel of Ricks",
                    "url": "https://rickandmortyapi.com/api/location/3"
                  },
                  "image":
                      "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
                  "episode": [
                    "https://rickandmortyapi.com/api/episode/1",
                    "https://rickandmortyapi.com/api/episode/2"
                  ],
                  "url": "https://rickandmortyapi.com/api/character/1",
                  "created": "2017-11-04T18:48:46.250Z"
                }
              ]
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );
        // act
        final result = await dataSource.searchCharacters('Rick');
        // assert
        expect(result, equals(tCharacterModelList));
      },
    );
  });
}
