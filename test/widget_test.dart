import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_ms_notice_board/core/common/screens/error_screen.dart';
import 'package:ten_ms_notice_board/core/localization/app_localization.dart';
import 'package:ten_ms_notice_board/core/utils/constants/app_sizer.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/screens/notice_board_screen.dart';
import 'package:ten_ms_notice_board/features/splash/presentation/screens/splash_screen.dart';
import 'package:ten_ms_notice_board/my_app.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  await EasyLocalization.ensureInitialized();

  testWidgets(
    'App starts on SplashScreen with logo and spinner, then navigates',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: AppLocalization.supportedLocales,
          path: AppLocalization.translationsPath,
          fallbackLocale: AppLocalization.fallbackLocale,
          useFallbackTranslations: true,
          child: const ProviderScope(child: MyApp()),
        ),
      );
      await tester.pump();

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
      expect(find.byType(SpinKitFadingCircle), findsOneWidget);
      expect(find.byType(ErrorScreen), findsNothing);
      expect(SizeUtils.scaleWidth, greaterThan(0));
      expect(SizeUtils.scaleHeight, greaterThan(0));
      expect(SizeUtils.radius, greaterThan(0));

      await tester.pump(const Duration(milliseconds: 23000));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(NoticeBoardScreen), findsOneWidget);
      expect(find.byType(ErrorScreen), findsNothing);
    },
  );
}
