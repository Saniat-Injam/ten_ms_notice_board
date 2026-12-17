import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
import '../../data/models/notice_model.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final NoticeModel notice;
  final bool isExpanded;
  final VoidCallback onTap;

  IconData _iconForCategory(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return;
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleKeys.notice_board_attachment_open_error.tr()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRead = notice.isRead;
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final languageCode = context.locale.languageCode;
    final hasAttachment = notice.attachmentUrl.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: appColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusLg,
            side: BorderSide(
              color: isRead ? appColors.readBorder : appColors.unreadBorder,
              width: isRead ? 1 : 1.2,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: AppSpacing.borderRadiusLg,
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: AppSpacing.noticeIconBoxSize,
                    height: AppSpacing.noticeIconBoxSize,
                    decoration: BoxDecoration(
                      color: isRead
                          ? appColors.readIconBackground
                          : appColors.unreadIconBackground,
                      borderRadius: AppSpacing.borderRadiusMd,
                    ),
                    child: Icon(
                      _iconForCategory(notice.category),
                      size: AppSpacing.noticeIconSize,
                      color: isRead ? appColors.readIcon : appColors.unreadIcon,
                    ),
                  ),
                  AppSpacing.gapW14,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notice.localizedTitle(languageCode),
                          style: GoogleFonts.inter(
                            fontSize: 15.sp,
                            fontWeight: isRead
                                ? FontWeight.w500
                                : FontWeight.w600,
                            color: isRead
                                ? appColors.readTitle
                                : appColors.unreadTitle,
                            height: 1.25,
                          ),
                        ),
                        AppSpacing.gapH4,
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                '${notice.timeLabel} · ${notice.category.labelKey.tr()}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w400,
                                  color: isRead
                                      ? appColors.readSubtitle
                                      : appColors.unreadSubtitle,
                                  height: 1.3,
                                ),
                              ),
                            ),
                            if (hasAttachment) ...[
                              AppSpacing.gapW8,
                              Icon(
                                Icons.attach_file_rounded,
                                size: 14.r,
                                color: isRead
                                    ? appColors.readSubtitle
                                    : colorScheme.primary,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (!isRead) ...[
                    AppSpacing.gapW12,
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: AppSpacing.borderRadiusPill,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6.r,
                            height: 6.r,
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          AppSpacing.gapW4,
                          Text(
                            LocaleKeys.notice_board_new_badge.tr(),
                            style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: isExpanded
              ? Padding(
                  padding: AppSpacing.cardExpandedOuterPadding,
                  child: Container(
                    padding: AppSpacing.cardExpandedInnerPadding,
                    decoration: BoxDecoration(
                      color: appColors.surfaceSubtle,
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: appColors.unreadBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notice.localizedBody(languageCode),
                          style: GoogleFonts.inter(
                            fontSize: 13.5.sp,
                            fontWeight: FontWeight.w400,
                            color: appColors.bodyText,
                            height: 1.5,
                          ),
                        ),
                        if (hasAttachment) ...[
                          AppSpacing.gapH12,
                          Material(
                            color: appColors.cardBackground,
                            shape: StadiumBorder(
                              side: BorderSide(
                                color: colorScheme.primary.withValues(
                                  alpha: 0.35,
                                ),
                              ),
                            ),
                            child: InkWell(
                              onTap: () => _openAttachment(
                                context,
                                notice.attachmentUrl,
                              ),
                              borderRadius: AppSpacing.borderRadiusPill,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.mdW,
                                  vertical: 6.h,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.attach_file_rounded,
                                      size: AppSpacing.smallIconSize,
                                      color: colorScheme.primary,
                                    ),
                                    AppSpacing.gapW4,
                                    Text(
                                      LocaleKeys.notice_board_open_attachment
                                          .tr(),
                                      style: GoogleFonts.inter(
                                        fontSize: 12.5.sp,
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                    AppSpacing.gapW4,
                                    Icon(
                                      Icons.open_in_new_rounded,
                                      size: 13.r,
                                      color: colorScheme.primary,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
