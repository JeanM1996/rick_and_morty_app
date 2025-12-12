import 'package:equatable/equatable.dart';

import '../../domain/entities/character.dart';

abstract class ApiState extends Equatable {
  const ApiState();

  @override
  List<Object?> get props => [];
}

class ApiInitial extends ApiState {}

class ApiLoading extends ApiState {}

class ApiLoaded extends ApiState {
  final List<Character> characters;
  final bool hasReachedMax;
  final String? status;
  final String? gender;

  const ApiLoaded({
    required this.characters,
    this.hasReachedMax = false,
    this.status,
    this.gender,
  });

  @override
  List<Object?> get props => [characters, hasReachedMax, status, gender];
}

class ApiError extends ApiState {
  final String message;

  const ApiError(this.message);

  @override
  List<Object?> get props => [message];
}
