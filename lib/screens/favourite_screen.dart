import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/providers/favourite_provider.dart';
import 'package:github_riverpod/widgets/user_card.dart';
import 'package:go_router/go_router.dart';

class FavouriteScreen extends ConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favouritesProvider);
    final count = ref.watch(favoritesCountProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Favourites ${count}'),),
      body: favorites.isEmpty
      ? Center(child: Text('No Favourites yet'),)
      : ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final user = favorites[index];
            return UserCard(user: user, onTap: () => context.push('/profile/${user.login}'));
          }
      ),
    );
  }
}
