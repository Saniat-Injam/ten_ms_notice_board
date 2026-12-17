import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
import '../../data/models/notice_model.dart';
import '../providers/notice_board_provider.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_empty_state.dart';
import '../widgets/notice_error_snackbar.dart';
import '../widgets/notice_error_state.dart';
import '../widgets/notice_filter_chips.dart';
import '../widgets/notice_loading_skeleton.dart';
import '../widgets/notice_settings_sheet.dart';

class NoticeBoardScreen extends ConsumerWidget {
  const NoticeBoardScreen({super.key});

  void _handleSwipeToggle(
    BuildContext context,
    NoticeBoard notifier,
    NoticeModel notice,
  ) {
    final targetReadState = !notice.isRead;
    final messenger = ScaffoldMessenger.of(context);

    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          targetReadState
              ? LocaleKeys.notice_board_marked_read_undo.tr()
              : LocaleKeys.notice_board_marked_unread_undo.tr(),
        ),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: LocaleKeys.common_undo.tr(),
          onPressed: () {
            notifier.toggleReadStatus(notice.id, markAsRead: !targetReadState);
          },
        ),
      ),
    );

    notifier.toggleReadStatus(notice.id, markAsRead: targetReadState).then((
      success,
    ) {
      if (!success) {
        messenger.hideCurrentSnackBar();
      }
    });
  }

  Widget _buildSwipeBackground(
    BuildContext context, {
    required bool markAsRead,
    required Alignment alignment,
  }) {
    final colorScheme = context.colorScheme;
    final isLeft = alignment == Alignment.centerLeft;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lgW),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: AppSpacing.borderRadiusLg,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLeft) ...[
            Icon(
              markAsRead
                  ? Icons.mark_email_read_outlined
                  : Icons.mark_email_unread_outlined,
              size: 20.r,
              color: colorScheme.primary,
            ),
            AppSpacing.gapW8,
          ],
          Text(
            markAsRead
                ? LocaleKeys.notice_board_swipe_mark_read.tr()
                : LocaleKeys.notice_board_swipe_mark_unread.tr(),
            style: GoogleFonts.inter(
              fontSize: 13.5.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.primary,
            ),
          ),
          if (!isLeft) ...[
            AppSpacing.gapW8,
            Icon(
              markAsRead
                  ? Icons.mark_email_read_outlined
                  : Icons.mark_email_unread_outlined,
              size: 20.r,
              color: colorScheme.primary,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticeBoardProvider);
    final notifier = ref.read(noticeBoardProvider.notifier);
    final filteredNotices = state.filteredNotices;
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final showLoadedControls =
        !state.isLoading && !state.hasLoadError && state.notices.isNotEmpty;
    final canMarkAllRead = state.hasUnread && !state.isMarkingAllRead;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: AppSpacing.headerPadding,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          LocaleKeys.notice_board_title.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (showLoadedControls) ...[
                            GestureDetector(
                              onTap: canMarkAllRead
                                  ? notifier.markAllRead
                                  : null,
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: AppSpacing.xsH,
                                ),
                                child: Text(
                                  LocaleKeys.notice_board_mark_all_read.tr(),
                                  style: GoogleFonts.inter(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: canMarkAllRead
                                        ? colorScheme.primary
                                        : appColors.mutedText,
                                  ),
                                ),
                              ),
                            ),
                            AppSpacing.gapW4,
                          ],
                          IconButton(
                            onPressed: () => showNoticeSettingsSheet(context),
                            tooltip: LocaleKeys.settings_title.tr(),
                            visualDensity: VisualDensity.compact,
                            icon: Icon(
                              Icons.settings_outlined,
                              size: 22.sp,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (showLoadedControls) ...[
                  AppSpacing.gapH16,
                  Padding(
                    padding: AppSpacing.screenHorizontal,
                    child: NoticeFilterChips(
                      selectedFilter: state.selectedFilter,
                      unreadCount: state.unreadCount,
                      onSelected: notifier.selectFilter,
                    ),
                  ),
                ],
                AppSpacing.gapH18,
                Expanded(
                  child: state.isLoading
                      ? const NoticeLoadingSkeleton()
                      : state.hasLoadError
                      ? NoticeErrorState(onRetry: notifier.retryLoad)
                      : RefreshIndicator(
                          onRefresh: notifier.refreshNotices,
                          color: colorScheme.primary,
                          child: filteredNotices.isEmpty
                              ? LayoutBuilder(
                                  builder: (context, constraints) =>
                                      SingleChildScrollView(
                                        physics:
                                            const AlwaysScrollableScrollPhysics(),
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            minHeight: constraints.maxHeight,
                                          ),
                                          child: NoticeEmptyState(
                                            selectedFilter:
                                                state.selectedFilter,
                                          ),
                                        ),
                                      ),
                                )
                              : ListView.separated(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  padding: AppSpacing.listPadding(
                                    hasBanner: state.errorMessage != null,
                                  ),
                                  itemCount: filteredNotices.length,
                                  separatorBuilder: (_, _) => AppSpacing.gapH12,
                                  itemBuilder: (context, index) {
                                    final notice = filteredNotices[index];
                                    return Dismissible(
                                      key: ValueKey('notice_${notice.id}'),
                                      direction: DismissDirection.horizontal,
                                      background: _buildSwipeBackground(
                                        context,
                                        markAsRead: !notice.isRead,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      secondaryBackground:
                                          _buildSwipeBackground(
                                            context,
                                            markAsRead: !notice.isRead,
                                            alignment: Alignment.centerRight,
                                          ),
                                      confirmDismiss: (_) async {
                                        _handleSwipeToggle(
                                          context,
                                          notifier,
                                          notice,
                                        );
                                        return false;
                                      },
                                      child: NoticeCard(
                                        notice: notice,
                                        isExpanded:
                                            state.expandedNoticeId == notice.id,
                                        onTap: () =>
                                            notifier.toggleNotice(notice.id),
                                      ),
                                    );
                                  },
                                ),
                        ),
                ),
              ],
            ),
            if (state.errorMessage != null)
              Positioned(
                left: AppSpacing.lgW,
                right: AppSpacing.lgW,
                bottom: AppSpacing.lgH,
                child: NoticeErrorBanner(
                  message: state.errorMessage!,
                  onRetry: notifier.retryLastFailed,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
