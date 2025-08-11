// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkin.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckinPhoto _$CheckinPhotoFromJson(Map<String, dynamic> json) {
  return _CheckinPhoto.fromJson(json);
}

/// @nodoc
mixin _$CheckinPhoto {
  String get originalURL => throw _privateConstructorUsedError;
  String get thumbURL => throw _privateConstructorUsedError;
  int get width => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;

  /// Serializes this CheckinPhoto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckinPhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckinPhotoCopyWith<CheckinPhoto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckinPhotoCopyWith<$Res> {
  factory $CheckinPhotoCopyWith(
          CheckinPhoto value, $Res Function(CheckinPhoto) then) =
      _$CheckinPhotoCopyWithImpl<$Res, CheckinPhoto>;
  @useResult
  $Res call({String originalURL, String thumbURL, int width, int height});
}

/// @nodoc
class _$CheckinPhotoCopyWithImpl<$Res, $Val extends CheckinPhoto>
    implements $CheckinPhotoCopyWith<$Res> {
  _$CheckinPhotoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckinPhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originalURL = null,
    Object? thumbURL = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_value.copyWith(
      originalURL: null == originalURL
          ? _value.originalURL
          : originalURL // ignore: cast_nullable_to_non_nullable
              as String,
      thumbURL: null == thumbURL
          ? _value.thumbURL
          : thumbURL // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckinPhotoImplCopyWith<$Res>
    implements $CheckinPhotoCopyWith<$Res> {
  factory _$$CheckinPhotoImplCopyWith(
          _$CheckinPhotoImpl value, $Res Function(_$CheckinPhotoImpl) then) =
      __$$CheckinPhotoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String originalURL, String thumbURL, int width, int height});
}

