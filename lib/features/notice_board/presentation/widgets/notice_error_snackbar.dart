import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/locale_keys.g.dart';

import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';

class NoticeErrorBanner extends StatelessWidget {
  const NoticeErrorBanner({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final colorScheme = context.colorScheme;

    return Container(
      padding: AppSpacing.bannerPadding,
      decoration: BoxDecoration(
        color: appColors.bannerBackground,
        borderRadius: AppSpacing.borderRadiusMd,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message.tr(),
              style: GoogleFonts.inter(
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w500,
                color: appColors.bannerText,
              ),
            ),
          ),
          AppSpacing.gapW12,
          GestureDetector(
            onTap: onRetry,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: AppSpacing.bannerActionPadding,
              child: Text(
                LocaleKeys.common_retry_upper.tr(),
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: appColors.bannerAction,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
