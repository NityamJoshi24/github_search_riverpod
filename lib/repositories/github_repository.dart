import 'package:dio/dio.dart';

import '../models/github_repo.dart';
import '../models/github_user.dart';

class GithubRepository {
  final Dio _dio;

  GithubRepository(this._dio);

  static const String baseUrl = 'https://api.github.com';

  Future<List<GithubUser>> searchUsers(String query) async {
    try {
      final response =
      await _dio.get('$baseUrl/search/users?q=$query');

      final items = response.data['items'] as List;

      return items
          .map((e) => GithubUser.fromJson(e))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        throw Exception("RATE_LIMIT");
      }
      if (e.response?.statusCode == 404) {
        return [];
      }
      rethrow;
    }
  }

  Future<GithubUser> fetchUser(String username) async {
    final response =
    await _dio.get('$baseUrl/users/$username');
    return GithubUser.fromJson(response.data);
  }

  Future<List<GithubRepo>> fetchRepos(String username) async {
    final response =
    await _dio.get('$baseUrl/users/$username/repos?sort=stars');
    return (response.data as List)
        .map((e) => GithubRepo.fromJson(e))
        .toList();
  }
}