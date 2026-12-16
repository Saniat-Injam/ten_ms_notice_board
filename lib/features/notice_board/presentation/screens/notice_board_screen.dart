import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/notice_board_provider.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_error_snackbar.dart';
import '../widgets/notice_filter_chips.dart';

class NoticeBoardScreen extends ConsumerWidget {
  const NoticeBoardScreen({super.key});

  static const Color _teal = Color(0xFF0A879C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticeBoardProvider);
    final notifier = ref.read(noticeBoardProvider.notifier);
    final filteredNotices = state.filteredNotices;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Notices',
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF111827),
                          letterSpacing: -0.3,
                        ),
                      ),
                      GestureDetector(
                        onTap: state.hasUnread ? notifier.markAllRead : null,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            'Mark all read',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: state.hasUnread
                                  ? _teal
                                  : const Color(0xFF9CA3AF),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: NoticeFilterChips(
                    selectedFilter: state.selectedFilter,
                    onSelected: notifier.selectFilter,
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: state.isLoading
                      ? const Center(
                          child: CircularProgressIndicator(color: _teal),
                        )
                      : filteredNotices.isEmpty
                          ? Center(
                              child: Text(
                                'No notices to show',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                20,
                                0,
                                20,
                                state.errorMessage != null ? 84 : 24,
                              ),
                              itemCount: filteredNotices.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 12),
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
                left: 16,
                right: 16,
                bottom: 16,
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
