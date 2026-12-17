import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/common/widgets/custom_text.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/constants/app_spacing.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Center(
            child: CustomText(text: LocaleKeys.screens_home.tr()),
          ),
        ),
      ),
    );
  }
}
