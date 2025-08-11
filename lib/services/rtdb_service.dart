import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Realtime Database 서비스
class RTDBService {
  final FirebaseDatabase _database = FirebaseDatabase.instance;

  /// 데이터 읽기
  Future<DatabaseEvent> getData(String path) async {
    return await _database.ref(path).once();
  }

  /// 데이터 스트림
  Stream<DatabaseEvent> dataStream(String path) {
    return _database.ref(path).onValue;
  }

  /// 데이터 설정
  Future<void> setData(String path, dynamic data) async {
    await _database.ref(path).set(data);
  }

  /// 데이터 업데이트
  Future<void> updateData(String path, Map<String, dynamic> data) async {
    await _database.ref(path).update(data);
  }

  /// 데이터 삭제
  Future<void> deleteData(String path) async {
    await _database.ref(path).remove();
  }

  /// 숫자 증가
  Future<void> increment(String path, int value) async {
    await _database.ref(path).set(ServerValue.increment(value));
  }

  /// 쿼리 실행
  Future<DatabaseEvent> query(
    String path, {
    Query Function(Query query)? queryBuilder,
  }) async {
    Query query = _database.ref(path);

    if (queryBuilder != null) {
      query = queryBuilder(query);
    }

    return await query.once();
  }

  /// 쿼리 스트림
  Stream<DatabaseEvent> queryStream(
    String path, {
    Query Function(Query query)? queryBuilder,
  }) {
    Query query = _database.ref(path);

    if (queryBuilder != null) {
      query = queryBuilder(query);
    }

    return query.onValue;
  }

  /// 리더보드 점수 업데이트
  Future<void> updateLeaderboardScore(
    String waveId,
    String windowKey,
    String uid,
    Map<String, dynamic> scoreData,
  ) async {
    final path = 'leaderboards/$waveId/$windowKey/$uid';
    await setData(path, scoreData);
  }

  /// 리더보드 점수 증가
  Future<void> incrementLeaderboardScore(
    String waveId,
    String windowKey,
    String uid,
    int score,
  ) async {
    final path = 'leaderboards/$waveId/$windowKey/$uid/score';
    await increment(path, score);
  }

  /// 사용자 프레즌스 설정
  Future<void> setUserPresence(
    String uid,
    Map<String, dynamic> presenceData,
  ) async {
    final path = 'presence/$uid';
    await setData(path, presenceData);
  }

  /// 사용자 프레즌스 삭제
  Future<void> removeUserPresence(String uid) async {
    final path = 'presence/$uid';
    await deleteData(path);
  }

  /// Wave 활동 상태 업데이트
  Future<void> updateWaveActivity(
    String waveId,
    Map<String, dynamic> activityData,
  ) async {
    final path = 'waveActivity/$waveId';
    await setData(path, activityData);
  }

  /// 카운터 증가
  Future<void> incrementCounter(String path, int value) async {
    await increment(path, value);
  }

  /// 좋아요 카운터 증가
  Future<void> incrementLikeCount(String targetType, String targetId) async {
    final path = 'counters/likes/$targetType/$targetId';
    await increment(path, 1);
  }

  /// 좋아요 카운터 감소
  Future<void> decrementLikeCount(String targetType, String targetId) async {
    final path = 'counters/likes/$targetType/$targetId';
    await increment(path, -1);
  }

  /// 댓글 카운터 증가
  Future<void> incrementCommentCount(String targetType, String targetId) async {
    final path = 'counters/comments/$targetType/$targetId';
    await increment(path, 1);
  }

  /// 댓글 카운터 감소
  Future<void> decrementCommentCount(String targetType, String targetId) async {
    final path = 'counters/comments/$targetType/$targetId';
    await increment(path, -1);
  }
}

/// RTDBService Provider
final rtdbServiceProvider = Provider<RTDBService>((ref) {
  return RTDBService();
});
