// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String get uid => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get photoURL => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  String get timezone => throw _privateConstructorUsedError;
  bool get premium => throw _privateConstructorUsedError;
  String? get premiumTier =>
      throw _privateConstructorUsedError; // free, plus, pro
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get lastActiveAt =>
      throw _privateConstructorUsedError; // 매칭을 위한 추가 필드
  List<String>? get interests => throw _privateConstructorUsedError;
  String? get preferredTime =>
      throw _privateConstructorUsedError; // morning, afternoon, evening, night
  String? get skillLevel =>
      throw _privateConstructorUsedError; // beginner, intermediate, advanced
  Map<String, dynamic>? get matchingPreferences =>
      throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {String uid,
      String displayName,
      String? photoURL,
      String? email,
      String? bio,
      String timezone,
      bool premium,
      String? premiumTier,
      DateTime createdAt,
      DateTime? lastActiveAt,
      List<String>? interests,
      String? preferredTime,
      String? skillLevel,
      Map<String, dynamic>? matchingPreferences});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? displayName = null,
    Object? photoURL = freezed,
    Object? email = freezed,
    Object? bio = freezed,
    Object? timezone = null,
    Object? premium = null,
    Object? premiumTier = freezed,
    Object? createdAt = null,
    Object? lastActiveAt = freezed,
    Object? interests = freezed,
    Object? preferredTime = freezed,
    Object? skillLevel = freezed,
    Object? matchingPreferences = freezed,
  }) {
    return _then(_value.copyWith(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      photoURL: freezed == photoURL
          ? _value.photoURL
          : photoURL // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      premium: null == premium
          ? _value.premium
          : premium // ignore: cast_nullable_to_non_nullable
              as bool,
      premiumTier: freezed == premiumTier
          ? _value.premiumTier
          : premiumTier // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastActiveAt: freezed == lastActiveAt
          ? _value.lastActiveAt
          : lastActiveAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      interests: freezed == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      preferredTime: freezed == preferredTime
          ? _value.preferredTime
          : preferredTime // ignore: cast_nullable_to_non_nullable
              as String?,
      skillLevel: freezed == skillLevel
          ? _value.skillLevel
          : skillLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      matchingPreferences: freezed == matchingPreferences
          ? _value.matchingPreferences
          : matchingPreferences // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String uid,
      String displayName,
      String? photoURL,
      String? email,
      String? bio,
      String timezone,
      bool premium,
      String? premiumTier,
      DateTime createdAt,
      DateTime? lastActiveAt,
      List<String>? interests,
      String? preferredTime,
      String? skillLevel,
      Map<String, dynamic>? matchingPreferences});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? displayName = null,
    Object? photoURL = freezed,
    Object? email = freezed,
    Object? bio = freezed,
    Object? timezone = null,
    Object? premium = null,
    Object? premiumTier = freezed,
    Object? createdAt = null,
    Object? lastActiveAt = freezed,
    Object? interests = freezed,
    Object? preferredTime = freezed,
    Object? skillLevel = freezed,
    Object? matchingPreferences = freezed,
  }) {
    return _then(_$UserImpl(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      photoURL: freezed == photoURL
          ? _value.photoURL
          : photoURL // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      premium: null == premium
          ? _value.premium
          : premium // ignore: cast_nullable_to_non_nullable
              as bool,
      premiumTier: freezed == premiumTier
          ? _value.premiumTier
          : premiumTier // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastActiveAt: freezed == lastActiveAt
          ? _value.lastActiveAt
          : lastActiveAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      interests: freezed == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      preferredTime: freezed == preferredTime
          ? _value.preferredTime
          : preferredTime // ignore: cast_nullable_to_non_nullable
              as String?,
      skillLevel: freezed == skillLevel
          ? _value.skillLevel
          : skillLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      matchingPreferences: freezed == matchingPreferences
          ? _value._matchingPreferences
          : matchingPreferences // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {required this.uid,
      required this.displayName,
      this.photoURL,
      this.email,
      this.bio,
      this.timezone = 'Asia/Seoul',
      this.premium = false,
      this.premiumTier,
      required this.createdAt,
      this.lastActiveAt,
      final List<String>? interests,
      this.preferredTime,
      this.skillLevel,
      final Map<String, dynamic>? matchingPreferences})
      : _interests = interests,
        _matchingPreferences = matchingPreferences;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final String uid;
  @override
  final String displayName;
  @override
  final String? photoURL;
  @override
  final String? email;
  @override
  final String? bio;
  @override
  @JsonKey()
  final String timezone;
  @override
  @JsonKey()
  final bool premium;
  @override
  final String? premiumTier;
// free, plus, pro
  @override
  final DateTime createdAt;
  @override
  final DateTime? lastActiveAt;
// 매칭을 위한 추가 필드
  final List<String>? _interests;
// 매칭을 위한 추가 필드
  @override
  List<String>? get interests {
    final value = _interests;
    if (value == null) return null;
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? preferredTime;
// morning, afternoon, evening, night
  @override
  final String? skillLevel;
// beginner, intermediate, advanced
  final Map<String, dynamic>? _matchingPreferences;
// beginner, intermediate, advanced
  @override
  Map<String, dynamic>? get matchingPreferences {
    final value = _matchingPreferences;
    if (value == null) return null;
    if (_matchingPreferences is EqualUnmodifiableMapView)
      return _matchingPreferences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'User(uid: $uid, displayName: $displayName, photoURL: $photoURL, email: $email, bio: $bio, timezone: $timezone, premium: $premium, premiumTier: $premiumTier, createdAt: $createdAt, lastActiveAt: $lastActiveAt, interests: $interests, preferredTime: $preferredTime, skillLevel: $skillLevel, matchingPreferences: $matchingPreferences)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoURL, photoURL) ||
                other.photoURL == photoURL) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.premium, premium) || other.premium == premium) &&
            (identical(other.premiumTier, premiumTier) ||
                other.premiumTier == premiumTier) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastActiveAt, lastActiveAt) ||
                other.lastActiveAt == lastActiveAt) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests) &&
            (identical(other.preferredTime, preferredTime) ||
                other.preferredTime == preferredTime) &&
            (identical(other.skillLevel, skillLevel) ||
                other.skillLevel == skillLevel) &&
            const DeepCollectionEquality()
                .equals(other._matchingPreferences, _matchingPreferences));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uid,
      displayName,
      photoURL,
      email,
      bio,
      timezone,
      premium,
      premiumTier,
      createdAt,
      lastActiveAt,
      const DeepCollectionEquality().hash(_interests),
      preferredTime,
      skillLevel,
      const DeepCollectionEquality().hash(_matchingPreferences));

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {required final String uid,
      required final String displayName,
      final String? photoURL,
      final String? email,
      final String? bio,
      final String timezone,
      final bool premium,
      final String? premiumTier,
      required final DateTime createdAt,
      final DateTime? lastActiveAt,
      final List<String>? interests,
      final String? preferredTime,
      final String? skillLevel,
      final Map<String, dynamic>? matchingPreferences}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  String get uid;
  @override
  String get displayName;
  @override
  String? get photoURL;
  @override
  String? get email;
  @override
  String? get bio;
  @override
  String get timezone;
  @override
  bool get premium;
  @override
  String? get premiumTier; // free, plus, pro
  @override
  DateTime get createdAt;
  @override
  DateTime? get lastActiveAt; // 매칭을 위한 추가 필드
  @override
  List<String>? get interests;
  @override
  String? get preferredTime; // morning, afternoon, evening, night
  @override
  String? get skillLevel; // beginner, intermediate, advanced
  @override
  Map<String, dynamic>? get matchingPreferences;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
