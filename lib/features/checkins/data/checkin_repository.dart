import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habitwave/features/checkins/domain/checkin.dart';
import 'package:habitwave/services/firestore_service.dart';
import 'package:habitwave/services/auth_service.dart';

class CheckinRepository {
  CheckinRepository(this._firestoreService, this._authService);
  
  final FirestoreService _firestoreService;
  final AuthService _authService;

  /// 습관의 체크인 목록을 실시간으로 스트림
  Stream<List<Checkin>> watchHabitCheckins(String habitId) {
    return _firestoreService.watchHabitCheckins(habitId);
  }

  /// 웨이브의 체크인 목록을 실시간으로 스트림
  Stream<List<Checkin>> watchWaveCheckins(String waveId) {
    return _firestoreService.watchWaveCheckins(waveId);
  }

  /// 사용자의 체크인 목록을 가져오기
  Future<List<Checkin>> getUserCheckins() async {
    final userId = _authService.uid;
    if (userId == null) return [];
    
    return await _firestoreService.getUserCheckins(userId);
  }

  /// 습관의 체크인 목록을 가져오기
  Future<List<Checkin>> getHabitCheckins(String habitId) async {
    return await _firestoreService.getHabitCheckins(habitId);
  }

  /// 웨이브의 체크인 목록을 가져오기
  Future<List<Checkin>> getWaveCheckins(String waveId) async {
    return await _firestoreService.getWaveCheckins(waveId);
  }

  /// 체크인 생성
  Future<String> createCheckin(Checkin checkin) async {
    return await _firestoreService.createCheckin(checkin);
  }

  /// 체크인 삭제
  Future<void> deleteCheckin(String checkinId) async {
    await _firestoreService.deleteCheckin(checkinId);
  }

  /// 체크인 가져오기
  Future<Checkin?> getCheckin(String checkinId) async {
    return await _firestoreService.getCheckin(checkinId);
  }
}

/// CheckinRepository Provider
final checkinRepositoryProvider = Provider<CheckinRepository>((ref) {
  final firestoreService = FirestoreService.instance;
  final authService = ref.watch(authServiceProvider);
  return CheckinRepository(firestoreService, authService);
});

/// 습관 체크인 목록 Stream Provider
final habitCheckinsStreamProvider = StreamProvider.family<List<Checkin>, String>((ref, habitId) {
  final repository = ref.watch(checkinRepositoryProvider);
  return repository.watchHabitCheckins(habitId);
});

/// 웨이브 체크인 목록 Stream Provider
final waveCheckinsStreamProvider = StreamProvider.family<List<Checkin>, String>((ref, waveId) {
  final repository = ref.watch(checkinRepositoryProvider);
  return repository.watchWaveCheckins(waveId);
});

/// 사용자 체크인 목록 Future Provider
final userCheckinsProvider = FutureProvider<List<Checkin>>((ref) async {
  final repository = ref.watch(checkinRepositoryProvider);
  return await repository.getUserCheckins();
});
