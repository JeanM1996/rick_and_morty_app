import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/local_character_model.dart';
import '../../domain/repositories/favorite_repository.dart';
import 'preference_state.dart';

class PreferenceCubit extends Cubit<PreferenceState> {
  final FavoriteRepository repository;

  PreferenceCubit({required this.repository}) : super(PreferenceInitial());

  Future<void> loadFavorites() async {
    emit(PreferenceLoading());
    final result = await repository.getFavorites();
    result.fold(
      (failure) => emit(PreferenceError(failure.message)),
      (favorites) => emit(PreferenceLoaded(favorites: favorites)),
    );
  }

  Future<void> saveFavorite(LocalCharacterModel character) async {
    // Optimistic update or reload? Reload is safer for now.
    final result = await repository.saveFavorite(character);
    result.fold(
      (failure) => emit(PreferenceError(failure.message)),
      (_) => loadFavorites(),
    );
  }

  Future<void> deleteFavorite(int id) async {
    final result = await repository.deleteFavorite(id);
    result.fold(
      (failure) => emit(PreferenceError(failure.message)),
      (_) => loadFavorites(),
    );
  }
}
