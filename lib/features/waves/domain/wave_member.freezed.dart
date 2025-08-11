// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wave_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WaveMember _$WaveMemberFromJson(Map<String, dynamic> json) {
  return _WaveMember.fromJson(json);
}

/// @nodoc
mixin _$WaveMember {
  String get waveId => throw _privateConstructorUsedError;
  String get uid => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError; // owner, admin, member
  String get status =>
      throw _privateConstructorUsedError; // active, left, banned
  DateTime get joinedAt => throw _privateConstructorUsedError;
  DateTime? get leftAt => throw _privateConstructorUsedError; // 추가 필드
  int? get totalScore => throw _privateConstructorUsedError;
  int? get rank => throw _privateConstructorUsedError;
  Map<String, dynamic>? get stats => throw _privateConstructorUsedError;

  /// Serializes this WaveMember to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WaveMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WaveMemberCopyWith<WaveMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WaveMemberCopyWith<$Res> {
  factory $WaveMemberCopyWith(
          WaveMember value, $Res Function(WaveMember) then) =
      _$WaveMemberCopyWithImpl<$Res, WaveMember>;
  @useResult
  $Res call(
      {String waveId,
      String uid,
      String role,
      String status,
      DateTime joinedAt,
      DateTime? leftAt,
      int? totalScore,
      int? rank,
      Map<String, dynamic>? stats});
}

/// @nodoc
class _$WaveMemberCopyWithImpl<$Res, $Val extends WaveMember>
    implements $WaveMemberCopyWith<$Res> {
  _$WaveMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WaveMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waveId = null,
    Object? uid = null,
    Object? role = null,
    Object? status = null,
    Object? joinedAt = null,
    Object? leftAt = freezed,
    Object? totalScore = freezed,
    Object? rank = freezed,
    Object? stats = freezed,
  }) {
    return _then(_value.copyWith(
      waveId: null == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      leftAt: freezed == leftAt
          ? _value.leftAt
          : leftAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalScore: freezed == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int?,
      stats: freezed == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WaveMemberImplCopyWith<$Res>
    implements $WaveMemberCopyWith<$Res> {
  factory _$$WaveMemberImplCopyWith(
          _$WaveMemberImpl value, $Res Function(_$WaveMemberImpl) then) =
      __$$WaveMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String waveId,
      String uid,
      String role,
      String status,
      DateTime joinedAt,
      DateTime? leftAt,
      int? totalScore,
      int? rank,
      Map<String, dynamic>? stats});
}

/// @nodoc
class __$$WaveMemberImplCopyWithImpl<$Res>
    extends _$WaveMemberCopyWithImpl<$Res, _$WaveMemberImpl>
    implements _$$WaveMemberImplCopyWith<$Res> {
  __$$WaveMemberImplCopyWithImpl(
      _$WaveMemberImpl _value, $Res Function(_$WaveMemberImpl) _then)
      : super(_value, _then);

  /// Create a copy of WaveMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waveId = null,
    Object? uid = null,
    Object? role = null,
    Object? status = null,
    Object? joinedAt = null,
    Object? leftAt = freezed,
    Object? totalScore = freezed,
    Object? rank = freezed,
    Object? stats = freezed,
  }) {
    return _then(_$WaveMemberImpl(
      waveId: null == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      leftAt: freezed == leftAt
          ? _value.leftAt
          : leftAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalScore: freezed == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int?,
      stats: freezed == stats
          ? _value._stats
          : stats // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WaveMemberImpl implements _WaveMember {
  const _$WaveMemberImpl(
      {required this.waveId,
      required this.uid,
      this.role = 'member',
      this.status = 'active',
      required this.joinedAt,
      this.leftAt,
      this.totalScore,
      this.rank,
      final Map<String, dynamic>? stats})
      : _stats = stats;

  factory _$WaveMemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$WaveMemberImplFromJson(json);

  @override
  final String waveId;
  @override
  final String uid;
  @override
  @JsonKey()
  final String role;
// owner, admin, member
  @override
  @JsonKey()
  final String status;
// active, left, banned
  @override
  final DateTime joinedAt;
  @override
  final DateTime? leftAt;
// 추가 필드
  @override
  final int? totalScore;
  @override
  final int? rank;
  final Map<String, dynamic>? _stats;
  @override
  Map<String, dynamic>? get stats {
    final value = _stats;
    if (value == null) return null;
    if (_stats is EqualUnmodifiableMapView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'WaveMember(waveId: $waveId, uid: $uid, role: $role, status: $status, joinedAt: $joinedAt, leftAt: $leftAt, totalScore: $totalScore, rank: $rank, stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WaveMemberImpl &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            (identical(other.leftAt, leftAt) || other.leftAt == leftAt) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            const DeepCollectionEquality().equals(other._stats, _stats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      waveId,
      uid,
      role,
      status,
      joinedAt,
      leftAt,
      totalScore,
      rank,
      const DeepCollectionEquality().hash(_stats));

  /// Create a copy of WaveMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WaveMemberImplCopyWith<_$WaveMemberImpl> get copyWith =>
      __$$WaveMemberImplCopyWithImpl<_$WaveMemberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WaveMemberImplToJson(
      this,
    );
  }
}

abstract class _WaveMember implements WaveMember {
  const factory _WaveMember(
      {required final String waveId,
      required final String uid,
      final String role,
      final String status,
      required final DateTime joinedAt,
      final DateTime? leftAt,
      final int? totalScore,
      final int? rank,
      final Map<String, dynamic>? stats}) = _$WaveMemberImpl;

  factory _WaveMember.fromJson(Map<String, dynamic> json) =
      _$WaveMemberImpl.fromJson;

  @override
  String get waveId;
  @override
  String get uid;
  @override
  String get role; // owner, admin, member
  @override
  String get status; // active, left, banned
  @override
  DateTime get joinedAt;
  @override
  DateTime? get leftAt; // 추가 필드
  @override
  int? get totalScore;
  @override
  int? get rank;
  @override
  Map<String, dynamic>? get stats;

  /// Create a copy of WaveMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WaveMemberImplCopyWith<_$WaveMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
