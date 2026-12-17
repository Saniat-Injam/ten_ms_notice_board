import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/app_localization.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
import '../providers/notice_board_provider.dart';

/// Opens the Settings & Language selection bottom sheet.
Future<void> showNoticeSettingsSheet(BuildContext context) {
  final colorScheme = context.colorScheme;
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: colorScheme.surface,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXl),
      ),
    ),
    builder: (_) => const NoticeSettingsSheet(),
  );
}

class NoticeSettingsSheet extends ConsumerWidget {
  const NoticeSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final currentLocale = context.locale;
    final adapter = ref.read(noticeMockAdapterProvider);
    final notifier = ref.read(noticeBoardProvider.notifier);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xlW,
          AppSpacing.mdH,
          AppSpacing.xlW,
          AppSpacing.xxlH,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: appColors.chipBorder,
                  borderRadius: AppSpacing.borderRadiusPill,
                ),
              ),
            ),
            AppSpacing.gapH16,
            Text(
              LocaleKeys.settings_title.tr(),
              style: GoogleFonts.inter(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
                letterSpacing: -0.2,
              ),
            ),
            AppSpacing.gapH16,
            Text(
              LocaleKeys.settings_language_label.tr(),
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            AppSpacing.gapH4,
            Text(
              LocaleKeys.settings_language_subtitle.tr(),
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            AppSpacing.gapH12,
            _LanguageOptionTile(
              label: LocaleKeys.settings_english.tr(),
              codeLabel: 'EN',
              isSelected:
                  currentLocale.languageCode ==
                  AppLocalization.englishLocale.languageCode,
              onTap: () =>
                  _selectLocale(context, AppLocalization.englishLocale),
            ),
            AppSpacing.gapH12,
            _LanguageOptionTile(
              label: LocaleKeys.settings_bangla.tr(),
              codeLabel: 'BN',
              isSelected:
                  currentLocale.languageCode ==
                  AppLocalization.banglaLocale.languageCode,
              onTap: () => _selectLocale(context, AppLocalization.banglaLocale),
            ),
            AppSpacing.gapH24,
            Text(
              LocaleKeys.settings_debug_title.tr(),
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            AppSpacing.gapH4,
            Text(
              LocaleKeys.settings_debug_subtitle.tr(),
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            AppSpacing.gapH12,
            _DebugActionTile(
              icon: Icons.wifi_off_rounded,
              label: LocaleKeys.settings_debug_fail_load.tr(),
              onTap: () {
                adapter.failNextLoad = true;
                Navigator.of(context).pop();
                notifier.loadNotices();
              },
            ),
            AppSpacing.gapH8,
            _DebugActionTile(
              icon: Icons.sync_problem_rounded,
              label: LocaleKeys.settings_debug_fail_save.tr(),
              onTap: () {
                adapter.failNextSave = true;
                Navigator.of(context).pop();
              },
            ),
            AppSpacing.gapH8,
            _DebugActionTile(
              icon: Icons.inbox_outlined,
              label: LocaleKeys.settings_debug_empty_load.tr(),
              onTap: () {
                adapter.emptyNextLoad = true;
                Navigator.of(context).pop();
                notifier.loadNotices();
              },
            ),
            AppSpacing.gapH8,
            _DebugActionTile(
              icon: Icons.restart_alt_rounded,
              label: LocaleKeys.settings_debug_reset_read.tr(),
              onTap: () async {
                await adapter.resetReadStates();
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
                await notifier.loadNotices();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectLocale(BuildContext context, Locale locale) async {
    if (context.locale.languageCode != locale.languageCode) {
      await context.setLocale(locale);
    }
    if (context.mounted) {
      Navigator.of(context).pop();
    }
  }
}

class _DebugActionTile extends StatelessWidget {
  const _DebugActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;

    return Material(
      color: appColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.borderRadiusMd,
        side: BorderSide(color: appColors.unreadBorder),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.borderRadiusMd,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.mdW,
            vertical: AppSpacing.msH,
          ),
          child: Row(
            children: [
              Icon(icon, size: 18.r, color: colorScheme.primary),
              AppSpacing.gapW12,
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 18.r,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOptionTile extends StatelessWidget {
  const _LanguageOptionTile({
    required this.label,
    required this.codeLabel,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String codeLabel;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;

    return Material(
      color: isSelected
          ? colorScheme.primary.withValues(alpha: 0.08)
          : appColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.borderRadiusLg,
        side: BorderSide(
          color: isSelected ? colorScheme.primary : appColors.unreadBorder,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.borderRadiusLg,
        child: Padding(
          padding: AppSpacing.cardPadding,
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.smW,
                  vertical: AppSpacing.xsH,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? colorScheme.primary
                      : appColors.unreadIconBackground,
                  borderRadius: AppSpacing.borderRadiusSm,
                ),
                child: Text(
                  codeLabel,
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? colorScheme.onPrimary
                        : appColors.unreadIcon,
                  ),
                ),
              ),
              AppSpacing.gapW12,
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 15.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle_rounded,
                  size: 20.sp,
                  color: colorScheme.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
