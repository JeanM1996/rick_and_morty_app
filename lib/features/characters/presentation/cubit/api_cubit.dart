import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_characters.dart';
import '../../domain/usecases/search_characters.dart';
import 'api_state.dart';

class ApiCubit extends Cubit<ApiState> {
  final GetCharacters getCharacters;
  final SearchCharacters searchCharacters;
  int _currentPage = 1;
  bool _isFetching = false;

  ApiCubit({required this.getCharacters, required this.searchCharacters})
    : super(ApiInitial());

  Future<void> loadCharacters({
    bool reset = false,
    String? status,
    String? gender,
  }) async {
    if (_isFetching) return;

    String? currentStatus = status;
    String? currentGender = gender;

    // Keep existing filters if not resetting and not providing new ones
    if (!reset && state is ApiLoaded) {
      final loadedState = state as ApiLoaded;
      currentStatus ??= loadedState.status;
      currentGender ??= loadedState.gender;
    }

    if (reset) {
      _currentPage = 1;
      emit(ApiLoading());
    }

    _isFetching = true;
    final result = await getCharacters(
      GetCharactersParams(
        page: _currentPage,
        status: currentStatus,
        gender: currentGender,
      ),
    );
    _isFetching = false;

    result.fold((failure) => emit(ApiError(failure.message)), (characters) {
      if (characters.isEmpty) {
        if (state is ApiLoaded) {
          final loadedState = state as ApiLoaded;
          emit(
            ApiLoaded(
              characters: loadedState.characters,
              hasReachedMax: true,
              status: currentStatus,
              gender: currentGender,
            ),
          );
        } else {
          emit(
            ApiLoaded(
              characters: const [],
              status: currentStatus,
              gender: currentGender,
            ),
          );
        }
      } else {
        _currentPage++;
        if (state is ApiLoaded && !reset) {
          final loadedState = state as ApiLoaded;
          emit(
            ApiLoaded(
              characters: loadedState.characters + characters,
              status: currentStatus,
              gender: currentGender,
            ),
          );
        } else {
          emit(
            ApiLoaded(
              characters: characters,
              status: currentStatus,
              gender: currentGender,
            ),
          );
        }
      }
    });
  }

  Future<void> search(String query) async {
    emit(ApiLoading());
    final result = await searchCharacters(SearchCharactersParams(query: query));
    result.fold(
      (failure) => emit(ApiError(failure.message)),
      (characters) =>
          emit(ApiLoaded(characters: characters, hasReachedMax: true)),
    );
  }
}
