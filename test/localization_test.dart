import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_ms_notice_board/core/localization/app_localization.dart';
import 'package:ten_ms_notice_board/core/utils/constants/app_sizer.dart';
import 'package:ten_ms_notice_board/core/utils/theme/theme.dart';
import 'package:ten_ms_notice_board/features/notice_board/data/models/notice_model.dart';
import 'package:ten_ms_notice_board/features/notice_board/data/repositories/notice_repository.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/providers/notice_board_provider.dart';
import 'package:ten_ms_notice_board/features/notice_board/presentation/screens/notice_board_screen.dart';

class _FakeNoticeRepository extends NoticeRepository {
  _FakeNoticeRepository(this._notices);

  final List<NoticeModel> _notices;

  @override
  Future<List<NoticeModel>> fetchNotices() async => _notices;
}

Set<String> _flattenKeys(Map<String, dynamic> map, [String prefix = '']) {
  final keys = <String>{};
  for (final entry in map.entries) {
    final fullKey = prefix.isEmpty ? entry.key : '$prefix.${entry.key}';
    if (entry.value is Map<String, dynamic>) {
      keys.addAll(_flattenKeys(entry.value as Map<String, dynamic>, fullKey));
    } else {
      keys.add(fullKey);
    }
  }
  return keys;
}

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  await EasyLocalization.ensureInitialized();

  test('en.json and bn.json have identical synchronized keys', () {
    final enJson = jsonDecode(
      File('assets/translations/en.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final bnJson = jsonDecode(
      File('assets/translations/bn.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    final enKeys = _flattenKeys(enJson);
    final bnKeys = _flattenKeys(bnJson);

    expect(bnKeys, equals(enKeys));
  });

  test('NoticeModel localizedTitle and localizedBody respect locale & fallback',
      () {
    const notice = NoticeModel(
      id: 'n_1',
      title: 'English Title',
      body: 'English Body',
      titleBn: 'বাংলা শিরোনাম',
      bodyBn: '',
      timeLabel: '10:00 AM',
      category: NoticeCategory.general,
      isRead: false,
    );

    expect(notice.localizedTitle('en'), 'English Title');
    expect(notice.localizedTitle('bn'), 'বাংলা শিরোনাম');
    expect(notice.localizedBody('bn'), 'English Body');
  });

  testWidgets(
      'Settings sheet switches language between English and Bangla in LTR',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();

    final repo = _FakeNoticeRepository(const [
      NoticeModel(
        id: 'n_1',
        title: 'Class rescheduled',
        body: 'Math moves to 5 PM.',
        titleBn: 'ক্লাসের সময় পরিবর্তন',
        bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
        timeLabel: '9:45 AM',
        category: NoticeCategory.classes,
        isRead: false,
      ),
    ]);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocalization.supportedLocales,
        path: AppLocalization.translationsPath,
        fallbackLocale: AppLocalization.fallbackLocale,
        useFallbackTranslations: true,
        saveLocale: true,
        child: Builder(
          builder: (context) => ProviderScope(
            overrides: [
              noticeRepositoryProvider.overrideWithValue(repo),
            ],
            child: MaterialApp(
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              theme: AppTheme.lightTheme,
              home: Sizer(
                builder: (context, orientation, deviceType) =>
                    const NoticeBoardScreen(),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(NoticeBoardScreen))),
      ui.TextDirection.ltr,
    );

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('বাংলা'), findsOneWidget);

    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();

    expect(find.text('নোটিশ'), findsOneWidget);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(NoticeBoardScreen))),
      ui.TextDirection.ltr,
    );
  });
}
