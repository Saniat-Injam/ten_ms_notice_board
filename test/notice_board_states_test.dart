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
import 'package:ten_ms_notice_board/features/notice_board/presentation/widgets/notice_error_snackbar.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/widgets/notice_error_state.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/widgets/notice_loading_skeleton.dart';

class _FakeNoticeRepository extends NoticeRepository {
  _FakeNoticeRepository({
    this.notices = const [],
    this.shouldFailLoad = false,
    this.shouldFailSave = false,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = Duration.zero,
  });

  final List<NoticeModel> notices;
  bool shouldFailLoad;
  bool shouldFailSave;
  final Duration loadDelay;
  final Duration saveDelay;

  int markAsReadCalls = 0;
  int markAsUnreadCalls = 0;

  @override
  Future<List<NoticeModel>> fetchNotices() async {
    if (loadDelay > Duration.zero) {
      await Future<void>.delayed(loadDelay);
    }
    if (shouldFailLoad) {
      throw Exception('Network error');
    }
    return notices;
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    markAsReadCalls++;
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (shouldFailSave) {
      throw Exception('Save error');
    }
  }

  @override
  Future<void> markAsUnread(String noticeId) async {
    markAsUnreadCalls++;
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (shouldFailSave) {
      throw Exception('Save error');
    }
  }

  @override
  Future<void> markAllAsRead(List<String> noticeIds) async {
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (shouldFailSave) {
      throw Exception('Save all error');
    }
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

Widget _wrapWithApp(
  NoticeRepository repository, {
  ThemeMode mode = ThemeMode.light,
}) {
  return EasyLocalization(
    supportedLocales: AppLocalization.supportedLocales,
    path: AppLocalization.translationsPath,
    fallbackLocale: AppLocalization.fallbackLocale,
    useFallbackTranslations: true,
    assetLoader: const _TestAssetLoader(),
    child: Builder(
      builder: (context) => ProviderScope(
        overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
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

List<NoticeModel> _sampleNotices() => const [
  NoticeModel(
    id: 'n_001',
    title: 'Class rescheduled',
    body: "Tomorrow's Math class moves from 4 PM to 5 PM.",
    timeLabel: '9:45 AM',
    category: NoticeCategory.classes,
    isRead: false,
  ),
  NoticeModel(
    id: 'n_002',
    title: 'Holiday notice',
    body: 'Classes will be off on Monday.',
    timeLabel: '11:59 AM',
    category: NoticeCategory.general,
    isRead: true,
  ),
  NoticeModel(
    id: 'n_003',
    title: 'Exam reminder',
    body: 'Model Test 2 starts tomorrow at 10 AM.',
    timeLabel: '4:00 PM',
    category: NoticeCategory.exams,
    isRead: false,
    attachmentUrl: 'https://10minuteschool.com/exams/model-test-2',
  ),
];

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  await EasyLocalization.ensureInitialized();

  testWidgets(
    'NoticeBoardScreen shows Shimmer loading for 5s then Empty state',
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
      expect(
        find.text('New notices from your school\nshow up here'),
        findsOneWidget,
      );
    },
  );

  testWidgets('NoticeBoardScreen shows Error state on failure and retries', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrapWithApp(_FakeNoticeRepository(shouldFailLoad: true)),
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

  testWidgets(
    'Tapping unread notice expands in place, decrements badge, shows attachment chip, and protects against double tap',
    (WidgetTester tester) async {
      final repo = _FakeNoticeRepository(
        notices: _sampleNotices(),
        loadDelay: Duration.zero,
        saveDelay: const Duration(milliseconds: 200),
      );
      await tester.pumpWidget(_wrapWithApp(repo));
      await tester.pumpAndSettle();

      // Unread count badge starts at 2.
      expect(find.text('2'), findsOneWidget);

      // Tap Exam reminder (unread + has attachmentUrl).
      await tester.tap(find.text('Exam reminder'));
      await tester.pump();
      // Double tap while save is in flight.
      await tester.tap(find.text('Exam reminder'));
      await tester.pump();

      // Badge decrements at once to 1, and only 1 API call was made.
      expect(find.text('1'), findsOneWidget);
      expect(repo.markAsReadCalls, 1);

      // Attachment chip is visible in expanded body.
      expect(find.text('Open attachment'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
    },
  );

  testWidgets('Failed save rolls back to unread and shows Retry banner', (
    WidgetTester tester,
  ) async {
    final repo = _FakeNoticeRepository(
      notices: _sampleNotices(),
      loadDelay: Duration.zero,
      shouldFailSave: true,
    );
    await tester.pumpWidget(_wrapWithApp(repo));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    // Rolled back to 2 unread notices and error banner visible.
    expect(find.text('2'), findsOneWidget);
    expect(find.byType(NoticeErrorBanner), findsOneWidget);
    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('RETRY'), findsOneWidget);

    // Fix save and tap RETRY.
    repo.shouldFailSave = false;
    await tester.tap(find.text('RETRY'));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(find.byType(NoticeErrorBanner), findsNothing);
  });

  testWidgets('Category filters and Unread empty view work correctly', (
    WidgetTester tester,
  ) async {
    final repo = _FakeNoticeRepository(
      notices: _sampleNotices(),
      loadDelay: Duration.zero,
    );
    await tester.pumpWidget(_wrapWithApp(repo));
    await tester.pumpAndSettle();

    // Filter by General -> only Holiday notice shown.
    await tester.tap(find.text('General').first);
    await tester.pumpAndSettle();
    expect(find.text('Holiday notice'), findsOneWidget);
    expect(find.text('Exam reminder'), findsNothing);

    // Mark all read, then switch to Unread -> shows "You're all caught up".
    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();
    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('Swipe to mark read/unread shows Undo snackbar and reverts', (
    WidgetTester tester,
  ) async {
    final repo = _FakeNoticeRepository(
      notices: _sampleNotices(),
      loadDelay: Duration.zero,
    );
    await tester.pumpWidget(_wrapWithApp(repo));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);

    // Swipe 'Class rescheduled' (unread) to mark as read.
    await tester.drag(find.text('Class rescheduled'), const Offset(500, 0));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Marked as read'), findsOneWidget);
    expect(find.text('UNDO'), findsOneWidget);

    // Tap UNDO to revert back to unread.
    await tester.tap(find.text('UNDO'));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
  });
}
