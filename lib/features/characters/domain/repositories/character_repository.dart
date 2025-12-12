import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/character.dart';

abstract class CharacterRepository {
  Future<Either<Failure, List<Character>>> getCharacters({
    int page = 1,
    String? status,
    String? gender,
  });
  Future<Either<Failure, List<Character>>> searchCharacters(String query);
}
