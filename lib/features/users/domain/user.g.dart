// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      uid: json['uid'] as String,
      displayName: json['displayName'] as String,
      photoURL: json['photoURL'] as String?,
      email: json['email'] as String?,
      bio: json['bio'] as String?,
      timezone: json['timezone'] as String? ?? 'Asia/Seoul',
      premium: json['premium'] as bool? ?? false,
      premiumTier: json['premiumTier'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastActiveAt: json['lastActiveAt'] == null
          ? null
          : DateTime.parse(json['lastActiveAt'] as String),
      interests: (json['interests'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      preferredTime: json['preferredTime'] as String?,
      skillLevel: json['skillLevel'] as String?,
      matchingPreferences: json['matchingPreferences'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'displayName': instance.displayName,
      'photoURL': instance.photoURL,
      'email': instance.email,
      'bio': instance.bio,
      'timezone': instance.timezone,
      'premium': instance.premium,
      'premiumTier': instance.premiumTier,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastActiveAt': instance.lastActiveAt?.toIso8601String(),
      'interests': instance.interests,
      'preferredTime': instance.preferredTime,
      'skillLevel': instance.skillLevel,
      'matchingPreferences': instance.matchingPreferences,
    };
