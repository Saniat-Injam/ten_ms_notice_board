import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/common/widgets/custom_text.dart';
import '../../../../core/utils/constants/app_sizer.dart';
import '../../../authentication/presentation/providers/login_provider.dart';
import '../providers/splash_provider.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(splashControllerProvider);
    ref.watch(loginControllerProvider);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [CustomText(text: 'This is Splash Screen')],
          ),
        ),
      ),
    );
  }
}
