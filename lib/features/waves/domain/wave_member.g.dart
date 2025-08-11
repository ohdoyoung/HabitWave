// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wave_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WaveMemberImpl _$$WaveMemberImplFromJson(Map<String, dynamic> json) =>
    _$WaveMemberImpl(
      waveId: json['waveId'] as String,
      uid: json['uid'] as String,
      role: json['role'] as String? ?? 'member',
      status: json['status'] as String? ?? 'active',
      joinedAt: DateTime.parse(json['joinedAt'] as String),
      leftAt: json['leftAt'] == null
          ? null
          : DateTime.parse(json['leftAt'] as String),
      totalScore: (json['totalScore'] as num?)?.toInt(),
      rank: (json['rank'] as num?)?.toInt(),
      stats: json['stats'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$WaveMemberImplToJson(_$WaveMemberImpl instance) =>
    <String, dynamic>{
      'waveId': instance.waveId,
      'uid': instance.uid,
      'role': instance.role,
      'status': instance.status,
      'joinedAt': instance.joinedAt.toIso8601String(),
      'leftAt': instance.leftAt?.toIso8601String(),
      'totalScore': instance.totalScore,
      'rank': instance.rank,
      'stats': instance.stats,
    };
