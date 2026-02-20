import 'package:flutter/material.dart';
import '../models/github_repo.dart';

class RepoCard extends StatelessWidget {
  final GithubRepo repo;

  const RepoCard({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(repo.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (repo.description != null)
              Text(repo.description!),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, size: 16),
                const SizedBox(width: 4),
                Text(repo.stargazers_count.toString()),
                const SizedBox(width: 16),
                if (repo.language != null)
                  Text(repo.language!),
              ],
            )
          ],
        ),
      ),
    );
  }
}