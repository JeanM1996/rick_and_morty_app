import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';

class GetCharacters implements UseCase<List<Character>, GetCharactersParams> {
  final CharacterRepository repository;

  GetCharacters(this.repository);

  @override
  Future<Either<Failure, List<Character>>> call(
    GetCharactersParams params,
  ) async {
    return await repository.getCharacters(
      page: params.page,
      status: params.status,
      gender: params.gender,
    );
  }
}

class GetCharactersParams extends Equatable {
  final int page;
  final String? status;
  final String? gender;

  const GetCharactersParams({this.page = 1, this.status, this.gender});

  @override
  List<Object?> get props => [page, status, gender];
}
