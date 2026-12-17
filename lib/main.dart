import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_ms_notice_board/features/splash/presentation/widgets/splash_logo_preloader.dart';

import 'my_app.dart';
import 'core/localization/app_localization.dart';
import 'core/utils/logging/logger_for_main.dart';

// import 'package:notification_services_android_ios/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // -*-*- Load environment variables -*-*-
  // await dotenv.load(fileName: '.env'); // Must need to initialize before Firebase

  // -*-*- Firebase Initialization -*-*-
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // -*-*- Initialize Local Notification Service -*-*-
  // final localNotificationService = LocalNotificationService.instance();
  // await localNotificationService.init();

  // -*-*- Initialize Firebase Messaging Service -*-*-
  // final firebaseMessagingService = FirebaseMessagingService.instance();
  // await firebaseMessagingService.init(
  //   localNotificationService: localNotificationService,
  // );

  // Preload splash logo.
  await SplashLogoPreloader.preload();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  Logger.init(kReleaseMode ? LogMode.live : LogMode.debug);

  runApp(
    EasyLocalization(
      supportedLocales: AppLocalization.supportedLocales,
      path: AppLocalization.translationsPath,
      fallbackLocale: AppLocalization.fallbackLocale,
      useFallbackTranslations: true,
      saveLocale: true,
      child: const ProviderScope(child: MyApp()),
      // child: DevicePreview(
      //   enabled: !kReleaseMode,
      //   builder: (context) => const ProviderScope(child: MyApp()),
      // ),
    ),
  );
  // runApp(
  //   DevicePreview(
  //     enabled: !kReleaseMode,
  //     builder: (context) => const ProviderScope(child: MyApp()),
  //   ),
  // );
}
