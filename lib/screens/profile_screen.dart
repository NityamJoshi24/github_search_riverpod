import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/providers/favourite_provider.dart';
import 'package:github_riverpod/providers/user_provider.dart';

import '../widgets/repo_card.dart';

class ProfileScreen extends ConsumerWidget{
  final String username;

  ProfileScreen({super.key,required this.username});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userDetailProvider(username));
    final reposAsync = ref.watch(userReposProvider(username));

    return Scaffold(
      appBar: AppBar(title: Text(username),),
      body: userAsync.when(
          data: (user) {
            final isFav = ref.watch(
              favouritesProvider.select(
                    (list) => list.any((u) => u.login == user.login),
              ),
            );

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(user.avatar_url),
                      ),
                      SizedBox(width: 16,),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.name ?? user.login,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text('@${user.login}'),
                          if(user.bio != null)
                            Text(user.bio!),
                        ],
                      ))
                    ],
                  ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 16,
                    children: [
                      _stat('Followers', user.followers),
                      _stat('Following', user.following),
                      _stat('Repos', user.public_repos),
                    ],
                  ),
                  ),
                  SizedBox(height: 16,),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final notifier = ref.read(favouritesProvider.notifier);

                        if (isFav) {
                          notifier.remove(user);
                        } else {
                          notifier.add(user);
                        }
                      },
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : null,
                      ),
                      label: Text(
                        isFav ? 'Remove from Favorites' : 'Add to Favorites',
                      ),
                    ),
                  ),
                  SizedBox(height: 8,),
                  reposAsync.when(
                    data: (repos) {
                      if (repos.isEmpty) {
                        return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Text("No repositories found"),
                            ));
                      }

                      final sortedRepos =
                      ref.watch(sortedReposProvider(repos));

                      return ListView.builder(
                        shrinkWrap: true,
                        physics:
                        const NeverScrollableScrollPhysics(),
                        itemCount: sortedRepos.length,
                        itemBuilder: (context, index) {
                          return RepoCard(
                              repo: sortedRepos[index]);
                        },
                      );
                    },
                    loading: () => const Center(
                        child: CircularProgressIndicator()),
                    error: (e, _) =>
                        Center(child: Text(e.toString())),
                  ),
                ],
              ),
            );
          },
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (error, _) {
          if (error.toString().contains('403')) {
            return const Center(
                child: Text(
                    "GitHub rate limit exceeded. Try later."));
          }
          return Center(child: Text(error.toString()));
        },
      ),
    );
  }

  Widget _stat(String label,int? value) {
    return Column(
      children: [
        Text(value?.toString() ?? '-',
        style: TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold,
        ),
        ),
        Text(label),
      ],
    );
  }
}