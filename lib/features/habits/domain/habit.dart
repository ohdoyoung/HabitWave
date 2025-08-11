import 'package:freezed_annotation/freezed_annotation.dart';
part 'habit.freezed.dart';
part 'habit.g.dart';

enum GoalType { boolean, counter, duration }

@freezed
class Habit with _$Habit {
  const factory Habit({
    required String habitId,
    required String ownerId,
    required String title,
    required GoalType goalType,
    required int target, // boolean=1, counter=횟수, duration=분
    required Map<String, dynamic> frequency, // {daysOfWeek: [...] } or {cron: "..."}
    required String visibility, // private|wave|public
    String? waveId,
    @Default(0) int streakCount,
    DateTime? startDate,
    @Default(false) bool archived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Habit;

  factory Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);
}
