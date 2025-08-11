// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkin.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckinPhotoImpl _$$CheckinPhotoImplFromJson(Map<String, dynamic> json) =>
    _$CheckinPhotoImpl(
      originalURL: json['originalURL'] as String,
      thumbURL: json['thumbURL'] as String,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
    );

Map<String, dynamic> _$$CheckinPhotoImplToJson(_$CheckinPhotoImpl instance) =>
    <String, dynamic>{
      'originalURL': instance.originalURL,
      'thumbURL': instance.thumbURL,
      'width': instance.width,
      'height': instance.height,
    };

_$CheckinImpl _$$CheckinImplFromJson(Map<String, dynamic> json) =>
    _$CheckinImpl(
      checkinId: json['checkinId'] as String,
      habitId: json['habitId'] as String,
      ownerId: json['ownerId'] as String,
      waveId: json['waveId'] as String?,
      content: json['content'] as String?,
      photo: json['photo'] == null
          ? null
          : CheckinPhoto.fromJson(json['photo'] as Map<String, dynamic>),
      value: (json['value'] as num).toDouble(),
      score: (json['score'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      location: json['location'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$CheckinImplToJson(_$CheckinImpl instance) =>
    <String, dynamic>{
      'checkinId': instance.checkinId,
      'habitId': instance.habitId,
      'ownerId': instance.ownerId,
      'waveId': instance.waveId,
      'content': instance.content,
      'photo': instance.photo,
      'value': instance.value,
      'score': instance.score,
      'createdAt': instance.createdAt.toIso8601String(),
      'location': instance.location,
      'metadata': instance.metadata,
    };
