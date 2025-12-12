import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:rick_and_morty_app/core/errors/failures.dart';
import 'package:rick_and_morty_app/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_app/features/characters/presentation/cubit/api_cubit.dart';
import 'package:rick_and_morty_app/features/characters/presentation/cubit/api_state.dart';

import '../../../../helpers/test_helper.mocks.dart';

void main() {
  late ApiCubit cubit;
  late MockGetCharacters mockGetCharacters;
  late MockSearchCharacters mockSearchCharacters;

  setUp(() {
    mockGetCharacters = MockGetCharacters();
    mockSearchCharacters = MockSearchCharacters();
    cubit = ApiCubit(
      getCharacters: mockGetCharacters,
      searchCharacters: mockSearchCharacters,
    );
  });

  tearDown(() {
    cubit.close();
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

  test('initial state should be ApiInitial', () {
    expect(cubit.state, ApiInitial());
  });

  group('loadCharacters', () {
    blocTest<ApiCubit, ApiState>(
      'emits [ApiLoading, ApiLoaded] when data is gotten successfully',
      build: () {
        when(mockGetCharacters(any))
            .thenAnswer((_) async => Right(tCharacterList));
        return cubit;
      },
      act: (cubit) => cubit.loadCharacters(reset: true),
      expect: () => [
        ApiLoading(),
        ApiLoaded(characters: tCharacterList),
      ],
      verify: (_) {
        verify(mockGetCharacters(any));
      },
    );

    blocTest<ApiCubit, ApiState>(
      'emits [ApiLoading, ApiError] when getting data fails',
      build: () {
        when(mockGetCharacters(any))
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.loadCharacters(reset: true),
      expect: () => [
        ApiLoading(),
        const ApiError('Server Failure'),
      ],
      verify: (_) {
        verify(mockGetCharacters(any));
      },
    );
  });

  group('search', () {
    const tQuery = 'Rick';

    blocTest<ApiCubit, ApiState>(
      'emits [ApiLoading, ApiLoaded] when data is gotten successfully',
      build: () {
        when(mockSearchCharacters(any))
            .thenAnswer((_) async => Right(tCharacterList));
        return cubit;
      },
      act: (cubit) => cubit.search(tQuery),
      expect: () => [
        ApiLoading(),
        ApiLoaded(characters: tCharacterList, hasReachedMax: true),
      ],
      verify: (_) {
        verify(mockSearchCharacters(any));
      },
    );

    blocTest<ApiCubit, ApiState>(
      'emits [ApiLoading, ApiError] when getting data fails',
      build: () {
        when(mockSearchCharacters(any))
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.search(tQuery),
      expect: () => [
        ApiLoading(),
        const ApiError('Server Failure'),
      ],
      verify: (_) {
        verify(mockSearchCharacters(any));
      },
    );
  });
}
