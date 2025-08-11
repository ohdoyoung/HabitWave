import 'package:freezed_annotation/freezed_annotation.dart';

part 'frequency.freezed.dart';
part 'frequency.g.dart';

@freezed
class Frequency with _$Frequency {
  const factory Frequency.daysOfWeek({
    required List<int> days, // 0=일요일, 1=월요일, ..., 6=토요일
  }) = DaysOfWeekFrequency;

  const factory Frequency.cron({required String cronExpression}) =
      CronFrequency;

  factory Frequency.fromJson(Map<String, dynamic> json) =>
      _$FrequencyFromJson(json);
}

extension FrequencyExtension on Frequency {
  bool isActiveOnDay(DateTime date) {
    return when(
      daysOfWeek: (days) => days.contains(date.weekday % 7),
      cron: (cronExpression) {
        // 간단한 cron 파싱 (실제로는 cron 패키지 사용 권장)
        // 예: "0 9 * * 1-5" -> 평일 오전 9시
        return _parseCron(cronExpression, date);
      },
    );
  }

  String get displayText {
    return when(
      daysOfWeek: (days) {
        if (days.length == 7) return '매일';
        if (days.length == 5 && [1, 2, 3, 4, 5].every((d) => days.contains(d)))
          return '평일';
        if (days.length == 2 && [0, 6].every((d) => days.contains(d)))
          return '주말';

        final dayNames = ['일', '월', '화', '수', '목', '금', '토'];
        return days.map((d) => dayNames[d]).join(', ');
      },
      cron: (cronExpression) => '커스텀 스케줄',
    );
  }

  bool _parseCron(String cronExpression, DateTime date) {
    // 간단한 구현 - 실제로는 cron 패키지 사용 권장
    final parts = cronExpression.split(' ');
    if (parts.length < 5) return false;

    // 요일 체크 (0=일요일, 1=월요일, ..., 6=토요일)
    final dayOfWeek = parts[4];
    if (dayOfWeek == '*') return true;

    final currentDay = date.weekday % 7;
    if (dayOfWeek.contains('-')) {
      final range = dayOfWeek.split('-');
      final start = int.tryParse(range[0]) ?? 0;
      final end = int.tryParse(range[1]) ?? 6;
      return currentDay >= start && currentDay <= end;
    }

    return dayOfWeek.split(',').any((d) => int.tryParse(d) == currentDay);
  }
}
