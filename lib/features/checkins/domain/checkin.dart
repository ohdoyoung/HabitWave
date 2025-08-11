import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkin.freezed.dart';
part 'checkin.g.dart';

@freezed
class CheckinPhoto with _$CheckinPhoto {
  const factory CheckinPhoto({
    required String originalURL,
    required String thumbURL,
    required int width,
    required int height,
  }) = _CheckinPhoto;

  factory CheckinPhoto.fromJson(Map<String, dynamic> json) =>
      _$CheckinPhotoFromJson(json);
}

@freezed
class Checkin with _$Checkin {
  const factory Checkin({
    required String checkinId,
    required String habitId,
    required String ownerId,
    String? waveId,
    String? content,
    CheckinPhoto? photo,
    required double value,
    @Default(0) int score,
    required DateTime createdAt,
    // 추가 필드
    String? location,
    Map<String, dynamic>? metadata,
  }) = _Checkin;

  factory Checkin.fromJson(Map<String, dynamic> json) =>
      _$CheckinFromJson(json);
}

extension CheckinExtension on Checkin {
  bool get hasPhoto => photo != null;
  bool get hasContent => content != null && content!.isNotEmpty;
  bool get hasWave => waveId != null;

  bool get isToday {
    final now = DateTime.now();
    final checkinDate = DateTime(
      createdAt.year,
      createdAt.month,
      createdAt.day,
    );
    final today = DateTime(now.year, now.month, now.day);
    return checkinDate.isAtSameMomentAs(today);
  }

  bool get isYesterday {
    final now = DateTime.now();
    final checkinDate = DateTime(
      createdAt.year,
      createdAt.month,
      createdAt.day,
    );
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    return checkinDate.isAtSameMomentAs(yesterday);
  }

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inMinutes < 1) return '방금 전';
    if (difference.inMinutes < 60) return '${difference.inMinutes}분 전';
    if (difference.inHours < 24) return '${difference.inHours}시간 전';
    if (difference.inDays < 7) return '${difference.inDays}일 전';
    if (difference.inDays < 30) return '${(difference.inDays / 7).floor()}주 전';
    return '${(difference.inDays / 30).floor()}개월 전';
  }

  String get displayValue {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1);
  }
}
