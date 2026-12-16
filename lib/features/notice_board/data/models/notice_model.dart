enum NoticeCategory {
  exams('Exams'),
  classes('Classes'),
  general('General');

  const NoticeCategory(this.label);
  final String label;
}

enum NoticeFilter {
  all('All'),
  unread('Unread'),
  exams('Exams'),
  classes('Classes');

  const NoticeFilter(this.label);
  final String label;
}

class NoticeModel {
  const NoticeModel({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.category,
    required this.isRead,
  });

  final String id;
  final String title;
  final String body;
  final String timeLabel;
  final NoticeCategory category;
  final bool isRead;

  NoticeModel copyWith({
    String? id,
    String? title,
    String? body,
    String? timeLabel,
    NoticeCategory? category,
    bool? isRead,
  }) {
    return NoticeModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      timeLabel: timeLabel ?? this.timeLabel,
      category: category ?? this.category,
      isRead: isRead ?? this.isRead,
    );
  }
}
