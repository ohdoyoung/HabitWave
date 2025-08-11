import 'package:freezed_annotation/freezed_annotation.dart';

part 'wave_member.freezed.dart';
part 'wave_member.g.dart';

@freezed
class WaveMember with _$WaveMember {
  const factory WaveMember({
    required String waveId,
    required String uid,
    @Default('member') String role, // owner, admin, member
    @Default('active') String status, // active, left, banned
    required DateTime joinedAt,
    DateTime? leftAt,
    // 추가 필드
    int? totalScore,
    int? rank,
    Map<String, dynamic>? stats,
  }) = _WaveMember;

  factory WaveMember.fromJson(Map<String, dynamic> json) =>
      _$WaveMemberFromJson(json);
}

extension WaveMemberExtension on WaveMember {
  bool get isOwner => role == 'owner';
  bool get isAdmin => role == 'admin' || role == 'owner';
  bool get isMember => role == 'member';

  bool get isActive => status == 'active';
  bool get hasLeft => status == 'left';
  bool get isBanned => status == 'banned';

  bool get canModerate => isAdmin;
  bool get canInvite => isAdmin;

  String get displayRole {
    switch (role) {
      case 'owner':
        return '방장';
      case 'admin':
        return '관리자';
      case 'member':
        return '멤버';
      default:
        return role;
    }
  }

  String get displayStatus {
    switch (status) {
      case 'active':
        return '활성';
      case 'left':
        return '탈퇴';
      case 'banned':
        return '차단';
      default:
        return status;
    }
  }
}
