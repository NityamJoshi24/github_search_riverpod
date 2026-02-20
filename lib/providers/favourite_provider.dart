import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/github_user.dart';

final favouritesProvider = NotifierProvider<FavoritesNotifier, List<GithubUser>>(FavoritesNotifier.new);

class FavoritesNotifier extends Notifier<List<GithubUser>> {
  @override
  List<GithubUser> build() {
    return [];
  }

  bool isFavorite(String username) {
    return state.any((u) => u.login == username);
  }

  void add(GithubUser user) {
    if(state.any((u) => u.login == user.login)) return;
    state = [...state, user];
  }

  void remove(GithubUser user) {
    state = state.where((u) => u.login != user.login).toList();
  }
}

final favoritesCountProvider = Provider<int>((ref) {
  return ref.watch(favouritesProvider).length;
});