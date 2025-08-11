// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HabitImpl _$$HabitImplFromJson(Map<String, dynamic> json) => _$HabitImpl(
      habitId: json['habitId'] as String,
      ownerId: json['ownerId'] as String,
      title: json['title'] as String,
      goalType: $enumDecode(_$GoalTypeEnumMap, json['goalType']),
      target: (json['target'] as num).toInt(),
      frequency: json['frequency'] as Map<String, dynamic>,
      visibility: json['visibility'] as String,
      waveId: json['waveId'] as String?,
      streakCount: (json['streakCount'] as num?)?.toInt() ?? 0,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      archived: json['archived'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$HabitImplToJson(_$HabitImpl instance) =>
    <String, dynamic>{
      'habitId': instance.habitId,
      'ownerId': instance.ownerId,
      'title': instance.title,
      'goalType': _$GoalTypeEnumMap[instance.goalType]!,
      'target': instance.target,
      'frequency': instance.frequency,
      'visibility': instance.visibility,
      'waveId': instance.waveId,
      'streakCount': instance.streakCount,
      'startDate': instance.startDate?.toIso8601String(),
      'archived': instance.archived,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$GoalTypeEnumMap = {
  GoalType.boolean: 'boolean',
  GoalType.counter: 'counter',
  GoalType.duration: 'duration',
};
