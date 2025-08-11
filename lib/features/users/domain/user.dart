import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String uid,
    required String displayName,
    String? photoURL,
    String? email,
    String? bio,
    @Default('Asia/Seoul') String timezone,
    @Default(false) bool premium,
    String? premiumTier, // free, plus, pro
    required DateTime createdAt,
    DateTime? lastActiveAt,
    // 매칭을 위한 추가 필드
    List<String>? interests,
    String? preferredTime, // morning, afternoon, evening, night
    String? skillLevel, // beginner, intermediate, advanced
    Map<String, dynamic>? matchingPreferences,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

extension UserExtension on User {
  bool get isPremium => premium && premiumTier != null;
  bool get isPro => premiumTier == 'pro';
  bool get isPlus => premiumTier == 'plus';

  String get displayNameOrEmail =>
      displayName.isNotEmpty ? displayName : email?.split('@').first ?? 'User';

  bool get hasProfile => photoURL != null || bio != null;
}