/// @nodoc
class __$$CheckinPhotoImplCopyWithImpl<$Res>
    extends _$CheckinPhotoCopyWithImpl<$Res, _$CheckinPhotoImpl>
    implements _$$CheckinPhotoImplCopyWith<$Res> {
  __$$CheckinPhotoImplCopyWithImpl(
      _$CheckinPhotoImpl _value, $Res Function(_$CheckinPhotoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CheckinPhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originalURL = null,
    Object? thumbURL = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_$CheckinPhotoImpl(
      originalURL: null == originalURL
          ? _value.originalURL
          : originalURL // ignore: cast_nullable_to_non_nullable
              as String,
      thumbURL: null == thumbURL
          ? _value.thumbURL
          : thumbURL // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckinPhotoImpl implements _CheckinPhoto {
  const _$CheckinPhotoImpl(
      {required this.originalURL,
      required this.thumbURL,
      required this.width,
      required this.height});

  factory _$CheckinPhotoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckinPhotoImplFromJson(json);

  @override
  final String originalURL;
  @override
  final String thumbURL;
  @override
  final int width;
  @override
  final int height;

  @override
  String toString() {
    return 'CheckinPhoto(originalURL: $originalURL, thumbURL: $thumbURL, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckinPhotoImpl &&
            (identical(other.originalURL, originalURL) ||
                other.originalURL == originalURL) &&
            (identical(other.thumbURL, thumbURL) ||
                other.thumbURL == thumbURL) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, originalURL, thumbURL, width, height);

  /// Create a copy of CheckinPhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckinPhotoImplCopyWith<_$CheckinPhotoImpl> get copyWith =>
      __$$CheckinPhotoImplCopyWithImpl<_$CheckinPhotoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckinPhotoImplToJson(
      this,
    );
  }
}

abstract class _CheckinPhoto implements CheckinPhoto {
  const factory _CheckinPhoto(
      {required final String originalURL,
      required final String thumbURL,
      required final int width,
      required final int height}) = _$CheckinPhotoImpl;

  factory _CheckinPhoto.fromJson(Map<String, dynamic> json) =
      _$CheckinPhotoImpl.fromJson;

  @override
  String get originalURL;
  @override
  String get thumbURL;
  @override
  int get width;
  @override
  int get height;

  /// Create a copy of CheckinPhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckinPhotoImplCopyWith<_$CheckinPhotoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Checkin _$CheckinFromJson(Map<String, dynamic> json) {
  return _Checkin.fromJson(json);
}

/// @nodoc
mixin _$Checkin {
  String get checkinId => throw _privateConstructorUsedError;
  String get habitId => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  String? get waveId => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  CheckinPhoto? get photo => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  int get score => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError; // 추가 필드
  String? get location => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this Checkin to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Checkin
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckinCopyWith<Checkin> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckinCopyWith<$Res> {
  factory $CheckinCopyWith(Checkin value, $Res Function(Checkin) then) =
      _$CheckinCopyWithImpl<$Res, Checkin>;
  @useResult
  $Res call(
      {String checkinId,
      String habitId,
      String ownerId,
      String? waveId,
      String? content,
      CheckinPhoto? photo,
      double value,
      int score,
      DateTime createdAt,
      String? location,
      Map<String, dynamic>? metadata});

  $CheckinPhotoCopyWith<$Res>? get photo;
}

/// @nodoc
class _$CheckinCopyWithImpl<$Res, $Val extends Checkin>
    implements $CheckinCopyWith<$Res> {
  _$CheckinCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Checkin
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? checkinId = null,
    Object? habitId = null,
    Object? ownerId = null,
    Object? waveId = freezed,
    Object? content = freezed,
    Object? photo = freezed,
    Object? value = null,
    Object? score = null,
    Object? createdAt = null,
    Object? location = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      checkinId: null == checkinId
          ? _value.checkinId
          : checkinId // ignore: cast_nullable_to_non_nullable
              as String,
      habitId: null == habitId
          ? _value.habitId
          : habitId // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      waveId: freezed == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as CheckinPhoto?,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }

  /// Create a copy of Checkin
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CheckinPhotoCopyWith<$Res>? get photo {
    if (_value.photo == null) {
      return null;
    }

    return $CheckinPhotoCopyWith<$Res>(_value.photo!, (value) {
      return _then(_value.copyWith(photo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CheckinImplCopyWith<$Res> implements $CheckinCopyWith<$Res> {
  factory _$$CheckinImplCopyWith(
          _$CheckinImpl value, $Res Function(_$CheckinImpl) then) =
      __$$CheckinImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String checkinId,
      String habitId,
      String ownerId,
      String? waveId,
      String? content,
      CheckinPhoto? photo,
      double value,
      int score,
      DateTime createdAt,
      String? location,
      Map<String, dynamic>? metadata});

  @override
  $CheckinPhotoCopyWith<$Res>? get photo;
}

/// @nodoc
class __$$CheckinImplCopyWithImpl<$Res>
    extends _$CheckinCopyWithImpl<$Res, _$CheckinImpl>
    implements _$$CheckinImplCopyWith<$Res> {
  __$$CheckinImplCopyWithImpl(
      _$CheckinImpl _value, $Res Function(_$CheckinImpl) _then)
      : super(_value, _then);

  /// Create a copy of Checkin
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? checkinId = null,
    Object? habitId = null,
    Object? ownerId = null,
    Object? waveId = freezed,
    Object? content = freezed,
    Object? photo = freezed,
    Object? value = null,
    Object? score = null,
    Object? createdAt = null,
    Object? location = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$CheckinImpl(
      checkinId: null == checkinId
          ? _value.checkinId
          : checkinId // ignore: cast_nullable_to_non_nullable
              as String,
      habitId: null == habitId
          ? _value.habitId
          : habitId // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      waveId: freezed == waveId
          ? _value.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as CheckinPhoto?,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckinImpl implements _Checkin {
  const _$CheckinImpl(
      {required this.checkinId,
      required this.habitId,
      required this.ownerId,
      this.waveId,
      this.content,
      this.photo,
      required this.value,
      this.score = 0,
      required this.createdAt,
      this.location,
      final Map<String, dynamic>? metadata})
      : _metadata = metadata;

  factory _$CheckinImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckinImplFromJson(json);

  @override
  final String checkinId;
  @override
  final String habitId;
  @override
  final String ownerId;
  @override
  final String? waveId;
  @override
  final String? content;
  @override
  final CheckinPhoto? photo;
  @override
  final double value;
  @override
  @JsonKey()
  final int score;
  @override
  final DateTime createdAt;
// 추가 필드
  @override
  final String? location;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'Checkin(checkinId: $checkinId, habitId: $habitId, ownerId: $ownerId, waveId: $waveId, content: $content, photo: $photo, value: $value, score: $score, createdAt: $createdAt, location: $location, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckinImpl &&
            (identical(other.checkinId, checkinId) ||
                other.checkinId == checkinId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      checkinId,
      habitId,
      ownerId,
      waveId,
      content,
      photo,
      value,
      score,
      createdAt,
      location,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of Checkin
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckinImplCopyWith<_$CheckinImpl> get copyWith =>
      __$$CheckinImplCopyWithImpl<_$CheckinImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckinImplToJson(
      this,
    );
  }
}

abstract class _Checkin implements Checkin {
  const factory _Checkin(
      {required final String checkinId,
      required final String habitId,
      required final String ownerId,
      final String? waveId,
      final String? content,
      final CheckinPhoto? photo,
      required final double value,
      final int score,
      required final DateTime createdAt,
      final String? location,
      final Map<String, dynamic>? metadata}) = _$CheckinImpl;

  factory _Checkin.fromJson(Map<String, dynamic> json) = _$CheckinImpl.fromJson;

  @override
  String get checkinId;
  @override
  String get habitId;
  @override
  String get ownerId;
  @override
  String? get waveId;
  @override
  String? get content;
  @override
  CheckinPhoto? get photo;
  @override
  double get value;
  @override
  int get score;
  @override
  DateTime get createdAt; // 추가 필드
  @override
  String? get location;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of Checkin
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckinImplCopyWith<_$CheckinImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
