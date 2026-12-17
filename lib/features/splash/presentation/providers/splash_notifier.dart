import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../routes/app_routes.dart';
import '../../../notice_board/presentation/providers/notice_board_provider.dart';

part 'splash_notifier.g.dart';

@riverpod
class SplashNotifier extends _$SplashNotifier {
  Timer? _navigationTimer;

  @override
  void build() {
    ref.onDispose(() {
      _navigationTimer?.cancel();
    });
    // Preload notices during the splash delay so the screen renders immediately.
    ref.read(noticeBoardProvider);
    navigateToNextScreen();
  }

  void navigateToNextScreen() {
    _navigationTimer?.cancel();
    // It is intented 6000 ms for testing purpose
    _navigationTimer = Timer(const Duration(milliseconds: 6000), () {
      if (!ref.mounted) return;
      ref.read(appRouterProvider).go(AppRoutes.noticeBoardScreen);
    });
  }
}
