import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/locale_keys.g.dart';

import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticeBoardProvider);
    final notifier = ref.read(noticeBoardProvider.notifier);
    final filteredNotices = state.filteredNotices;
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final showLoadedControls =
        !state.isLoading && !state.hasLoadError && state.notices.isNotEmpty;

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
                              onTap:
                                  state.hasUnread ? notifier.markAllRead : null,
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
                                    color: state.hasUnread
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
                          : filteredNotices.isEmpty
                              ? const NoticeEmptyState()
                              : ListView.separated(
                                  padding: AppSpacing.listPadding(
                                    hasBanner: state.errorMessage != null,
                                  ),
                                  itemCount: filteredNotices.length,
                                  separatorBuilder: (_, _) => AppSpacing.gapH12,
                                  itemBuilder: (context, index) {
                                    final notice = filteredNotices[index];
                                    return NoticeCard(
                                      notice: notice,
                                      isExpanded:
                                          state.expandedNoticeId == notice.id,
                                      onTap: () =>
                                          notifier.toggleNotice(notice.id),
                                    );
                                  },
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
