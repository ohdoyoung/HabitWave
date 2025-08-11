// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Habit _$HabitFromJson(Map<String, dynamic> json) {
  return _Habit.fromJson(json);
}

/// @nodoc
mixin _$Habit {
  String get habitId => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  GoalType get goalType => throw _privateConstructorUsedError;
  int get target =>
      throw _privateConstructorUsedError; // boolean=1, counter=횟수, duration=분
  Map<String, dynamic> get frequency =>
      throw _privateConstructorUsedError; // {daysOfWeek: [...] } or {cron: "..."}
  String get visibility =>
      throw _privateConstructorUsedError; // private|wave|public
  String? get waveId => throw _privateConstructorUsedError;
  int get streakCount => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Habit to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HabitCopyWith<Habit> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HabitCopyWith<$Res> {
  factory $HabitCopyWith(Habit value, $Res Function(Habit) then) =
      _$HabitCopyWithImpl<$Res, Habit>;
  @useResult
  $Res call(
      {String habitId,
      String ownerId,
      String title,
      GoalType goalType,
      int target,
      Map<String, dynamic> frequency,
      String visibility,
      String? waveId,
      int streakCount,
      DateTime? startDate,
      bool archived,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$HabitCopyWithImpl<$Res, $Val extends Habit>
    implements $HabitCopyWith<$Res> {
  _$HabitCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? habitId = null,
    Object? ownerId = null,
    Object? title = null,
    Object? goalType = null,
    Object? target = null,
    Object? frequency = null,
    Object? visibility = null,
    Object? waveId = freezed,
    Object? streakCount = null,
    Object? startDate = freezed,
    Object? archived = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      habitId: null == habitId
          ? _value.habitId
          : habitId // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      goalType: null == goalType
          ? _value.goalType
          : goalType // ignore: cast_nullable_to_non_nullable
              as GoalType,
      target: null == target
          ? _value.target
          : target // ignore: cast_nullable_to_non_nullable
              as int,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      visibility: null == visibility
          ? _value.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String,
      waveId: freezed == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String?,
      streakCount: null == streakCount
          ? _value.streakCount
          : streakCount // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      archived: null == archived
          ? _value.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HabitImplCopyWith<$Res> implements $HabitCopyWith<$Res> {
  factory _$$HabitImplCopyWith(
          _$HabitImpl value, $Res Function(_$HabitImpl) then) =
      __$$HabitImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String habitId,
      String ownerId,
      String title,
      GoalType goalType,
      int target,
      Map<String, dynamic> frequency,
      String visibility,
      String? waveId,
      int streakCount,
      DateTime? startDate,
      bool archived,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$HabitImplCopyWithImpl<$Res>
    extends _$HabitCopyWithImpl<$Res, _$HabitImpl>
    implements _$$HabitImplCopyWith<$Res> {
  __$$HabitImplCopyWithImpl(
      _$HabitImpl _value, $Res Function(_$HabitImpl) _then)
      : super(_value, _then);

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? habitId = null,
    Object? ownerId = null,
    Object? title = null,
    Object? goalType = null,
    Object? target = null,
    Object? frequency = null,
    Object? visibility = null,
    Object? waveId = freezed,
    Object? streakCount = null,
    Object? startDate = freezed,
    Object? archived = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$HabitImpl(
      habitId: null == habitId
          ? _value.habitId
          : habitId // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      goalType: null == goalType
          ? _value.goalType
          : goalType // ignore: cast_nullable_to_non_nullable
              as GoalType,
      target: null == target
          ? _value.target
          : target // ignore: cast_nullable_to_non_nullable
              as int,
      frequency: null == frequency
          ? _value._frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      visibility: null == visibility
          ? _value.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String,
      waveId: freezed == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String?,
      streakCount: null == streakCount
          ? _value.streakCount
          : streakCount // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      archived: null == archived
          ? _value.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HabitImpl implements _Habit {
  const _$HabitImpl(
      {required this.habitId,
      required this.ownerId,
      required this.title,
      required this.goalType,
      required this.target,
      required final Map<String, dynamic> frequency,
      required this.visibility,
      this.waveId,
      this.streakCount = 0,
      this.startDate,
      this.archived = false,
      this.createdAt,
      this.updatedAt})
      : _frequency = frequency;

  factory _$HabitImpl.fromJson(Map<String, dynamic> json) =>
      _$$HabitImplFromJson(json);

  @override
  final String habitId;
  @override
  final String ownerId;
  @override
  final String title;
  @override
  final GoalType goalType;
  @override
  final int target;
// boolean=1, counter=횟수, duration=분
  final Map<String, dynamic> _frequency;
// boolean=1, counter=횟수, duration=분
  @override
  Map<String, dynamic> get frequency {
    if (_frequency is EqualUnmodifiableMapView) return _frequency;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_frequency);
  }

// {daysOfWeek: [...] } or {cron: "..."}
  @override
  final String visibility;
// private|wave|public
  @override
  final String? waveId;
  @override
  @JsonKey()
  final int streakCount;
  @override
  final DateTime? startDate;
  @override
  @JsonKey()
  final bool archived;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Habit(habitId: $habitId, ownerId: $ownerId, title: $title, goalType: $goalType, target: $target, frequency: $frequency, visibility: $visibility, waveId: $waveId, streakCount: $streakCount, startDate: $startDate, archived: $archived, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HabitImpl &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.goalType, goalType) ||
                other.goalType == goalType) &&
            (identical(other.target, target) || other.target == target) &&
            const DeepCollectionEquality()
                .equals(other._frequency, _frequency) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.streakCount, streakCount) ||
                other.streakCount == streakCount) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      habitId,
      ownerId,
      title,
      goalType,
      target,
      const DeepCollectionEquality().hash(_frequency),
      visibility,
      waveId,
      streakCount,
      startDate,
      archived,
      createdAt,
      updatedAt);

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HabitImplCopyWith<_$HabitImpl> get copyWith =>
      __$$HabitImplCopyWithImpl<_$HabitImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HabitImplToJson(
      this,
    );
  }
}

abstract class _Habit implements Habit {
  const factory _Habit(
      {required final String habitId,
      required final String ownerId,
      required final String title,
      required final GoalType goalType,
      required final int target,
      required final Map<String, dynamic> frequency,
      required final String visibility,
      final String? waveId,
      final int streakCount,
      final DateTime? startDate,
      final bool archived,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$HabitImpl;

  factory _Habit.fromJson(Map<String, dynamic> json) = _$HabitImpl.fromJson;

  @override
  String get habitId;
  @override
  String get ownerId;
  @override
  String get title;
  @override
  GoalType get goalType;
  @override
  int get target; // boolean=1, counter=횟수, duration=분
  @override
  Map<String, dynamic> get frequency; // {daysOfWeek: [...] } or {cron: "..."}
  @override
  String get visibility; // private|wave|public
  @override
  String? get waveId;
  @override
  int get streakCount;
  @override
  DateTime? get startDate;
  @override
  bool get archived;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HabitImplCopyWith<_$HabitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
