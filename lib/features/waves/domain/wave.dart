import 'package:freezed_annotation/freezed_annotation.dart';

part 'wave.freezed.dart';
part 'wave.g.dart';

@freezed
class Wave with _$Wave {
  const factory Wave({
    required String waveId,
    required String groupId,
    required String window, // daily, weekly, monthly
    required DateTime startAt,
    required DateTime endAt,
    @Default(25) int capacity,
    @Default(true) bool active,
    @Default(0.0) double activityHealth, // 0.0 ~ 1.0
    required DateTime createdAt,
    DateTime? updatedAt,
    // 추가 필드
    String? name,
    String? description,
    String? topic,
    Map<String, dynamic>? settings,
    int? memberCount,
  }) = _Wave;

  factory Wave.fromJson(Map<String, dynamic> json) => _$WaveFromJson(json);
}

extension WaveExtension on Wave {
  bool get isDaily => window == 'daily';
  bool get isWeekly => window == 'weekly';
  bool get isMonthly => window == 'monthly';

  bool get isActive => active;
  bool get isFull => memberCount != null && memberCount! >= capacity;
  bool get hasSpace => memberCount == null || memberCount! < capacity;

  bool get isOngoing {
    final now = DateTime.now();
    return now.isAfter(startAt) && now.isBefore(endAt);
  }

  bool get isEnded => DateTime.now().isAfter(endAt);
  bool get isUpcoming => DateTime.now().isBefore(startAt);

  Duration get duration => endAt.difference(startAt);
  Duration get remaining {
    final now = DateTime.now();
    if (now.isAfter(endAt)) return Duration.zero;
    return endAt.difference(now);
  }

  double get progress {
    final now = DateTime.now();
    if (now.isBefore(startAt)) return 0.0;
    if (now.isAfter(endAt)) return 1.0;

    final total = endAt.difference(startAt).inMilliseconds;
    final elapsed = now.difference(startAt).inMilliseconds;
    return elapsed / total;
  }

  String get displayWindow {
    switch (window) {
      case 'daily':
        return '일간';
      case 'weekly':
        return '주간';
      case 'monthly':
        return '월간';
      default:
        return window;
    }
  }

  String get displayName => name ?? '$displayWindow 챌린지';
}
