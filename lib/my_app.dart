import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_ms_notice_board/routes/app_routes.dart';

import 'core/utils/constants/app_sizer.dart';
import 'core/utils/constants/app_sizes.dart';
import 'core/utils/helpers/platform_helper.dart';
import 'core/utils/helpers/theme_helper.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      themeMode: ThemeMode.system,
      theme: ThemeHelper.getLightTheme().copyWith(
        pageTransitionsTheme: PlatformUtils.fadePageTransitionsTheme,
      ),
      darkTheme: ThemeHelper.getDarkTheme().copyWith(
        pageTransitionsTheme: PlatformUtils.fadePageTransitionsTheme,
      ),
      routerConfig: router,
      builder: (context, child) {
        AppSizes().init(context);
        return Sizer(
          builder: (context, orientation, deviceType) {
            return child ?? const SizedBox.shrink();
          },
        );
      },
    );
  }
}
