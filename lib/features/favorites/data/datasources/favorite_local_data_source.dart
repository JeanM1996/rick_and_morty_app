import 'package:hive/hive.dart';

import '../../../../core/errors/failures.dart';
import '../models/local_character_model.dart';

abstract class FavoriteLocalDataSource {
  Future<List<LocalCharacterModel>> getFavorites();
  Future<void> saveFavorite(LocalCharacterModel character);
  Future<void> deleteFavorite(int id);
  Future<LocalCharacterModel?> getFavorite(int id);
}

class FavoriteLocalDataSourceImpl implements FavoriteLocalDataSource {
  final Box<LocalCharacterModel> box;

  FavoriteLocalDataSourceImpl({required this.box});

  @override
  Future<List<LocalCharacterModel>> getFavorites() async {
    try {
      return box.values.toList();
    } catch (e) {
      throw CacheFailure(e.toString());
    }
  }

  @override
  Future<void> saveFavorite(LocalCharacterModel character) async {
    try {
      await box.put(character.id, character);
    } catch (e) {
      throw CacheFailure(e.toString());
    }
  }

  @override
  Future<void> deleteFavorite(int id) async {
    try {
      await box.delete(id);
    } catch (e) {
      throw CacheFailure(e.toString());
    }
  }

  @override
  Future<LocalCharacterModel?> getFavorite(int id) async {
    try {
      return box.get(id);
    } catch (e) {
      throw CacheFailure(e.toString());
    }
  }
}
