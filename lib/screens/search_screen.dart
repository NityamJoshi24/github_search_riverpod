import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/providers/favourite_provider.dart';
import 'package:github_riverpod/providers/search_provider.dart';
import 'package:go_router/go_router.dart';

import '../widgets/user_card.dart';

class SearchScreen extends ConsumerWidget{
  SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(searchQueryProvider);
    final debouncedQueryAsync = ref.watch(debouncedQueryProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Github Explorer'),
      actions: [
        Consumer(builder: (context, ref, _) {
          final count = ref.watch(favoritesCountProvider);
          return IconButton(onPressed: () => context.push('/favorites'), icon: Badge(
            label: Text('$count'),
            child: Icon(Icons.favorite),
          ));
        }),
      ],
      ),
      body: Column(
        children: [
          Padding(padding: EdgeInsets.all(16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search Github Users...',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              ref.read(searchQueryProvider.notifier).state = value;
            },
          ),
          ),
          Expanded(
              child: debouncedQueryAsync.when(
                  data: (debouncedQuery) {
                    if(!_isValidQuery(debouncedQuery)) {
                      return Center(
                        child: Text('Enter at least 3 valid characters'),
                      );
                    }

                    final result = ref.watch(searchUsersProvider(debouncedQuery));

                    return result.when(
                        data: (users) {
                          if(users.isEmpty) {
                            return Center(child: Text('No Users Found'),);
                          }

                          return ListView.builder(
                              itemCount: users.length,
                              itemBuilder: (context, index) {
                                final user = users[index];
                                return UserCard(
                                  user: user,
                                  onTap: () => context.push('/profile/${user.login}'),
                                );
                              }
                          );
                        },
                        error: (error, _) {
                          if(error.toString().contains('403')) {
                            return Center(
                              child: Text('Github rate limit exceeded. Try again later'),
                            );
                          }

                          return Center(child: Text(error.toString()),);
                        },
                        loading: () => Center(child: CircularProgressIndicator(),));

          }, error: (e, _) {
                    debugPrint(e.toString());
                    return Center(child: Text(e.toString()),);
              },
                  loading: () => Center(child: CircularProgressIndicator(),)
              ))
        ],
      ),
    );
  }


  bool _isValidQuery(String query) {
    if(query.isEmpty) return false;
    if(query.length < 3) return false;

    final regex = RegExp(r'^[a-zA-Z0-9-]+$');
    return regex.hasMatch(query);
  }
}