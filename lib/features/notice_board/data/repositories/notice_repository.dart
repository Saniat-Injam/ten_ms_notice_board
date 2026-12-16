import 'package:shared_preferences/shared_preferences.dart';

import '../models/notice_model.dart';

class NoticeRepository {
  static const String _readIdsKey = 'notice_board_read_ids';

  static const List<NoticeModel> _defaultNotices = [
    NoticeModel(
      id: 'notice_1',
      title: 'Exam routine published',
      body:
          'The upcoming mid-term exam routine has been published. Please check your batch schedule, room assignments, and reporting time at least 30 minutes before each paper.',
      timeLabel: '2 h ago',
      category: NoticeCategory.exams,
      isRead: false,
    ),
    NoticeModel(
      id: 'notice_2',
      title: 'New live class added',
      body:
          'A new live revision session for Physics Chapter 4 has been added to your class calendar for tomorrow at 7:00 PM. Join on time for the Q&A segment.',
      timeLabel: 'Yesterday',
      category: NoticeCategory.classes,
      isRead: false,
    ),
    NoticeModel(
      id: 'notice_3',
      title: 'Holiday notice',
      body:
          'All regular classes and doubt-solving sessions will remain closed this Friday on account of the public holiday. Recorded lectures will remain accessible.',
      timeLabel: 'Mon',
      category: NoticeCategory.general,
      isRead: true,
    ),
    NoticeModel(
      id: 'notice_4',
      title: 'Fee reminder',
      body:
          'This is a friendly reminder to clear your monthly tuition fee before the 10th of this month to avoid any interruption in course access.',
      timeLabel: 'Sun',
      category: NoticeCategory.general,
      isRead: true,
    ),
  ];

  Future<List<NoticeModel>> fetchNotices() async {
    await Future<void>.delayed(const Duration(seconds: 5));
    final prefs = await SharedPreferences.getInstance();
    final savedReadIds = prefs.getStringList(_readIdsKey);
    if (savedReadIds == null) {
      return _defaultNotices;
    }

    final readSet = savedReadIds.toSet();
    return _defaultNotices
        .map((notice) => notice.copyWith(isRead: readSet.contains(notice.id)))
        .toList();
  }

  Future<void> markAsRead(String noticeId) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(_readIdsKey) ??
        _defaultNotices.where((n) => n.isRead).map((n) => n.id).toList();
    if (!existing.contains(noticeId)) {
      final updated = [...existing, noticeId];
      final saved = await prefs.setStringList(_readIdsKey, updated);
      if (!saved) {
        throw Exception("Couldn't mark as read");
      }
    }
  }

  Future<void> markAllAsRead(List<String> noticeIds) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(_readIdsKey) ??
        _defaultNotices.where((n) => n.isRead).map((n) => n.id).toList();
    final updated = {...existing, ...noticeIds}.toList();
    final saved = await prefs.setStringList(_readIdsKey, updated);
    if (!saved) {
      throw Exception("Couldn't mark all as read");
    }
  }
}
