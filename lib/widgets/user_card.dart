import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/github_user.dart';

class UserCard extends StatelessWidget {
  final GithubUser user;
  final VoidCallback onTap;

  const UserCard({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(user.avatar_url),
        ),
        title: Text(user.login),
        subtitle: Text('Tap to view profile'),
        trailing: Icon(Icons.arrow_forward_ios, size: 16,),
        onTap: onTap,
      ),
    );
  }
}
