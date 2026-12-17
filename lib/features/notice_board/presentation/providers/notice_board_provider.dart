import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/services/api_services/network_caller.dart';
import '../../../../core/services/api_services/notice_mock_adapter.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../data/models/notice_model.dart';
import '../../data/repositories/notice_repository.dart';

part 'notice_board_provider.g.dart';

@riverpod
NetworkCaller noticeNetworkCaller(Ref ref) {
  final caller = NetworkCaller(
    baseUrl: AppUrls.baseUrl,
    httpClientAdapter: NoticeMockAdapter(),
  );
  ref.onDispose(caller.close);
  return caller;
}

@riverpod
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepository(
    networkCaller: ref.watch(noticeNetworkCallerProvider),
  );
}

class NoticeBoardState {
  const NoticeBoardState({
    this.notices = const [],
    this.selectedFilter = NoticeFilter.all,
    this.expandedNoticeId,
    this.isLoading = false,
    this.hasLoadError = false,
    this.errorMessage,
    this.failedNoticeId,
    this.failedMarkAll = false,
  });

  final List<NoticeModel> notices;
  final NoticeFilter selectedFilter;
  final String? expandedNoticeId;
  final bool isLoading;
  final bool hasLoadError;
  final String? errorMessage;
  final String? failedNoticeId;
  final bool failedMarkAll;

  List<NoticeModel> get filteredNotices {
    return switch (selectedFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == NoticeCategory.exams).toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == NoticeCategory.classes).toList(),
    };
  }

  bool get hasUnread => notices.any((n) => !n.isRead);

  static const _sentinel = Object();

  NoticeBoardState copyWith({
    List<NoticeModel>? notices,
    NoticeFilter? selectedFilter,
    Object? expandedNoticeId = _sentinel,
    bool? isLoading,
    bool? hasLoadError,
    Object? errorMessage = _sentinel,
    Object? failedNoticeId = _sentinel,
    bool? failedMarkAll,
  }) {
    return NoticeBoardState(
      notices: notices ?? this.notices,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      expandedNoticeId: expandedNoticeId == _sentinel
          ? this.expandedNoticeId
          : expandedNoticeId as String?,
      isLoading: isLoading ?? this.isLoading,
      hasLoadError: hasLoadError ?? this.hasLoadError,
      errorMessage: errorMessage == _sentinel
          ? this.errorMessage
          : errorMessage as String?,
      failedNoticeId: failedNoticeId == _sentinel
          ? this.failedNoticeId
          : failedNoticeId as String?,
      failedMarkAll: failedMarkAll ?? this.failedMarkAll,
    );
  }
}

@Riverpod(keepAlive: true)
class NoticeBoard extends _$NoticeBoard {
  @override
  NoticeBoardState build() {
    Future.microtask(loadNotices);
    return const NoticeBoardState(isLoading: true);
  }

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  Future<void> loadNotices() async {
    state = state.copyWith(
      isLoading: true,
      hasLoadError: false,
    );
    try {
      final notices = await _repository.fetchNotices();
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: notices,
        isLoading: false,
        hasLoadError: false,
      );
    } catch (e) {
      debugPrint('Failed to load notices: $e');
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        hasLoadError: true,
      );
    }
  }

  Future<void> retryLoad() => loadNotices();

  void selectFilter(NoticeFilter filter) {
    state = state.copyWith(
      selectedFilter: filter,
      expandedNoticeId: null,
    );
  }

  Future<void> toggleNotice(String noticeId) async {
    final isCurrentlyExpanded = state.expandedNoticeId == noticeId;
    final nextExpandedId = isCurrentlyExpanded ? null : noticeId;

    final targetIndex = state.notices.indexWhere((n) => n.id == noticeId);
    if (targetIndex == -1) return;

    final targetNotice = state.notices[targetIndex];

    // Toggle expansion in place immediately.
    if (targetNotice.isRead) {
      state = state.copyWith(expandedNoticeId: nextExpandedId);
      return;
    }

    // Optimistic mark as read + expand in place.
    final previousNotices = state.notices;
    final updatedNotices = [
      for (final n in state.notices)
        if (n.id == noticeId) n.copyWith(isRead: true) else n,
    ];

    state = state.copyWith(
      notices: updatedNotices,
      expandedNoticeId: nextExpandedId,
      errorMessage: null,
      failedNoticeId: null,
      failedMarkAll: false,
    );

    try {
      await _repository.markAsRead(noticeId);
    } catch (_) {
      // Rollback optimistic read state if saving fails.
      state = state.copyWith(
        notices: previousNotices,
        errorMessage: LocaleKeys.notice_board_mark_read_error,
        failedNoticeId: noticeId,
        failedMarkAll: false,
      );
    }
  }

  Future<void> markAllRead() async {
    final unreadIds =
        state.notices.where((n) => !n.isRead).map((n) => n.id).toList();
    if (unreadIds.isEmpty) return;

    final previousNotices = state.notices;
    final updatedNotices =
        state.notices.map((n) => n.copyWith(isRead: true)).toList();

    state = state.copyWith(
      notices: updatedNotices,
      errorMessage: null,
      failedNoticeId: null,
      failedMarkAll: false,
    );

    try {
      await _repository.markAllAsRead(unreadIds);
    } catch (_) {
      // Rollback optimistic update if saving fails.
      state = state.copyWith(
        notices: previousNotices,
        errorMessage: LocaleKeys.notice_board_mark_read_error,
        failedNoticeId: null,
        failedMarkAll: true,
      );
    }
  }

  Future<void> retryLastFailed() async {
    final failedId = state.failedNoticeId;
    final wasMarkAll = state.failedMarkAll;
    dismissError();

    if (wasMarkAll) {
      await markAllRead();
    } else if (failedId != null) {
      await toggleNotice(failedId);
    }
  }

  void dismissError() {
    state = state.copyWith(
      errorMessage: null,
      failedNoticeId: null,
      failedMarkAll: false,
    );
  }
}
