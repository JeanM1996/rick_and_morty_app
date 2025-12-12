import 'package:dio/dio.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/utils/constants.dart';
import '../models/character_model.dart';

abstract class CharacterRemoteDataSource {
  Future<List<CharacterModel>> getCharacters(
    int page, {
    String? status,
    String? gender,
  });
  Future<List<CharacterModel>> searchCharacters(String query);
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final Dio dio;

  CharacterRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CharacterModel>> getCharacters(
    int page, {
    String? status,
    String? gender,
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {'page': page};
      if (status != null) queryParameters['status'] = status;
      if (gender != null) queryParameters['gender'] = gender;

      final response = await dio.get(
        AppConstants.baseUrl + AppConstants.charactersEndpoint,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200) {
        final List results = response.data['results'];
        return results.map((e) => CharacterModel.fromJson(e)).toList();
      } else {
        throw ServerFailure('Server Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return [];
      }
      throw ServerFailure(e.message ?? 'Unknown Error');
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<CharacterModel>> searchCharacters(String query) async {
    try {
      final response = await dio.get(
        AppConstants.baseUrl + AppConstants.charactersEndpoint,
        queryParameters: {'name': query},
      );

      if (response.statusCode == 200) {
        final List results = response.data['results'];
        return results.map((e) => CharacterModel.fromJson(e)).toList();
      } else {
        throw ServerFailure('Server Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return [];
      }
      throw ServerFailure(e.message ?? 'Unknown Error');
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
