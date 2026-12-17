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
    required this.onSelected,
  });

  final NoticeFilter selectedFilter;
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
              child: Text(
                filter.labelKey.tr(),
                style: GoogleFonts.inter(
                  fontSize: 13.5.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected
                      ? colorScheme.onPrimary
                      : appColors.chipUnselectedText,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
