import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
import '../../data/models/notice_model.dart';

class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;

    return Wrap(
      spacing: AppSpacing.smW,
      runSpacing: AppSpacing.smH,
      children: NoticeFilter.values.map((filter) {
        final isSelected = filter == selectedFilter;
        final showUnreadBadge =
            filter == NoticeFilter.unread && unreadCount > 0;

        return Material(
          color: isSelected ? colorScheme.primary : appColors.cardBackground,
          shape: StadiumBorder(
            side: isSelected
                ? BorderSide.none
                : BorderSide(color: appColors.chipBorder, width: 1),
          ),
          child: InkWell(
            onTap: () => onSelected(filter),
            borderRadius: AppSpacing.borderRadiusPill,
            child: Padding(
              padding: AppSpacing.chipPadding,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    filter.labelKey.tr(),
                    style: GoogleFonts.inter(
                      fontSize: 13.5.sp,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: isSelected
                          ? colorScheme.onPrimary
                          : appColors.chipUnselectedText,
                    ),
                  ),
                  if (showUnreadBadge) ...[
                    AppSpacing.gapW4,
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 1.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colorScheme.onPrimary.withValues(alpha: 0.22)
                            : colorScheme.primary.withValues(alpha: 0.14),
                        borderRadius: AppSpacing.borderRadiusPill,
                      ),
                      child: Text(
                        '$unreadCount',
                        style: GoogleFonts.inter(
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? colorScheme.onPrimary
                              : colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
