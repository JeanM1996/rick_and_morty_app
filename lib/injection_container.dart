import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

import 'core/localization/cubit/locale_cubit.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'core/utils/constants.dart';
import 'features/characters/data/datasources/character_remote_data_source.dart';
import 'features/characters/data/repositories/character_repository_impl.dart';
import 'features/characters/domain/repositories/character_repository.dart';
import 'features/characters/domain/usecases/get_characters.dart';
import 'features/characters/domain/usecases/search_characters.dart';
import 'features/characters/presentation/cubit/api_cubit.dart';
import 'features/favorites/data/datasources/favorite_local_data_source.dart';
import 'features/favorites/data/models/local_character_model.dart';
import 'features/favorites/data/repositories/favorite_repository_impl.dart';
import 'features/favorites/domain/repositories/favorite_repository.dart';
import 'features/favorites/presentation/cubit/preference_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Characters
  // Cubit
  sl.registerFactory(
    () => ApiCubit(getCharacters: sl(), searchCharacters: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetCharacters(sl()));
  sl.registerLazySingleton(() => SearchCharacters(sl()));

  // Repository
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDataSourceImpl(dio: sl()),
  );

  // Core
  sl.registerLazySingleton(() => Dio());

  // Features - Favorites
  // Cubit
  sl.registerFactory(() => PreferenceCubit(repository: sl()));

  // Repository
  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(localDataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<FavoriteLocalDataSource>(
    () => FavoriteLocalDataSourceImpl(box: sl()),
  );

  // External - Hive Box
  final box = await Hive.openBox<LocalCharacterModel>(
    AppConstants.favoritesBoxName,
  );
  sl.registerLazySingleton(() => box);

  // Localization
  sl.registerFactory(() => LocaleCubit());
  sl.registerFactory(() => ThemeCubit());
}
