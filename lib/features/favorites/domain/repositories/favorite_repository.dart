import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../data/models/local_character_model.dart';

abstract class FavoriteRepository {
  Future<Either<Failure, List<LocalCharacterModel>>> getFavorites();
  Future<Either<Failure, void>> saveFavorite(LocalCharacterModel character);
  Future<Either<Failure, void>> deleteFavorite(int id);
  Future<Either<Failure, LocalCharacterModel?>> getFavorite(int id);
}
