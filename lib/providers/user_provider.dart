import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/core/exceptions/app_exception.dart';
import 'package:github_riverpod/repositories/github_repository.dart';

import '../models/github_repo.dart';
import '../models/github_user.dart';

final dioProvider = Provider((ref) => Dio());

final githubRepositoryProvider = Provider<GithubRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return GithubRepository(dio);
});

final userDetailProvider = FutureProvider.autoDispose
    .family<GithubUser, String>((ref, username) async {
      if (username.isEmpty) {
        throw ValidationException('Username cannot be empty');
      }
      final repo = ref.watch(githubRepositoryProvider);
      return repo.fetchUser(username);
    });

final userReposProvider = FutureProvider.autoDispose
    .family<List<GithubRepo>, String>((ref, username) async {
      if (username.isEmpty) {
        throw ValidationException('Username cannot be empty');
      }
      final repo = ref.watch(githubRepositoryProvider);
      return repo.fetchRepos(username);
    });

final sortedReposProvider = Provider.family<List<GithubRepo>, List<GithubRepo>>(
  (ref, repos) {
    final sorted = [...repos];
    sorted.sort((a, b) => b.stargazers_count.compareTo(a.stargazers_count));
    return sorted;
  },
);
