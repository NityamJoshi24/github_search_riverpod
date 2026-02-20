import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/models/github_user.dart';
import 'package:github_riverpod/providers/user_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final debouncedQueryProvider = FutureProvider<String>((ref) async {
  final query = ref.watch(searchQueryProvider);

  await Future.delayed(Duration(milliseconds: 300));
  return query;
});

final searchUsersProvider =
FutureProvider.family<List<GithubUser>, String>((ref, query) async {

  // Guard: prevent API call if invalid
  if (query.isEmpty || query.length < 3) {
    return [];
  }

  final repo = ref.watch(githubRepositoryProvider);

  return repo.searchUsers(query);
});