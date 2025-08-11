// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wave.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WaveImpl _$$WaveImplFromJson(Map<String, dynamic> json) => _$WaveImpl(
      waveId: json['waveId'] as String,
      groupId: json['groupId'] as String,
      window: json['window'] as String,
      startAt: DateTime.parse(json['startAt'] as String),
      endAt: DateTime.parse(json['endAt'] as String),
      capacity: (json['capacity'] as num?)?.toInt() ?? 25,
      active: json['active'] as bool? ?? true,
      activityHealth: (json['activityHealth'] as num?)?.toDouble() ?? 0.0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      name: json['name'] as String?,
      description: json['description'] as String?,
      topic: json['topic'] as String?,
      settings: json['settings'] as Map<String, dynamic>?,
      memberCount: (json['memberCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$WaveImplToJson(_$WaveImpl instance) =>
    <String, dynamic>{
      'waveId': instance.waveId,
      'groupId': instance.groupId,
      'window': instance.window,
      'startAt': instance.startAt.toIso8601String(),
      'endAt': instance.endAt.toIso8601String(),
      'capacity': instance.capacity,
      'active': instance.active,
      'activityHealth': instance.activityHealth,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'name': instance.name,
      'description': instance.description,
      'topic': instance.topic,
      'settings': instance.settings,
      'memberCount': instance.memberCount,
    };
