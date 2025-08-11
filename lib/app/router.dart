import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habitwave/features/auth/presentation/sign_in_page.dart';
import 'package:habitwave/services/auth_service.dart';
import '../features/auth/presentation/splash_page.dart';
import '../features/habits/presentation/my_habits_page.dart';
import '../features/waves/presentation/wave_browser_page.dart';
import '../features/checkins/presentation/wave_feed_page.dart';
import '../features/users/presentation/profile_page.dart';
import '../features/leaderboard/presentation/leaderboard_page.dart';
import 'layout/main_layout.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (_, __) => const SplashPage()),
      GoRoute(path: '/sign-in', builder: (_, __) => const SignInPage()),
      GoRoute(
        path: '/habits',
        builder: (_, __) => const MainLayout(
          currentIndex: 0,
          child: MyHabitsPage(),
        ),
      ),
      GoRoute(
        path: '/waves',
        builder: (_, __) => const MainLayout(
          currentIndex: 1,
          child: WaveBrowserPage(),
        ),
      ),
      GoRoute(
        path: '/feed',
        builder: (_, __) => const MainLayout(
          currentIndex: 2,
          child: WaveFeedPage(),
        ),
      ),
      GoRoute(
        path: '/leaderboard',
        builder: (_, __) => const MainLayout(
          currentIndex: 3,
          child: LeaderboardPage(),
        ),
      ),
      GoRoute(
        path: '/profile',
        builder: (_, __) => const MainLayout(
          currentIndex: 4,
          child: ProfilePage(),
        ),
      ),
    ],
    redirect: (context, state) {
      // authState가 로딩 중일 때는 splash 화면을 계속 보여주기 위해 아무것도 하지 않음
      if (authState.isLoading) {
        return null;
      }

      final isSignedIn = authState.valueOrNull != null;
      final location = state.matchedLocation;
      final isAtSplash = location == '/splash';
      final isAtAuthRoute = location == '/sign-in';

      // 스플래시 화면에 있고, 인증 상태가 결정되었다면 적절한 화면으로 리디렉션합니다.
      if (isAtSplash) {
        return isSignedIn ? '/habits' : '/sign-in';
      }

      // 로그인한 사용자가 로그인 페이지에 접근하려 하면 홈으로 리디렉션합니다.
      if (isSignedIn && isAtAuthRoute) {
        return '/habits';
      }
      
      // 로그인하지 않은 사용자가 보호된 페이지에 접근하려 하면 로그인 페이지로 리디렉션합니다.
      if (!isSignedIn && !isAtAuthRoute && !isAtSplash) {
        return '/sign-in';
      }

      return null;
    },
  );
});
