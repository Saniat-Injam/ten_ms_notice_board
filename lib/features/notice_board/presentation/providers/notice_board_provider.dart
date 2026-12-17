import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/services/api_services/network_caller.dart';
import '../../../../core/services/api_services/notice_mock_adapter.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../data/models/notice_model.dart';
import '../../data/repositories/notice_repository.dart';

part 'notice_board_provider.g.dart';

@Riverpod(keepAlive: true)
NoticeMockAdapter noticeMockAdapter(Ref ref) {
  return NoticeMockAdapter();
}

@riverpod
NetworkCaller noticeNetworkCaller(Ref ref) {
  final caller = NetworkCaller(
    baseUrl: AppUrls.baseUrl,
    httpClientAdapter: ref.watch(noticeMockAdapterProvider),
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
    this.failedTargetReadState,
    this.failedMarkAll = false,
    this.inFlightNoticeIds = const {},
    this.isMarkingAllRead = false,
  });

  final List<NoticeModel> notices;
  final NoticeFilter selectedFilter;
  final String? expandedNoticeId;
  final bool isLoading;
  final bool hasLoadError;
  final String? errorMessage;
  final String? failedNoticeId;
  final bool? failedTargetReadState;
  final bool failedMarkAll;
  final Set<String> inFlightNoticeIds;
  final bool isMarkingAllRead;

  List<NoticeModel> get filteredNotices {
    return switch (selectedFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == NoticeCategory.exams).toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == NoticeCategory.classes).toList(),
      NoticeFilter.general =>
        notices.where((n) => n.category == NoticeCategory.general).toList(),
    };
  }

  int get unreadCount => notices.where((n) => !n.isRead).length;

  bool get hasUnread => unreadCount > 0;

  static const _sentinel = Object();

  NoticeBoardState copyWith({
    List<NoticeModel>? notices,
    NoticeFilter? selectedFilter,
    Object? expandedNoticeId = _sentinel,
    bool? isLoading,
    bool? hasLoadError,
    Object? errorMessage = _sentinel,
    Object? failedNoticeId = _sentinel,
    Object? failedTargetReadState = _sentinel,
    bool? failedMarkAll,
    Set<String>? inFlightNoticeIds,
    bool? isMarkingAllRead,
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
      failedTargetReadState: failedTargetReadState == _sentinel
          ? this.failedTargetReadState
          : failedTargetReadState as bool?,
      failedMarkAll: failedMarkAll ?? this.failedMarkAll,
      inFlightNoticeIds: inFlightNoticeIds ?? this.inFlightNoticeIds,
      isMarkingAllRead: isMarkingAllRead ?? this.isMarkingAllRead,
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
      errorMessage: null,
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
      state = state.copyWith(isLoading: false, hasLoadError: true);
    }
  }

  Future<void> refreshNotices() async {
    try {
      final notices = await _repository.fetchNotices();
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: notices,
        isLoading: false,
        hasLoadError: false,
        errorMessage: null,
      );
    } catch (e) {
      debugPrint('Failed to refresh notices: $e');
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, hasLoadError: true);
    }
  }

  Future<void> retryLoad() => loadNotices();

  void selectFilter(NoticeFilter filter) {
    state = state.copyWith(selectedFilter: filter, expandedNoticeId: null);
  }

  Future<void> toggleNotice(String noticeId) async {
    if (state.inFlightNoticeIds.contains(noticeId)) return;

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

    await _applyReadChange(
      noticeId: noticeId,
      markAsRead: true,
      expandedNoticeId: nextExpandedId,
    );
  }

  Future<bool> toggleReadStatus(
    String noticeId, {
    required bool markAsRead,
  }) async {
    if (state.inFlightNoticeIds.contains(noticeId)) return false;

    final targetIndex = state.notices.indexWhere((n) => n.id == noticeId);
    if (targetIndex == -1) return false;
    if (state.notices[targetIndex].isRead == markAsRead) return false;

    return _applyReadChange(
      noticeId: noticeId,
      markAsRead: markAsRead,
      expandedNoticeId: state.expandedNoticeId,
    );
  }

  Future<bool> _applyReadChange({
    required String noticeId,
    required bool markAsRead,
    required String? expandedNoticeId,
  }) async {
    final previousNotices = state.notices;
    final updatedNotices = [
      for (final n in state.notices)
        if (n.id == noticeId) n.copyWith(isRead: markAsRead) else n,
    ];

    state = state.copyWith(
      notices: updatedNotices,
      expandedNoticeId: expandedNoticeId,
      errorMessage: null,
      failedNoticeId: null,
      failedTargetReadState: null,
      failedMarkAll: false,
      inFlightNoticeIds: {...state.inFlightNoticeIds, noticeId},
    );

    try {
      if (markAsRead) {
        await _repository.markAsRead(noticeId);
      } else {
        await _repository.markAsUnread(noticeId);
      }
      return true;
    } catch (_) {
      if (!ref.mounted) return false;
      // Rollback optimistic read state if saving fails.
      final revertedNotices = [
        for (final n in state.notices)
          if (n.id == noticeId)
            n.copyWith(
              isRead: previousNotices
                  .firstWhere((p) => p.id == noticeId, orElse: () => n)
                  .isRead,
            )
          else
            n,
      ];
      state = state.copyWith(
        notices: revertedNotices,
        errorMessage: markAsRead
            ? LocaleKeys.notice_board_mark_read_error
            : LocaleKeys.notice_board_mark_unread_error,
        failedNoticeId: noticeId,
        failedTargetReadState: markAsRead,
        failedMarkAll: false,
      );
      return false;
    } finally {
      if (ref.mounted) {
        final nextInFlight = {...state.inFlightNoticeIds}..remove(noticeId);
        state = state.copyWith(inFlightNoticeIds: nextInFlight);
      }
    }
  }

  Future<void> markAllRead() async {
    if (state.isMarkingAllRead) return;

    final unreadIds = state.notices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toList();
    if (unreadIds.isEmpty) return;

    final previousNotices = state.notices;
    final updatedNotices = state.notices
        .map((n) => n.copyWith(isRead: true))
        .toList();

    state = state.copyWith(
      notices: updatedNotices,
      errorMessage: null,
      failedNoticeId: null,
      failedTargetReadState: null,
      failedMarkAll: false,
      isMarkingAllRead: true,
    );

    try {
      await _repository.markAllAsRead(unreadIds);
    } catch (_) {
      if (!ref.mounted) return;
      // Rollback optimistic update if saving fails.
      state = state.copyWith(
        notices: previousNotices,
        errorMessage: LocaleKeys.notice_board_mark_read_error,
        failedNoticeId: null,
        failedTargetReadState: null,
        failedMarkAll: true,
      );
    } finally {
      if (ref.mounted) {
        state = state.copyWith(isMarkingAllRead: false);
      }
    }
  }

  Future<void> retryLastFailed() async {
    final failedId = state.failedNoticeId;
    final targetReadState = state.failedTargetReadState;
    final wasMarkAll = state.failedMarkAll;
    dismissError();

    if (wasMarkAll) {
      await markAllRead();
    } else if (failedId != null) {
      await toggleReadStatus(failedId, markAsRead: targetReadState ?? true);
    }
  }

  void dismissError() {
    state = state.copyWith(
      errorMessage: null,
      failedNoticeId: null,
      failedTargetReadState: null,
      failedMarkAll: false,
    );
  }
}
