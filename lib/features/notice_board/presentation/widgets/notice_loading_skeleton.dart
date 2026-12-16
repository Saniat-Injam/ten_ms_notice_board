import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';

class NoticeLoadingSkeleton extends StatelessWidget {
  const NoticeLoadingSkeleton({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Shimmer.fromColors(
      baseColor: appColors.shimmerBase,
      highlightColor: appColors.shimmerHighlight,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.xlW,
          vertical: AppSpacing.xsH,
        ),
        itemCount: itemCount,
        separatorBuilder: (_, _) => AppSpacing.gapH18,
        itemBuilder: (context, index) => const _SkeletonRow(),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final placeholderColor = context.appColors.shimmerBase;
    final barRadius = BorderRadius.circular(6.r);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: AppSpacing.skeletonThumbSize,
          height: AppSpacing.skeletonThumbSize,
          decoration: BoxDecoration(
            color: placeholderColor,
            borderRadius: AppSpacing.borderRadiusLg,
          ),
        ),
        AppSpacing.gapW14,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: AppSpacing.skeletonBarHeight,
                decoration: BoxDecoration(
                  color: placeholderColor,
                  borderRadius: barRadius,
                ),
              ),
              SizedBox(height: AppSpacing.msH),
              FractionallySizedBox(
                widthFactor: 0.52,
                child: Container(
                  height: AppSpacing.skeletonBarHeight,
                  decoration: BoxDecoration(
                    color: placeholderColor,
                    borderRadius: barRadius,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
