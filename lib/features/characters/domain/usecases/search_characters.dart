import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';

class SearchCharacters
    implements UseCase<List<Character>, SearchCharactersParams> {
  final CharacterRepository repository;

  SearchCharacters(this.repository);

  @override
  Future<Either<Failure, List<Character>>> call(
    SearchCharactersParams params,
  ) async {
    return await repository.searchCharacters(params.query);
  }
}

class SearchCharactersParams extends Equatable {
  final String query;

  const SearchCharactersParams({required this.query});

  @override
  List<Object> get props => [query];
}
