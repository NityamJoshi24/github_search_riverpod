import 'package:dio/dio.dart';

import '../core/exceptions/app_exception.dart';
import '../models/github_repo.dart';
import '../models/github_user.dart';

class GithubRepository {
  final Dio _dio;

  GithubRepository(this._dio);

  static const String baseUrl = 'https://api.github.com';

  Future<List<GithubUser>> searchUsers(String query) async {
    try {
      final response = await _dio.get('$baseUrl/search/users?q=$query');

      if (response.data == null || response.data['items'] == null) {
        throw ApiException('Invalid response format', 'INVALID_RESPONSE');
      }

      final items = response.data['items'] as List;

      return items.map((e) => GithubUser.fromJson(e)).toList();
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      if (e is AppException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  Future<GithubUser> fetchUser(String username) async {
    try {
      final response = await _dio.get('$baseUrl/users/$username');
      if (response.data == null) {
        throw ApiException('Invalid response format', 'INVALID_RESPONSE');
      }
      return GithubUser.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      if (e is AppException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  Future<List<GithubRepo>> fetchRepos(String username) async {
    try {
      final response = await _dio.get(
        '$baseUrl/users/$username/repos?sort=stars',
      );
      if (response.data == null || response.data is! List) {
        throw ApiException('Invalid response format', 'INVALID_RESPONSE');
      }
      return (response.data as List)
          .map((e) => GithubRepo.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      if (e is AppException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  AppException _handleDioException(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return NetworkException();
    }

    if (e.response != null) {
      final status = e.response?.statusCode;
      if (status == 403) return RateLimitException();
      if (status == 404) return UserNotFoundException();
      return ApiException('API Error: $status', status.toString());
    }

    return UnknownException(e.message ?? 'An unknown error occurred');
  }
}
