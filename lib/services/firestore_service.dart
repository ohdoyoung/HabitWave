import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:habitwave/features/habits/domain/habit.dart';
import 'package:habitwave/features/users/domain/user.dart' as app_user;
import 'package:habitwave/features/waves/domain/wave.dart';
import 'package:habitwave/features/waves/domain/wave_member.dart';
import 'package:habitwave/features/checkins/domain/checkin.dart';

class FirestoreService {
  FirestoreService._() { 
    _fs.settings = const Settings(persistenceEnabled: true); 
  }
  static final FirestoreService instance = FirestoreService._();
  final FirebaseFirestore _fs = FirebaseFirestore.instance;
  FirebaseFirestore get db => _fs;

  // 컬렉션 참조들
  CollectionReference<Map<String, dynamic>> get users => _fs.collection('users');
  CollectionReference<Map<String, dynamic>> get habits => _fs.collection('habits');
  CollectionReference<Map<String, dynamic>> get waves => _fs.collection('waves');
  CollectionReference<Map<String, dynamic>> get waveMembers => _fs.collection('wave_members');
  CollectionReference<Map<String, dynamic>> get checkins => _fs.collection('checkins');

  // 사용자 관련 메서드
  Future<void> createUser(app_user.User user) async {
    await users.doc(user.uid).set(user.toJson());
  }

  Future<app_user.User?> getUser(String userId) async {
    final doc = await users.doc(userId).get();
    if (doc.exists) {
      return app_user.User.fromJson(doc.data()!);
    }
    return null;
  }

  Future<void> updateUser(app_user.User user) async {
    await users.doc(user.uid).update(user.toJson());
  }

  Future<void> deleteUser(String userId) async {
    await users.doc(userId).delete();
  }

  // 습관 관련 메서드
  Future<String> createHabit(Habit habit) async {
    final docRef = await habits.add(habit.toJson());
    return docRef.id;
  }

  Future<Habit?> getHabit(String habitId) async {
    final doc = await habits.doc(habitId).get();
    if (doc.exists) {
      return Habit.fromJson(doc.data()!..['habitId'] = doc.id);
    }
    return null;
  }

  Future<List<Habit>> getUserHabits(String userId) async {
    final querySnapshot = await habits
        .where('ownerId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();
    
    return querySnapshot.docs
        .map((doc) => Habit.fromJson(doc.data()..['habitId'] = doc.id))
        .toList();
  }

  Future<void> updateHabit(Habit habit) async {
    await habits.doc(habit.habitId).update(habit.toJson());
  }

  Future<void> deleteHabit(String habitId) async {
    await habits.doc(habitId).delete();
  }

  // 웨이브 관련 메서드
  Future<String> createWave(Wave wave) async {
    final docRef = await waves.add(wave.toJson());
    return docRef.id;
  }

  Future<Wave?> getWave(String waveId) async {
    final doc = await waves.doc(waveId).get();
    if (doc.exists) {
      return Wave.fromJson(doc.data()!..['waveId'] = doc.id);
    }
    return null;
  }

  Future<List<Wave>> getPublicWaves() async {
    // Wave 모델에 isPublic 필드가 없으므로 일단 모든 웨이브를 가져옴
    final querySnapshot = await waves
        .orderBy('createdAt', descending: true)
        .limit(20)
        .get();
    
    return querySnapshot.docs
        .map((doc) => Wave.fromJson(doc.data()..['waveId'] = doc.id))
        .toList();
  }

  Future<List<Wave>> getUserWaves(String userId) async {
    // Wave 모델에 creatorId 필드가 없으므로 일단 모든 웨이브를 가져옴
    final querySnapshot = await waves
        .orderBy('createdAt', descending: true)
        .get();
    
    return querySnapshot.docs
        .map((doc) => Wave.fromJson(doc.data()..['waveId'] = doc.id))
        .toList();
  }

  Future<void> updateWave(Wave wave) async {
    await waves.doc(wave.waveId).update(wave.toJson());
  }

  Future<void> deleteWave(String waveId) async {
    await waves.doc(waveId).delete();
  }

  // 웨이브 멤버 관련 메서드
  Future<void> joinWave(WaveMember member) async {
    await waveMembers.doc('${member.waveId}_${member.uid}').set(member.toJson());
  }

  Future<void> leaveWave(String waveId, String userId) async {
    await waveMembers.doc('${waveId}_$userId').delete();
  }

  Future<List<WaveMember>> getWaveMembers(String waveId) async {
    final querySnapshot = await waveMembers
        .where('waveId', isEqualTo: waveId)
        .get();
    
    return querySnapshot.docs
        .map((doc) => WaveMember.fromJson(doc.data()..['id'] = doc.id))
        .toList();
  }

  Future<List<WaveMember>> getUserWaveMemberships(String userId) async {
    final querySnapshot = await waveMembers
        .where('uid', isEqualTo: userId)
        .get();
    
    return querySnapshot.docs
        .map((doc) => WaveMember.fromJson(doc.data()..['id'] = doc.id))
        .toList();
  }

  // 체크인 관련 메서드
  Future<String> createCheckin(Checkin checkin) async {
    final docRef = await checkins.add(checkin.toJson());
    return docRef.id;
  }

  Future<Checkin?> getCheckin(String checkinId) async {
    final doc = await checkins.doc(checkinId).get();
    if (doc.exists) {
      return Checkin.fromJson(doc.data()!..['id'] = doc.id);
    }
    return null;
  }

  Future<List<Checkin>> getHabitCheckins(String habitId) async {
    final querySnapshot = await checkins
        .where('habitId', isEqualTo: habitId)
        .orderBy('createdAt', descending: true)
        .get();
    
    return querySnapshot.docs
        .map((doc) => Checkin.fromJson(doc.data()..['checkinId'] = doc.id))
        .toList();
  }

  Future<List<Checkin>> getWaveCheckins(String waveId) async {
    final querySnapshot = await checkins
        .where('waveId', isEqualTo: waveId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .get();
    
    return querySnapshot.docs
        .map((doc) => Checkin.fromJson(doc.data()..['checkinId'] = doc.id))
        .toList();
  }

  Future<List<Checkin>> getUserCheckins(String userId) async {
    final querySnapshot = await checkins
        .where('ownerId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .get();
    
    return querySnapshot.docs
        .map((doc) => Checkin.fromJson(doc.data()..['checkinId'] = doc.id))
        .toList();
  }

  Future<void> deleteCheckin(String checkinId) async {
    await checkins.doc(checkinId).delete();
  }

  // 실시간 스트림
  Stream<List<Habit>> watchUserHabits(String userId) {
    return habits
        .where('ownerId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Habit.fromJson(doc.data()..['habitId'] = doc.id))
            .toList());
  }

  Stream<List<Checkin>> watchHabitCheckins(String habitId) {
    return checkins
        .where('habitId', isEqualTo: habitId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Checkin.fromJson(doc.data()..['checkinId'] = doc.id))
            .toList());
  }

  Stream<List<Checkin>> watchWaveCheckins(String waveId) {
    return checkins
        .where('waveId', isEqualTo: waveId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Checkin.fromJson(doc.data()..['checkinId'] = doc.id))
            .toList());
  }

  Stream<List<WaveMember>> watchWaveMembers(String waveId) {
    return waveMembers
        .where('waveId', isEqualTo: waveId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => WaveMember.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }
}
