// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wave.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Wave _$WaveFromJson(Map<String, dynamic> json) {
  return _Wave.fromJson(json);
}

/// @nodoc
mixin _$Wave {
  String get waveId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get window =>
      throw _privateConstructorUsedError; // daily, weekly, monthly
  DateTime get startAt => throw _privateConstructorUsedError;
  DateTime get endAt => throw _privateConstructorUsedError;
  int get capacity => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;
  double get activityHealth => throw _privateConstructorUsedError; // 0.0 ~ 1.0
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError; // 추가 필드
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get topic => throw _privateConstructorUsedError;
  Map<String, dynamic>? get settings => throw _privateConstructorUsedError;
  int? get memberCount => throw _privateConstructorUsedError;

  /// Serializes this Wave to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Wave
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WaveCopyWith<Wave> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WaveCopyWith<$Res> {
  factory $WaveCopyWith(Wave value, $Res Function(Wave) then) =
      _$WaveCopyWithImpl<$Res, Wave>;
  @useResult
  $Res call(
      {String waveId,
      String groupId,
      String window,
      DateTime startAt,
      DateTime endAt,
      int capacity,
      bool active,
      double activityHealth,
      DateTime createdAt,
      DateTime? updatedAt,
      String? name,
      String? description,
      String? topic,
      Map<String, dynamic>? settings,
      int? memberCount});
}

/// @nodoc
class _$WaveCopyWithImpl<$Res, $Val extends Wave>
    implements $WaveCopyWith<$Res> {
  _$WaveCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Wave
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waveId = null,
    Object? groupId = null,
    Object? window = null,
    Object? startAt = null,
    Object? endAt = null,
    Object? capacity = null,
    Object? active = null,
    Object? activityHealth = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? topic = freezed,
    Object? settings = freezed,
    Object? memberCount = freezed,
  }) {
    return _then(_value.copyWith(
      waveId: null == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      window: null == window
          ? _value.window
          : window // ignore: cast_nullable_to_non_nullable
              as String,
      startAt: null == startAt
          ? _value.startAt
          : startAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endAt: null == endAt
          ? _value.endAt
          : endAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
      activityHealth: null == activityHealth
          ? _value.activityHealth
          : activityHealth // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      topic: freezed == topic
          ? _value.topic
          : topic // ignore: cast_nullable_to_non_nullable
              as String?,
      settings: freezed == settings
          ? _value.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      memberCount: freezed == memberCount
          ? _value.memberCount
          : memberCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WaveImplCopyWith<$Res> implements $WaveCopyWith<$Res> {
  factory _$$WaveImplCopyWith(
          _$WaveImpl value, $Res Function(_$WaveImpl) then) =
      __$$WaveImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String waveId,
      String groupId,
      String window,
      DateTime startAt,
      DateTime endAt,
      int capacity,
      bool active,
      double activityHealth,
      DateTime createdAt,
      DateTime? updatedAt,
      String? name,
      String? description,
      String? topic,
      Map<String, dynamic>? settings,
      int? memberCount});
}

/// @nodoc
class __$$WaveImplCopyWithImpl<$Res>
    extends _$WaveCopyWithImpl<$Res, _$WaveImpl>
    implements _$$WaveImplCopyWith<$Res> {
  __$$WaveImplCopyWithImpl(_$WaveImpl _value, $Res Function(_$WaveImpl) _then)
      : super(_value, _then);

  /// Create a copy of Wave
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waveId = null,
    Object? groupId = null,
    Object? window = null,
    Object? startAt = null,
    Object? endAt = null,
    Object? capacity = null,
    Object? active = null,
    Object? activityHealth = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? topic = freezed,
    Object? settings = freezed,
    Object? memberCount = freezed,
  }) {
    return _then(_$WaveImpl(
      waveId: null == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      window: null == window
          ? _value.window
          : window // ignore: cast_nullable_to_non_nullable
              as String,
      startAt: null == startAt
          ? _value.startAt
          : startAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endAt: null == endAt
          ? _value.endAt
          : endAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
      activityHealth: null == activityHealth
          ? _value.activityHealth
          : activityHealth // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      topic: freezed == topic
          ? _value.topic
          : topic // ignore: cast_nullable_to_non_nullable
              as String?,
      settings: freezed == settings
          ? _value._settings
          : settings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      memberCount: freezed == memberCount
          ? _value.memberCount
          : memberCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WaveImpl implements _Wave {
  const _$WaveImpl(
      {required this.waveId,
      required this.groupId,
      required this.window,
      required this.startAt,
      required this.endAt,
      this.capacity = 25,
      this.active = true,
      this.activityHealth = 0.0,
      required this.createdAt,
      this.updatedAt,
      this.name,
      this.description,
      this.topic,
      final Map<String, dynamic>? settings,
      this.memberCount})
      : _settings = settings;

  factory _$WaveImpl.fromJson(Map<String, dynamic> json) =>
      _$$WaveImplFromJson(json);

  @override
  final String waveId;
  @override
  final String groupId;
  @override
  final String window;
// daily, weekly, monthly
  @override
  final DateTime startAt;
  @override
  final DateTime endAt;
  @override
  @JsonKey()
  final int capacity;
  @override
  @JsonKey()
  final bool active;
  @override
  @JsonKey()
  final double activityHealth;
// 0.0 ~ 1.0
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
// 추가 필드
  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? topic;
  final Map<String, dynamic>? _settings;
  @override
  Map<String, dynamic>? get settings {
    final value = _settings;
    if (value == null) return null;
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final int? memberCount;

  @override
  String toString() {
    return 'Wave(waveId: $waveId, groupId: $groupId, window: $window, startAt: $startAt, endAt: $endAt, capacity: $capacity, active: $active, activityHealth: $activityHealth, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, description: $description, topic: $topic, settings: $settings, memberCount: $memberCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WaveImpl &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.window, window) || other.window == window) &&
            (identical(other.startAt, startAt) || other.startAt == startAt) &&
            (identical(other.endAt, endAt) || other.endAt == endAt) &&
            (identical(other.capacity, capacity) ||
                other.capacity == capacity) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.activityHealth, activityHealth) ||
                other.activityHealth == activityHealth) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.topic, topic) || other.topic == topic) &&
            const DeepCollectionEquality().equals(other._settings, _settings) &&
            (identical(other.memberCount, memberCount) ||
                other.memberCount == memberCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      waveId,
      groupId,
      window,
      startAt,
      endAt,
      capacity,
      active,
      activityHealth,
      createdAt,
      updatedAt,
      name,
      description,
      topic,
      const DeepCollectionEquality().hash(_settings),
      memberCount);

  /// Create a copy of Wave
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WaveImplCopyWith<_$WaveImpl> get copyWith =>
      __$$WaveImplCopyWithImpl<_$WaveImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WaveImplToJson(
      this,
    );
  }
}

abstract class _Wave implements Wave {
  const factory _Wave(
      {required final String waveId,
      required final String groupId,
      required final String window,
      required final DateTime startAt,
      required final DateTime endAt,
      final int capacity,
      final bool active,
      final double activityHealth,
      required final DateTime createdAt,
      final DateTime? updatedAt,
      final String? name,
      final String? description,
      final String? topic,
      final Map<String, dynamic>? settings,
      final int? memberCount}) = _$WaveImpl;

  factory _Wave.fromJson(Map<String, dynamic> json) = _$WaveImpl.fromJson;

  @override
  String get waveId;
  @override
  String get groupId;
  @override
  String get window; // daily, weekly, monthly
  @override
  DateTime get startAt;
  @override
  DateTime get endAt;
  @override
  int get capacity;
  @override
  bool get active;
  @override
  double get activityHealth; // 0.0 ~ 1.0
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt; // 추가 필드
  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get topic;
  @override
  Map<String, dynamic>? get settings;
  @override
  int? get memberCount;

  /// Create a copy of Wave
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WaveImplCopyWith<_$WaveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
