// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frequency.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DaysOfWeekFrequencyImpl _$$DaysOfWeekFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$DaysOfWeekFrequencyImpl(
      days: (json['days'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DaysOfWeekFrequencyImplToJson(
        _$DaysOfWeekFrequencyImpl instance) =>
    <String, dynamic>{
      'days': instance.days,
      'runtimeType': instance.$type,
    };

_$CronFrequencyImpl _$$CronFrequencyImplFromJson(Map<String, dynamic> json) =>
    _$CronFrequencyImpl(
      cronExpression: json['cronExpression'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$CronFrequencyImplToJson(_$CronFrequencyImpl instance) =>
    <String, dynamic>{
      'cronExpression': instance.cronExpression,
      'runtimeType': instance.$type,
    };
