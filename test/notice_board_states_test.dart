import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ten_ms_notice_board/core/localization/app_localization.dart';
import 'package:ten_ms_notice_board/core/utils/constants/app_sizer.dart';
import 'package:ten_ms_notice_board/core/utils/theme/theme.dart';
import 'package:ten_ms_notice_board/features/notice_board/data/models/notice_model.dart';
import 'package:ten_ms_notice_board/features/notice_board/data/repositories/notice_repository.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/providers/notice_board_provider.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/screens/notice_board_screen.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/widgets/notice_empty_state.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/widgets/notice_error_state.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/widgets/notice_loading_skeleton.dart';

class _FakeNoticeRepository extends NoticeRepository {
  _FakeNoticeRepository({
    this.notices = const [],
    this.shouldFail = false,
  });

  final List<NoticeModel> notices;
  final bool shouldFail;

  @override
  Future<List<NoticeModel>> fetchNotices() async {
    await Future<void>.delayed(const Duration(seconds: 5));
    if (shouldFail) {
      throw Exception('Network error');
    }
    return notices;
  }
}

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    final file = File('$path/${locale.languageCode}.json');
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }
}

Widget _wrapWithApp(NoticeRepository repository, {ThemeMode mode = ThemeMode.light}) {
  return EasyLocalization(
    supportedLocales: AppLocalization.supportedLocales,
    path: AppLocalization.translationsPath,
    fallbackLocale: AppLocalization.fallbackLocale,
    useFallbackTranslations: true,
    assetLoader: const _TestAssetLoader(),
    child: Builder(
      builder: (context) => ProviderScope(
        overrides: [
          noticeRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          themeMode: mode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: Sizer(
            builder: (context, orientation, deviceType) =>
                const NoticeBoardScreen(),
          ),
        ),
      ),
    ),
  );
}

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  await EasyLocalization.ensureInitialized();
  testWidgets('NoticeBoardScreen shows Shimmer loading for 5s then Empty state',
      (WidgetTester tester) async {
    await tester.pumpWidget(_wrapWithApp(_FakeNoticeRepository(notices: [])));
    await tester.pump();
    await tester.pump();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.byType(NoticeLoadingSkeleton), findsOneWidget);
    expect(find.byType(Shimmer), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pump();

    expect(find.byType(NoticeEmptyState), findsOneWidget);
    expect(find.text('No notices yet'), findsOneWidget);
    expect(find.text('New notices from your school\nshow up here'), findsOneWidget);
  });

  testWidgets('NoticeBoardScreen shows Error state on failure and retries',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      _wrapWithApp(_FakeNoticeRepository(shouldFail: true)),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(NoticeLoadingSkeleton), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pump();

    expect(find.byType(NoticeErrorState), findsOneWidget);
    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Check your connection and try\nagain.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(NoticeLoadingSkeleton), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pump();

    expect(find.byType(NoticeErrorState), findsOneWidget);
  });
}
