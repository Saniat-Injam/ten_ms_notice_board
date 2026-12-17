import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:ten_ms_notice_board/features/splash/presentation/providers/splash_notifier.dart';

import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/constants/logo_paths.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(splashProvider);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.splashBackgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSpacing.splashPadding,
            child: Column(
              children: [
                const Spacer(),
                Center(
                  child: Image.asset(
                    LogoPaths.appLogo,
                    height: AppSpacing.splashLogoSize,
                    width: AppSpacing.splashLogoSize,
                    fit: BoxFit.contain,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: AppSpacing.splashLoaderBottom,
                  child: SpinKitFadingCircle(
                    color: AppColors.primary,
                    size: AppSpacing.splashLoaderSize,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
