import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/localization/locale_keys.g.dart';

part 'notice_model.freezed.dart';

enum NoticeCategory {
  exams(LocaleKeys.notice_board_categories_exams),
  classes(LocaleKeys.notice_board_categories_classes),
  general(LocaleKeys.notice_board_categories_general);

  const NoticeCategory(this.labelKey);
  final String labelKey;
}

enum NoticeFilter {
  all(LocaleKeys.notice_board_filters_all),
  unread(LocaleKeys.notice_board_filters_unread),
  exams(LocaleKeys.notice_board_filters_exams),
  classes(LocaleKeys.notice_board_filters_classes),
  general(LocaleKeys.notice_board_filters_general);

  const NoticeFilter(this.labelKey);
  final String labelKey;
}

@freezed
abstract class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  String localizedTitle(String languageCode) {
    if (languageCode == 'bn' && titleBn.isNotEmpty) {
      return titleBn;
    }
    return title;
  }

  String localizedBody(String languageCode) {
    if (languageCode == 'bn' && bodyBn.isNotEmpty) {
      return bodyBn;
    }
    return body;
  }

  const factory NoticeModel({
    required String id,
    required String title,
    required String body,
    required String timeLabel,
    required NoticeCategory category,
    required bool isRead,
    @Default('') String titleBn,
    @Default('') String bodyBn,
    @Default('') String attachmentUrl,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: json['id'] as String? ?? '',
      title: json['title_en'] as String? ?? '',
      titleBn: json['title_bn'] as String? ?? '',
      body: json['body_en'] as String? ?? '',
      bodyBn: json['body_bn'] as String? ?? '',
      timeLabel: _formatPublishedAt(json['published_at'] as String? ?? ''),
      category: _parseCategory(json['category'] as String? ?? ''),
      isRead: json['is_read'] as bool? ?? false,
      attachmentUrl: json['attachment_url'] as String? ?? '',
    );
  }

  static NoticeCategory _parseCategory(String raw) {
    return switch (raw.toLowerCase()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }

  static String _formatPublishedAt(String raw) {
    final parts = raw.split(':');
    if (parts.length < 2) return raw;
    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null || minute == null) return raw;

    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final minuteStr = minute.toString().padLeft(2, '0');
    return '$hour12:$minuteStr $period';
  }
}
