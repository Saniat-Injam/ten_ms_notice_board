import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_ms_notice_board/core/services/api_services/network_caller.dart';
import 'package:ten_ms_notice_board/core/services/api_services/notice_mock_adapter.dart';
import 'package:ten_ms_notice_board/core/utils/constants/app_urls.dart';
import 'package:ten_ms_notice_board/features/notice_board/data/models/notice_model.dart';
import 'package:ten_ms_notice_board/features/notice_board/data/repositories/notice_repository.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  NetworkCaller createCaller({
    Duration delay = const Duration(milliseconds: 10),
    NoticeMockAdapter? adapter,
  }) {
    return NetworkCaller(
      baseUrl: AppUrls.baseUrl,
      enableLogging: false,
      httpClientAdapter: adapter ?? NoticeMockAdapter(responseDelay: delay),
    );
  }

  test(
    'GET /notices returns server_time and all 12 fictional notices',
    () async {
      final caller = createCaller();
      addTearDown(caller.close);

      final response = await caller.getRequest(
        AppUrls.notices,
        requiresAuth: false,
      );

      expect(response.isSuccess, isTrue);
      expect(response.statusCode, 200);

      final body = response.responseData as Map<String, dynamic>;
      expect(body['server_time'], isA<String>());
      expect((body['server_time'] as String).isNotEmpty, isTrue);

      final notices = body['notices'] as List<dynamic>;
      expect(notices, hasLength(12));
      expect(notices.first['id'], 'n_001');
      expect(notices.first['is_read'], isFalse);
      expect(notices[1]['id'], 'n_002');
      expect(notices[1]['is_read'], isTrue);
      expect(notices[2]['attachment_url'], isNotEmpty);
    },
  );

  test('GET /notices?filter=unread returns only unread notices', () async {
    final caller = createCaller();
    addTearDown(caller.close);

    final response = await caller.getRequest(
      AppUrls.notices,
      queryParameters: const {'filter': 'unread'},
      requiresAuth: false,
    );

    expect(response.isSuccess, isTrue);
    expect(response.statusCode, 200);

    final body = response.responseData as Map<String, dynamic>;
    final notices = body['notices'] as List<dynamic>;
    expect(notices.map((n) => n['id']).toList(), [
      'n_001',
      'n_003',
      'n_006',
      'n_007',
      'n_009',
    ]);
    expect(notices.every((n) => n['is_read'] == false), isTrue);
  });

  test(
    'POST /notices/{id}/read and /unread update state and persist',
    () async {
      final caller = createCaller();
      addTearDown(caller.close);

      final postRes = await caller.postRequest(
        AppUrls.markNoticeRead('n_001'),
        requiresAuth: false,
      );
      expect(postRes.isSuccess, isTrue);
      expect(postRes.statusCode, 200);
      expect(postRes.responseData, {'id': 'n_001', 'is_read': true});

      final unreadRes = await caller.getRequest(
        AppUrls.notices,
        queryParameters: const {'filter': 'unread'},
        requiresAuth: false,
      );
      final unread =
          (unreadRes.responseData as Map<String, dynamic>)['notices'] as List;
      expect(unread.map((n) => n['id']).toList(), [
        'n_003',
        'n_006',
        'n_007',
        'n_009',
      ]);

      // Simulate app restart with a fresh adapter instance.
      final restartedCaller = createCaller();
      addTearDown(restartedCaller.close);

      final afterRestart = await restartedCaller.getRequest(
        AppUrls.notices,
        queryParameters: const {'filter': 'unread'},
        requiresAuth: false,
      );
      final restartedUnread =
          (afterRestart.responseData as Map<String, dynamic>)['notices']
              as List;
      expect(restartedUnread.map((n) => n['id']).toList(), [
        'n_003',
        'n_006',
        'n_007',
        'n_009',
      ]);

      // Mark unread again and verify persistence.
      final unreadPostRes = await restartedCaller.postRequest(
        AppUrls.markNoticeUnread('n_001'),
        requiresAuth: false,
      );
      expect(unreadPostRes.isSuccess, isTrue);
      expect(unreadPostRes.responseData, {'id': 'n_001', 'is_read': false});
    },
  );

  test(
    'POST /notices/read-all marks remaining unread notices and returns count',
    () async {
      final caller = createCaller();
      addTearDown(caller.close);

      final readAllRes = await caller.postRequest(
        AppUrls.markAllNoticesRead,
        requiresAuth: false,
      );
      expect(readAllRes.isSuccess, isTrue);
      expect(readAllRes.statusCode, 200);
      expect(readAllRes.responseData, {'updated': 5});

      final unreadRes = await caller.getRequest(
        AppUrls.notices,
        queryParameters: const {'filter': 'unread'},
        requiresAuth: false,
      );
      final unread =
          (unreadRes.responseData as Map<String, dynamic>)['notices'] as List;
      expect(unread, isEmpty);
    },
  );

  test(
    'Debug switches fail next load, return empty, and fail next save once',
    () async {
      final adapter = NoticeMockAdapter(
        responseDelay: const Duration(milliseconds: 5),
      );
      final caller = createCaller(adapter: adapter);
      addTearDown(caller.close);

      adapter.failNextLoad = true;
      final failedLoad = await caller.getRequest(
        AppUrls.notices,
        requiresAuth: false,
      );
      expect(failedLoad.isSuccess, isFalse);

      adapter.emptyNextLoad = true;
      final emptyLoad = await caller.getRequest(
        AppUrls.notices,
        requiresAuth: false,
      );
      expect(emptyLoad.isSuccess, isTrue);
      expect(
        (emptyLoad.responseData as Map<String, dynamic>)['notices'],
        isEmpty,
      );

      adapter.failNextSave = true;
      final failedSave = await caller.postRequest(
        AppUrls.markNoticeRead('n_001'),
        requiresAuth: false,
      );
      expect(failedSave.isSuccess, isFalse);
    },
  );

  test(
    'NoticeRepository integrates with NetworkCaller and parses NoticeModel',
    () async {
      final caller = createCaller();
      addTearDown(caller.close);

      final repo = NoticeRepository(networkCaller: caller);

      final all = await repo.fetchNotices();
      expect(all, hasLength(12));
      expect(all.first.id, 'n_001');
      expect(all.first.category, NoticeCategory.classes);
      expect(all.first.title, 'Class rescheduled');
      expect(all.first.timeLabel, '9:45 AM');
      expect(all.first.isRead, isFalse);

      await repo.markAsRead('n_001');
      final unread = await repo.fetchUnreadNotices();
      expect(unread.map((n) => n.id).toList(), [
        'n_003',
        'n_006',
        'n_007',
        'n_009',
      ]);

      await repo.markAsUnread('n_001');
      final unreadAgain = await repo.fetchUnreadNotices();
      expect(unreadAgain.first.id, 'n_001');

      await repo.markAllAsRead(['n_001', 'n_003', 'n_006', 'n_007', 'n_009']);
      final afterAll = await repo.fetchUnreadNotices();
      expect(afterAll, isEmpty);
    },
  );
}
