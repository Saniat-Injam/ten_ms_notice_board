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

  /// Deterministic debug switches for testing error, rollback, and empty states.
  bool failNextLoad = false;
  bool failNextSave = false;
  bool emptyNextLoad = false;

  static const List<Map<String, dynamic>> _seedNotices = [
    {
      'id': 'n_001',
      'category': 'classes',
      'title_en': 'Class rescheduled',
      'title_bn': 'ক্লাসের সময় পরিবর্তন',
      'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
      'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      'published_at': '09:45:00',
      'is_read': false,
    },
    {
      'id': 'n_002',
      'category': 'general',
      'title_en': 'Holiday notice',
      'title_bn': 'ছুটির বিজ্ঞপ্তি',
      'body_en': 'Classes will be off on Monday for the national holiday.',
      'body_bn': 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      'published_at': '11:59:59',
      'is_read': true,
    },
    {
      'id': 'n_003',
      'category': 'exams',
      'title_en': 'Exam reminder',
      'title_bn': 'পরীক্ষার অনুস্মারক',
      'body_en':
          'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
      'body_bn': 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
      'published_at': '16:00:01',
      'is_read': false,
      'attachment_url': 'https://10minuteschool.com/exams/model-test-2',
    },
    {
      'id': 'n_004',
      'category': 'general',
      'title_en': 'App update available',
      'title_bn': 'অ্যাপের নতুন সংস্করণ এসেছে',
      'body_en': 'Update the app to get the latest fixes and features.',
      'body_bn': 'সর্বশেষ ফিক্স ও ফিচার পেতে অ্যাপ আপডেট করুন।',
      'published_at': '17:30:00',
      'is_read': true,
      'attachment_url': 'https://10minuteschool.com/app',
    },
    {
      'id': 'n_005',
      'category': 'classes',
      'title_en': 'Live class recording available',
      'title_bn': 'লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে',
      'body_en': "Yesterday's English class recording is now available.",
      'body_bn': 'গতকালের ইংরেজি ক্লাসের রেকর্ডিং এখন পাওয়া যাচ্ছে।',
      'published_at': '19:00:00',
      'is_read': true,
      'attachment_url': 'https://10minuteschool.com/classes/english-recording',
    },
    {
      'id': 'n_006',
      'category': 'exams',
      'title_en': 'Physics quiz syllabus published',
      'title_bn': 'পদার্থবিজ্ঞান কুইজের সিলেবাস প্রকাশিত',
      'body_en':
          'Chapters 3 and 4 are included in Friday\'s weekly Physics quiz.',
      'body_bn': 'শুক্রবারের সাপ্তাহিক পদার্থবিজ্ঞান কুইজে অধ্যায় ৩ ও ৪ অন্তর্ভুক্ত থাকবে।',
      'published_at': '08:30:00',
      'is_read': false,
    },
    {
      'id': 'n_007',
      'category': 'classes',
      'title_en': 'Chemistry doubt-solving session',
      'title_bn': 'রসায়ন ডাউট-সলভিং সেশন',
      'body_en':
          'Join the special Q&A session with your instructor tonight at 8 PM.',
      'body_bn': 'আজ রাত ৮টায় শিক্ষকের সাথে বিশেষ প্রশ্নোত্তর সেশনে যোগ দিন।',
      'published_at': '10:15:00',
      'is_read': false,
    },
    {
      'id': 'n_008',
      'category': 'exams',
      'title_en': 'Mid-term routine updated',
      'title_bn': 'মিড-টার্ম পরীক্ষার রুটিন হালনাগাদ',
      'body_en':
          'Check the revised mid-term exam schedule and room assignments.',
      'body_bn': 'সংশোধিত মিড-টার্ম পরীক্ষার সময়সূচি ও কক্ষ নম্বর দেখে নিন।',
      'published_at': '12:20:00',
      'is_read': true,
      'attachment_url': 'https://10minuteschool.com/exams/midterm-routine',
    },
    {
      'id': 'n_009',
      'category': 'general',
      'title_en': 'Parent-teacher meetup',
      'title_bn': 'অভিভাবক-শিক্ষক সভা',
      'body_en':
          'Monthly progress review will be held online this Saturday morning.',
      'body_bn':
          'এই শনিবার সকালে অনলাইনে মাসিক অগ্রগতি পর্যালোচনা অনুষ্ঠিত হবে।',
      'published_at': '13:45:00',
      'is_read': false,
    },
    {
      'id': 'n_010',
      'category': 'classes',
      'title_en': 'ICT lecture slides uploaded',
      'title_bn': 'আইসিটি লেকচার স্লাইড আপলোড হয়েছে',
      'body_en':
          'Download the annotated PDF slides for Chapter 5 before next class.',
      'body_bn':
          'পরবর্তী ক্লাসের আগে অধ্যায় ৫-এর লেকচার স্লাইড ডাউনলোড করে নিন।',
      'published_at': '15:10:00',
      'is_read': true,
      'attachment_url': 'https://10minuteschool.com/notes/ict-ch5',
    },
    {
      'id': 'n_011',
      'category': 'exams',
      'title_en': 'Scholarship mock test registration',
      'title_bn': 'বৃত্তি মক টেস্ট নিবন্ধন',
      'body_en': 'Register before Thursday 6 PM to secure your seat for the mock test.',
      'body_bn': 'মক টেস্টে আসন নিশ্চিত করতে বৃহস্পতিবার সন্ধ্যা ৬টার আগে নিবন্ধন করুন।',
      'published_at': '16:40:00',
      'is_read': true,
      'attachment_url': 'https://10minuteschool.com/scholarship',
    },
    {
      'id': 'n_012',
      'category': 'general',
      'title_en': 'Library maintenance window',
      'title_bn': 'লাইব্রেরি রক্ষণাবেক্ষণ বিজ্ঞপ্তি',
      'body_en':
          'Digital study notes will be briefly unavailable Sunday 2 AM–4 AM.',
      'body_bn':
          'রবিবার রাত ২টা থেকে ৪টা পর্যন্ত ডিজিটাল নোট সাময়িকভাবে বন্ধ থাকবে।',
      'published_at': '20:05:00',
      'is_read': true,
    },
  ];

  static final RegExp _markReadPattern = RegExp(r'^/notices/([^/]+)/read$');
  static final RegExp _markUnreadPattern = RegExp(r'^/notices/([^/]+)/unread$');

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

  /// Resets all read states back to the seed defaults and clears storage.
  Future<void> resetReadStates() async {
    final prefs = await _prefsProvider();
    await prefs.remove(readIdsStorageKey);
    _readStates.clear();
    _initialized = false;
    await _ensureInitialized();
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
      if (failNextLoad) {
        failNextLoad = false;
        return _jsonResponse(503, {'error': 'Simulated network failure'});
      }

      if (emptyNextLoad) {
        emptyNextLoad = false;
        return _jsonResponse(200, {
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        });
      }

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

    if (method == 'POST' && failNextSave) {
      failNextSave = false;
      return _jsonResponse(500, {'error': 'Simulated save failure'});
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

    final readMatch = _markReadPattern.firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      final id = readMatch.group(1)!;
      if (!_readStates.containsKey(id)) {
        return _jsonResponse(404, {'error': 'Notice not found'});
      }
      _readStates[id] = true;
      await _persistReadStates();
      return _jsonResponse(200, {'id': id, 'is_read': true});
    }

    final unreadMatch = _markUnreadPattern.firstMatch(path);
    if (method == 'POST' && unreadMatch != null) {
      final id = unreadMatch.group(1)!;
      if (!_readStates.containsKey(id)) {
        return _jsonResponse(404, {'error': 'Notice not found'});
      }
      _readStates[id] = false;
      await _persistReadStates();
      return _jsonResponse(200, {'id': id, 'is_read': false});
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
