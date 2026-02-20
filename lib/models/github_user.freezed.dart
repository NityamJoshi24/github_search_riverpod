// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'github_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GithubUser _$GithubUserFromJson(Map<String, dynamic> json) {
  return _GithubUser.fromJson(json);
}

/// @nodoc
mixin _$GithubUser {
  String get login => throw _privateConstructorUsedError;
  String get avatar_url => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get company => throw _privateConstructorUsedError;
  int? get followers => throw _privateConstructorUsedError;
  int? get following => throw _privateConstructorUsedError;
  int? get public_repos => throw _privateConstructorUsedError;

  /// Serializes this GithubUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GithubUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GithubUserCopyWith<GithubUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GithubUserCopyWith<$Res> {
  factory $GithubUserCopyWith(
    GithubUser value,
    $Res Function(GithubUser) then,
  ) = _$GithubUserCopyWithImpl<$Res, GithubUser>;
  @useResult
  $Res call({
    String login,
    String avatar_url,
    String? name,
    String? bio,
    String? location,
    String? company,
    int? followers,
    int? following,
    int? public_repos,
  });
}

/// @nodoc
class _$GithubUserCopyWithImpl<$Res, $Val extends GithubUser>
    implements $GithubUserCopyWith<$Res> {
  _$GithubUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GithubUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? login = null,
    Object? avatar_url = null,
    Object? name = freezed,
    Object? bio = freezed,
    Object? location = freezed,
    Object? company = freezed,
    Object? followers = freezed,
    Object? following = freezed,
    Object? public_repos = freezed,
  }) {
    return _then(
      _value.copyWith(
            login: null == login
                ? _value.login
                : login // ignore: cast_nullable_to_non_nullable
                      as String,
            avatar_url: null == avatar_url
                ? _value.avatar_url
                : avatar_url // ignore: cast_nullable_to_non_nullable
                      as String,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            bio: freezed == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            company: freezed == company
                ? _value.company
                : company // ignore: cast_nullable_to_non_nullable
                      as String?,
            followers: freezed == followers
                ? _value.followers
                : followers // ignore: cast_nullable_to_non_nullable
                      as int?,
            following: freezed == following
                ? _value.following
                : following // ignore: cast_nullable_to_non_nullable
                      as int?,
            public_repos: freezed == public_repos
                ? _value.public_repos
                : public_repos // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GithubUserImplCopyWith<$Res>
    implements $GithubUserCopyWith<$Res> {
  factory _$$GithubUserImplCopyWith(
    _$GithubUserImpl value,
    $Res Function(_$GithubUserImpl) then,
  ) = __$$GithubUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String login,
    String avatar_url,
    String? name,
    String? bio,
    String? location,
    String? company,
    int? followers,
    int? following,
    int? public_repos,
  });
}

/// @nodoc
class __$$GithubUserImplCopyWithImpl<$Res>
    extends _$GithubUserCopyWithImpl<$Res, _$GithubUserImpl>
    implements _$$GithubUserImplCopyWith<$Res> {
  __$$GithubUserImplCopyWithImpl(
    _$GithubUserImpl _value,
    $Res Function(_$GithubUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GithubUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? login = null,
    Object? avatar_url = null,
    Object? name = freezed,
    Object? bio = freezed,
    Object? location = freezed,
    Object? company = freezed,
    Object? followers = freezed,
    Object? following = freezed,
    Object? public_repos = freezed,
  }) {
    return _then(
      _$GithubUserImpl(
        login: null == login
            ? _value.login
            : login // ignore: cast_nullable_to_non_nullable
                  as String,
        avatar_url: null == avatar_url
            ? _value.avatar_url
            : avatar_url // ignore: cast_nullable_to_non_nullable
                  as String,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        bio: freezed == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        company: freezed == company
            ? _value.company
            : company // ignore: cast_nullable_to_non_nullable
                  as String?,
        followers: freezed == followers
            ? _value.followers
            : followers // ignore: cast_nullable_to_non_nullable
                  as int?,
        following: freezed == following
            ? _value.following
            : following // ignore: cast_nullable_to_non_nullable
                  as int?,
        public_repos: freezed == public_repos
            ? _value.public_repos
            : public_repos // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GithubUserImpl implements _GithubUser {
  const _$GithubUserImpl({
    required this.login,
    required this.avatar_url,
    this.name,
    this.bio,
    this.location,
    this.company,
    this.followers,
    this.following,
    this.public_repos,
  });

  factory _$GithubUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$GithubUserImplFromJson(json);

  @override
  final String login;
  @override
  final String avatar_url;
  @override
  final String? name;
  @override
  final String? bio;
  @override
  final String? location;
  @override
  final String? company;
  @override
  final int? followers;
  @override
  final int? following;
  @override
  final int? public_repos;

  @override
  String toString() {
    return 'GithubUser(login: $login, avatar_url: $avatar_url, name: $name, bio: $bio, location: $location, company: $company, followers: $followers, following: $following, public_repos: $public_repos)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GithubUserImpl &&
            (identical(other.login, login) || other.login == login) &&
            (identical(other.avatar_url, avatar_url) ||
                other.avatar_url == avatar_url) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.company, company) || other.company == company) &&
            (identical(other.followers, followers) ||
                other.followers == followers) &&
            (identical(other.following, following) ||
                other.following == following) &&
            (identical(other.public_repos, public_repos) ||
                other.public_repos == public_repos));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    login,
    avatar_url,
    name,
    bio,
    location,
    company,
    followers,
    following,
    public_repos,
  );

  /// Create a copy of GithubUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GithubUserImplCopyWith<_$GithubUserImpl> get copyWith =>
      __$$GithubUserImplCopyWithImpl<_$GithubUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GithubUserImplToJson(this);
  }
}

abstract class _GithubUser implements GithubUser {
  const factory _GithubUser({
    required final String login,
    required final String avatar_url,
    final String? name,
    final String? bio,
    final String? location,
    final String? company,
    final int? followers,
    final int? following,
    final int? public_repos,
  }) = _$GithubUserImpl;

  factory _GithubUser.fromJson(Map<String, dynamic> json) =
      _$GithubUserImpl.fromJson;

  @override
  String get login;
  @override
  String get avatar_url;
  @override
  String? get name;
  @override
  String? get bio;
  @override
  String? get location;
  @override
  String? get company;
  @override
  int? get followers;
  @override
  int? get following;
  @override
  int? get public_repos;

  /// Create a copy of GithubUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GithubUserImplCopyWith<_$GithubUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
