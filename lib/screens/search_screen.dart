import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/core/exceptions/app_exception.dart';
import 'package:github_riverpod/core/validators/search_validator.dart';
import 'package:github_riverpod/providers/favourite_provider.dart';
import 'package:github_riverpod/providers/search_provider.dart';
import 'package:go_router/go_router.dart';

import '../widgets/user_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final debouncedQueryAsync = ref.watch(debouncedQueryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Github Explorer'),
        actions: [
          Consumer(
            builder: (context, ref, _) {
              final count = ref.watch(favoritesCountProvider);
              return IconButton(
                onPressed: () => context.push('/favorites'),
                icon: Badge(
                  label: Text('$count'),
                  child: const Icon(Icons.favorite),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Search Github Users...',
                border: const OutlineInputBorder(),
                errorText: SearchValidator.validate(
                  ref.watch(searchQueryProvider),
                ),
                suffixIcon: ref.watch(searchQueryProvider).isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          ref.read(searchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
            ),
          ),
          Expanded(
            child: debouncedQueryAsync.when(
              data: (debouncedQuery) {
                if (debouncedQuery.isEmpty) {
                  return const Center(child: Text('Start typing to search...'));
                }

                final result = ref.watch(searchUsersProvider(debouncedQuery));

                return result.when(
                  data: (users) {
                    if (users.isEmpty) {
                      return const Center(child: Text('No Users Found'));
                    }

                    return ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        return UserCard(
                          user: user,
                          onTap: () => context.push('/profile/${user.login}'),
                        );
                      },
                    );
                  },
                  error: (error, _) => _ErrorDisplay(error: error),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                );
              },
              error: (e, _) => _ErrorDisplay(error: e),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorDisplay extends StatelessWidget {
  final Object error;
  const _ErrorDisplay({required this.error});

  @override
  Widget build(BuildContext context) {
    String message = error.toString();
    IconData icon = Icons.error_outline;

    if (error is NetworkException) {
      icon = Icons.wifi_off;
      message = 'No internet connection. Please check your data or Wi-Fi.';
    } else if (error is RateLimitException) {
      icon = Icons.timer_outlined;
    } else if (error is ValidationException) {
      icon = Icons.info_outline;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
