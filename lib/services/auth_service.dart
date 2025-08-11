import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// FirebaseAuth 인스턴스 Provider (주입/테스트 용이)
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

/// Auth 도메인 Service
class AuthService {
  AuthService(this._auth);
  final FirebaseAuth _auth;

  /// 현재 사용자 스트림
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// 현재 사용자
  User? get currentUser => _auth.currentUser;

  /// UID 편의 접근자 (없으면 null)
  String? get uid => _auth.currentUser?.uid;

  /// 익명 로그인
  Future<UserCredential> signInAnonymously() {
    return _auth.signInAnonymously();
  }

  /// 이메일/비밀번호 로그인
  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  /// 이메일/비밀번호 회원가입
  Future<UserCredential> createUserWithEmailAndPassword(
    String email,
    String password,
  ) {
    return _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// 로그아웃
  Future<void> signOut() {
    return _auth.signOut();
  }

  /// 비밀번호 재설정 메일 발송
  Future<void> sendPasswordResetEmail(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  /// 사용자 프로필 업데이트
  Future<void> updateProfile({String? displayName, String? photoURL}) async {
    if (displayName != null) {
      await _auth.currentUser?.updateDisplayName(displayName);
    }
    if (photoURL != null) {
      await _auth.currentUser?.updatePhotoURL(photoURL);
    }
    await _auth.currentUser?.reload();
  }

  /// 이메일 업데이트 (재인증 필요할 수 있음)
  Future<void> updateEmail(String email) {
    return _auth.currentUser!.updateEmail(email);
  }

  /// 비밀번호 업데이트 (재인증 필요할 수 있음)
  Future<void> updatePassword(String password) {
    return _auth.currentUser!.updatePassword(password);
  }

  /// 계정 삭제 (재인증 필요할 수 있음)
  Future<void> deleteAccount() {
    return _auth.currentUser!.delete();
  }

  /// 최근 로그인 요구 작업을 위한 재인증 헬퍼
  Future<void> reauthenticate(AuthCredential credential) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await user.reauthenticateWithCredential(credential);
  }
}

/// AuthService Provider
final authServiceProvider = Provider<AuthService>((ref) {
  final auth = ref.watch(firebaseAuthProvider);
  return AuthService(auth);
});

/// 현재 사용자 Stream Provider (go_router 리프레시에도 사용)
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

/// 로그인 여부 Provider
final isSignedInProvider = Provider<bool>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  return user != null;
});

/// 현재 UID Provider (없으면 null)
final uidProvider = Provider<String?>((ref) {
  return ref.watch(authStateProvider).valueOrNull?.uid;
});
