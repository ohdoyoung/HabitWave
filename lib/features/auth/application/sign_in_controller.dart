// import 'dart:async';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:habitwave/services/auth_service.dart';

// final signInControllerProvider = AsyncNotifierProvider<SignInController, void>(
//   SignInController.new,
// );

// class SignInController extends AsyncNotifier<void> {
//   @override
//   FutureOr<void> build() {
//     // No-op
//   }

//   Future<void> signIn({required String email, required String password}) async {
//     state = const AsyncValue.loading();
//     final authService = ref.read(authServiceProvider);
//     state = await AsyncValue.guard(
//       () => authService.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       ),
//     );
//   }
// }
