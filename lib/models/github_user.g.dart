// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'github_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GithubUserImpl _$$GithubUserImplFromJson(Map<String, dynamic> json) =>
    _$GithubUserImpl(
      login: json['login'] as String,
      avatar_url: json['avatar_url'] as String,
      name: json['name'] as String?,
      bio: json['bio'] as String?,
      location: json['location'] as String?,
      company: json['company'] as String?,
      followers: (json['followers'] as num?)?.toInt(),
      following: (json['following'] as num?)?.toInt(),
      public_repos: (json['public_repos'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$GithubUserImplToJson(_$GithubUserImpl instance) =>
    <String, dynamic>{
      'login': instance.login,
      'avatar_url': instance.avatar_url,
      'name': instance.name,
      'bio': instance.bio,
      'location': instance.location,
      'company': instance.company,
      'followers': instance.followers,
      'following': instance.following,
      'public_repos': instance.public_repos,
    };
