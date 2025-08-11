import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habitwave/features/habits/domain/habit.dart';
import 'package:habitwave/services/firestore_service.dart';
import 'package:habitwave/services/auth_service.dart';

class HabitRepository {
  HabitRepository(this._firestoreService, this._authService);

  final FirestoreService _firestoreService;
  final AuthService _authService;

  /// 사용자의 습관 목록을 실시간으로 스트림
  Stream<List<Habit>> watchUserHabits() {
    final userId = _authService.uid;
    if (userId == null) {
      return Stream.error('사용자 정보를 찾을 수 없습니다. 로그인해주세요.');
    }

    return _firestoreService.watchUserHabits(userId);
  }

  /// 사용자의 습관 목록을 한 번 가져오기
  Future<List<Habit>> getUserHabits() async {
    final userId = _authService.uid;
    if (userId == null) {
      throw Exception('사용자 정보를 찾을 수 없습니다. 로그인해주세요.');
    }

    return await _firestoreService.getUserHabits(userId);
  }

  /// 습관 생성
  Future<String> createHabit(Habit habit) async {
    final userId = _authService.uid;
    if (userId == null) {
      throw Exception('사용자 정보를 찾을 수 없습니다. 로그인해주세요.');
    }

    return await _firestoreService.createHabit(habit);
  }

  /// 습관 업데이트
  Future<void> updateHabit(Habit habit) async {
    final userId = _authService.uid;
    if (userId == null) {
      throw Exception('사용자 정보를 찾을 수 없습니다. 로그인해주세요.');
    }

    await _firestoreService.updateHabit(habit);
  }

  /// 습관 삭제
  Future<void> deleteHabit(String habitId) async {
    final userId = _authService.uid;
    if (userId == null) {
      throw Exception('사용자 정보를 찾을 수 없습니다. 로그인해주세요.');
    }

    await _firestoreService.deleteHabit(habitId);
  }

  /// 습관 가져오기
  Future<Habit?> getHabit(String habitId) async {
    final userId = _authService.uid;
    if (userId == null) {
      throw Exception('사용자 정보를 찾을 수 없습니다. 로그인해주세요.');
    }

    return await _firestoreService.getHabit(habitId);
  }
}

/// HabitRepository Provider
final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  final firestoreService = FirestoreService.instance;
  final authService = ref.watch(authServiceProvider);
  return HabitRepository(firestoreService, authService);
});

/// 사용자 습관 목록 Stream Provider
final userHabitsStreamProvider = StreamProvider<List<Habit>>((ref) {
  final repository = ref.watch(habitRepositoryProvider);
  return repository.watchUserHabits();
});

/// 사용자 습관 목록 Future Provider
final userHabitsProvider = FutureProvider<List<Habit>>((ref) async {
  final repository = ref.watch(habitRepositoryProvider);
  return await repository.getUserHabits();
});
