import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Dio [HttpClientAdapter] that serves fake notice-board API responses
/// with in-memory read state backed by [SharedPreferences].
class NoticeMockAdapter implements HttpClientAdapter {
  NoticeMockAdapter({
    this.responseDelay = const Duration(seconds: 5),
    Future<SharedPreferences> Function()? prefsProvider,
  }) : _prefsProvider = prefsProvider ?? SharedPreferences.getInstance;

  static const String readIdsStorageKey = 'notice_board_read_ids';

  final Duration responseDelay;
  final Future<SharedPreferences> Function() _prefsProvider;

  bool _initialized = false;
  final Map<String, bool> _readStates = {};

  static const List<Map<String, dynamic>> _seedNotices = [
    {
      'id': 'n_001',
      'category': 'classes',
      'title_en': 'Class rescheduled',
      'title_bn': 'ক্লাক্লাসেসের সময় পরিরিবর্তর্তন',
      'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
      'body_bn': 'আগাগামীমীকাকালেলের গণিণিত ক্লাক্লাস বিবিকাকাল ৪টাটার বদলেলে ৫টাটায় হবেবে।',
      'published_at': '09:45:00',
      'is_read': false,
    },
    {
      'id': 'n_002',
      'category': 'general',
      'title_en': 'Holiday notice',
      'title_bn': 'ছুছুটির বিবিজ্ঞপ্তিপ্তি',
      'body_en': 'Classes will be off on Monday for the national holiday.',
      'body_bn':
          'জাজাতীতীয় ছুছুটির কাকারণেণে সোসোসোমবাবার ক্লাক্লাস বন্ধ থাথাকবেবে।',
      'published_at': '11:59:59',
      'is_read': true,
    },
    {
      'id': 'n_003',
      'category': 'exams',
      'title_en': 'Exam reminder',
      'title_bn': 'পরীরীক্ষাক্ষার অনুনুস্মাস্মারক',
      'body_en':
          'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
      'body_bn': 'মডেডেল টেটেস্ট ২ আগাগামীমীকাকাল সকাকাল ১০টাটায় শুরুরু হবেবে। ১০ মিমিনিনিট আগেগে প্রস্তুত থাথাকুকুন।',
      'published_at': '16:00:01',
      'is_read': false,
    },
    {
      'id': 'n_004',
      'category': 'general',
      'title_en': 'App update available',
      'title_bn': 'অ্যাঅ্যাঅ্যাপেপের নতুতুন সংসংস্করণ এসেসেছেছে',
      'body_en': 'Update the app to get the latest fixes and features.',
      'body_bn': 'সর্বর্বশেশেষ ফিফিক্স ও ফিফিচাচার পেপেতেতে অ্যাঅ্যাঅ্যাপ আপডেডেট করুরুন।',
      'published_at': '17:30:00',
      'is_read': true,
    },
    {
      'id': 'n_005',
      'category': 'classes',
      'title_en': 'Live class recording available',
      'title_bn':
          'লালাইভ ক্লাক্লাসেসের রেরেকর্ডিংর্ডিংর্ডিং পাপাওয়া যা চ্ছেচ্ছে',
      'body_en': "Yesterday's English class recording is now available.",
      'body_bn': 'গতকাকালেলের ইংইংরেরেজিজি ক্লাক্লাসেসের রেরেকর্ডিংর্ডিংর্ডিং এখন পাপাওয়ায়া যাযাচ্ছেচ্ছে।',
      'published_at': '19:00:00',
      'is_read': true,
    },
  ];

  static final RegExp _markReadPattern = RegExp(r'^/notices/([^/]+)/read$');

  Future<void> _ensureInitialized() async {
    if (_initialized) return;

    final prefs = await _prefsProvider();
    final savedReadIds = prefs.getStringList(readIdsStorageKey);

    if (savedReadIds != null) {
      final readSet = savedReadIds.toSet();
      for (final notice in _seedNotices) {
        final id = notice['id'] as String;
        _readStates[id] = readSet.contains(id);
      }
    } else {
      for (final notice in _seedNotices) {
        final id = notice['id'] as String;
        _readStates[id] = notice['is_read'] as bool;
      }
    }

    _initialized = true;
  }

  Future<void> _persistReadStates() async {
    final prefs = await _prefsProvider();
    final readIds = _readStates.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();
    final saved = await prefs.setStringList(readIdsStorageKey, readIds);
    if (!saved) {
      throw Exception('Failed to persist notice read states');
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (responseDelay > Duration.zero) {
      await Future<void>.delayed(responseDelay);
    }
    await _ensureInitialized();

    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      final filter = options.queryParameters['filter']?.toString();
      var notices = _seedNotices
          .map(
            (notice) => {
              ...notice,
              'is_read': _readStates[notice['id'] as String] ?? false,
            },
          )
          .toList();

      if (filter == 'unread') {
        notices = notices
            .where((notice) => notice['is_read'] == false)
            .toList();
      }

      return _jsonResponse(200, {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': notices,
      });
    }

    if (method == 'POST' && path == '/notices/read-all') {
      var updatedCount = 0;
      for (final notice in _seedNotices) {
        final id = notice['id'] as String;
        if (_readStates[id] != true) {
          _readStates[id] = true;
          updatedCount++;
        }
      }
      await _persistReadStates();
      return _jsonResponse(200, {'updated': updatedCount});
    }

    final match = _markReadPattern.firstMatch(path);
    if (method == 'POST' && match != null) {
      final id = match.group(1)!;
      if (!_readStates.containsKey(id)) {
        return _jsonResponse(404, {'error': 'Notice not found'});
      }
      _readStates[id] = true;
      await _persistReadStates();
      return _jsonResponse(200, {'id': id, 'is_read': true});
    }

    return _jsonResponse(404, {'error': 'Endpoint not found: $method $path'});
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
