import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/core/exceptions/app_exception.dart';
import 'package:github_riverpod/core/validators/search_validator.dart';
import 'package:github_riverpod/models/github_user.dart';
import 'package:github_riverpod/providers/user_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final debouncedQueryProvider = FutureProvider<String>((ref) async {
  final query = ref.watch(searchQueryProvider);

  await Future.delayed(Duration(milliseconds: 300));
  return query;
});

final searchUsersProvider = FutureProvider.family<List<GithubUser>, String>((
  ref,
  query,
) async {
  // Guard: validate query
  final validationError = SearchValidator.validate(query);
  if (validationError != null) {
    if (query.isEmpty) return []; // Don't throw for empty search
    throw ValidationException(validationError);
  }

  final repo = ref.watch(githubRepositoryProvider);

  return repo.searchUsers(query);
});
