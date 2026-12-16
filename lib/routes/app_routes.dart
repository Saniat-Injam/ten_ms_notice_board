import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/common/screens/error_screen.dart';
import '../features/authentication/presentation/screens/login_screen.dart';
import '../features/authentication/presentation/screens/sign_up_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/notice_board/presentation/screens/notice_board_screen.dart';
import '../features/splash_screen/presentation/screens/splash_screen.dart';

part 'app_routes.g.dart';

class AppRoutes {
  AppRoutes._();

  static const String splashScreen = '/splash';
  static const String homeScreen = '/home';
  static const String loginScreen = '/login';
  static const String signUpScreen = '/signup';
  static const String noticeBoardScreen = '/notice';

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: splashScreen,
    routes: [
      GoRoute(
        path: splashScreen,
        pageBuilder: (context, state) =>
            const MaterialPage(child: SplashScreen()),
      ),
      GoRoute(
        path: homeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: signUpScreen,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: noticeBoardScreen,
        builder: (context, state) => const NoticeBoardScreen(),
      ),
    ],
    errorPageBuilder: (context, state) =>
        const MaterialPage(child: ErrorScreen()),
  );
}

@riverpod
GoRouter appRouter(Ref ref) {
  return AppRoutes.router;
}
