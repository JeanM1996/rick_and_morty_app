import 'package:equatable/equatable.dart';

import '../../data/models/local_character_model.dart';

abstract class PreferenceState extends Equatable {
  const PreferenceState();

  @override
  List<Object> get props => [];
}

class PreferenceInitial extends PreferenceState {}

class PreferenceLoading extends PreferenceState {}

class PreferenceLoaded extends PreferenceState {
  final List<LocalCharacterModel> favorites;

  const PreferenceLoaded({required this.favorites});

  @override
  List<Object> get props => [favorites];
}

class PreferenceError extends PreferenceState {
  final String message;

  const PreferenceError(this.message);

  @override
  List<Object> get props => [message];
}
