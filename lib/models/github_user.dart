import 'package:freezed_annotation/freezed_annotation.dart';
part 'github_user.freezed.dart';
part 'github_user.g.dart';


@freezed
class GithubUser with _$GithubUser {
  const factory GithubUser({
    required String login,
    required String avatar_url,
    String? name,
    String? bio,
    String? location,
    String? company,
    int? followers,
    int? following,
    int? public_repos,
}) = _GithubUser;

  factory GithubUser.fromJson(Map<String, dynamic> json) => _$GithubUserFromJson(json);
}