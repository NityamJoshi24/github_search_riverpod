import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:github_riverpod/screens/favourite_screen.dart';
import 'package:github_riverpod/screens/profile_screen.dart';
import 'package:github_riverpod/screens/search_screen.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

final _router = GoRouter(routes: [
  GoRoute(path: '/', builder: (context, state) => SearchScreen()),
  GoRoute(path: '/profile/:username', builder: (context, state) {
    final username = state.pathParameters['username']!;
    return ProfileScreen(username: username);
  }),
  GoRoute(path: '/favorites', builder: (context, state) => FavouriteScreen()),
]);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Github Explorer',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
    );
  }
}
