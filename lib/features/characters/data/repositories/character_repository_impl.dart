import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/character_remote_data_source.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;

  CharacterRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Character>>> getCharacters({
    int page = 1,
    String? status,
    String? gender,
  }) async {
    try {
      final remoteCharacters = await remoteDataSource.getCharacters(
        page,
        status: status,
        gender: gender,
      );
      return Right(remoteCharacters);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Character>>> searchCharacters(
    String query,
  ) async {
    try {
      final remoteCharacters = await remoteDataSource.searchCharacters(query);
      return Right(remoteCharacters);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
