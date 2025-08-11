// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'frequency.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Frequency _$FrequencyFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'daysOfWeek':
      return DaysOfWeekFrequency.fromJson(json);
    case 'cron':
      return CronFrequency.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'Frequency',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$Frequency {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> days) daysOfWeek,
    required TResult Function(String cronExpression) cron,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> days)? daysOfWeek,
    TResult? Function(String cronExpression)? cron,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> days)? daysOfWeek,
    TResult Function(String cronExpression)? cron,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DaysOfWeekFrequency value) daysOfWeek,
    required TResult Function(CronFrequency value) cron,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DaysOfWeekFrequency value)? daysOfWeek,
    TResult? Function(CronFrequency value)? cron,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DaysOfWeekFrequency value)? daysOfWeek,
    TResult Function(CronFrequency value)? cron,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this Frequency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FrequencyCopyWith<$Res> {
  factory $FrequencyCopyWith(Frequency value, $Res Function(Frequency) then) =
      _$FrequencyCopyWithImpl<$Res, Frequency>;
}

/// @nodoc
class _$FrequencyCopyWithImpl<$Res, $Val extends Frequency>
    implements $FrequencyCopyWith<$Res> {
  _$FrequencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$DaysOfWeekFrequencyImplCopyWith<$Res> {
  factory _$$DaysOfWeekFrequencyImplCopyWith(_$DaysOfWeekFrequencyImpl value,
          $Res Function(_$DaysOfWeekFrequencyImpl) then) =
      __$$DaysOfWeekFrequencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<int> days});
}

/// @nodoc
class __$$DaysOfWeekFrequencyImplCopyWithImpl<$Res>
    extends _$FrequencyCopyWithImpl<$Res, _$DaysOfWeekFrequencyImpl>
    implements _$$DaysOfWeekFrequencyImplCopyWith<$Res> {
  __$$DaysOfWeekFrequencyImplCopyWithImpl(_$DaysOfWeekFrequencyImpl _value,
      $Res Function(_$DaysOfWeekFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? days = null,
  }) {
    return _then(_$DaysOfWeekFrequencyImpl(
      days: null == days
          ? _value._days
          : days // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DaysOfWeekFrequencyImpl implements DaysOfWeekFrequency {
  const _$DaysOfWeekFrequencyImpl(
      {required final List<int> days, final String? $type})
      : _days = days,
        $type = $type ?? 'daysOfWeek';

  factory _$DaysOfWeekFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$DaysOfWeekFrequencyImplFromJson(json);

  final List<int> _days;
  @override
  List<int> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Frequency.daysOfWeek(days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DaysOfWeekFrequencyImpl &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_days));

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DaysOfWeekFrequencyImplCopyWith<_$DaysOfWeekFrequencyImpl> get copyWith =>
      __$$DaysOfWeekFrequencyImplCopyWithImpl<_$DaysOfWeekFrequencyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> days) daysOfWeek,
    required TResult Function(String cronExpression) cron,
  }) {
    return daysOfWeek(days);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> days)? daysOfWeek,
    TResult? Function(String cronExpression)? cron,
  }) {
    return daysOfWeek?.call(days);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> days)? daysOfWeek,
    TResult Function(String cronExpression)? cron,
    required TResult orElse(),
  }) {
    if (daysOfWeek != null) {
      return daysOfWeek(days);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DaysOfWeekFrequency value) daysOfWeek,
    required TResult Function(CronFrequency value) cron,
  }) {
    return daysOfWeek(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DaysOfWeekFrequency value)? daysOfWeek,
    TResult? Function(CronFrequency value)? cron,
  }) {
    return daysOfWeek?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DaysOfWeekFrequency value)? daysOfWeek,
    TResult Function(CronFrequency value)? cron,
    required TResult orElse(),
  }) {
    if (daysOfWeek != null) {
      return daysOfWeek(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DaysOfWeekFrequencyImplToJson(
      this,
    );
  }
}

abstract class DaysOfWeekFrequency implements Frequency {
  const factory DaysOfWeekFrequency({required final List<int> days}) =
      _$DaysOfWeekFrequencyImpl;

  factory DaysOfWeekFrequency.fromJson(Map<String, dynamic> json) =
      _$DaysOfWeekFrequencyImpl.fromJson;

  List<int> get days;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DaysOfWeekFrequencyImplCopyWith<_$DaysOfWeekFrequencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CronFrequencyImplCopyWith<$Res> {
  factory _$$CronFrequencyImplCopyWith(
          _$CronFrequencyImpl value, $Res Function(_$CronFrequencyImpl) then) =
      __$$CronFrequencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String cronExpression});
}

/// @nodoc
class __$$CronFrequencyImplCopyWithImpl<$Res>
    extends _$FrequencyCopyWithImpl<$Res, _$CronFrequencyImpl>
    implements _$$CronFrequencyImplCopyWith<$Res> {
  __$$CronFrequencyImplCopyWithImpl(
      _$CronFrequencyImpl _value, $Res Function(_$CronFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cronExpression = null,
  }) {
    return _then(_$CronFrequencyImpl(
      cronExpression: null == cronExpression
          ? _value.cronExpression
          : cronExpression // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CronFrequencyImpl implements CronFrequency {
  const _$CronFrequencyImpl({required this.cronExpression, final String? $type})
      : $type = $type ?? 'cron';

  factory _$CronFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CronFrequencyImplFromJson(json);

  @override
  final String cronExpression;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Frequency.cron(cronExpression: $cronExpression)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CronFrequencyImpl &&
            (identical(other.cronExpression, cronExpression) ||
                other.cronExpression == cronExpression));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, cronExpression);

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CronFrequencyImplCopyWith<_$CronFrequencyImpl> get copyWith =>
      __$$CronFrequencyImplCopyWithImpl<_$CronFrequencyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> days) daysOfWeek,
    required TResult Function(String cronExpression) cron,
  }) {
    return cron(cronExpression);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> days)? daysOfWeek,
    TResult? Function(String cronExpression)? cron,
  }) {
    return cron?.call(cronExpression);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> days)? daysOfWeek,
    TResult Function(String cronExpression)? cron,
    required TResult orElse(),
  }) {
    if (cron != null) {
      return cron(cronExpression);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DaysOfWeekFrequency value) daysOfWeek,
    required TResult Function(CronFrequency value) cron,
  }) {
    return cron(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DaysOfWeekFrequency value)? daysOfWeek,
    TResult? Function(CronFrequency value)? cron,
  }) {
    return cron?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DaysOfWeekFrequency value)? daysOfWeek,
    TResult Function(CronFrequency value)? cron,
    required TResult orElse(),
  }) {
    if (cron != null) {
      return cron(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CronFrequencyImplToJson(
      this,
    );
  }
}

abstract class CronFrequency implements Frequency {
  const factory CronFrequency({required final String cronExpression}) =
      _$CronFrequencyImpl;

  factory CronFrequency.fromJson(Map<String, dynamic> json) =
      _$CronFrequencyImpl.fromJson;

  String get cronExpression;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CronFrequencyImplCopyWith<_$CronFrequencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
