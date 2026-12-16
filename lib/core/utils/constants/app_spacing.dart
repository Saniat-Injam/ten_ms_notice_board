import 'package:flutter/material.dart';

import 'app_sizer.dart';

/// Centralized, responsive spacing, padding, gap, and radius tokens.
///
/// All values scale dynamically with [ResponsiveExtension] (`.w`, `.h`, `.r`)
/// against the 390 x 844 baseline in `app_sizer.dart`.
class AppSpacing {
  AppSpacing._();

  // Horizontal spacing units
  static double get xxsW => 2.w;
  static double get xsW => 4.w;
  static double get smW => 8.w;
  static double get msW => 10.w;
  static double get mdW => 12.w;
  static double get mdPlusW => 14.w;
  static double get lgW => 16.w;
  static double get xlW => 20.w;
  static double get xxlW => 24.w;
  static double get xxxlW => 32.w;

  // Vertical spacing units
  static double get xxsH => 2.h;
  static double get xsH => 4.h;
  static double get smH => 8.h;
  static double get msH => 10.h;
  static double get mdH => 12.h;
  static double get mdPlusH => 14.h;
  static double get lgH => 16.h;
  static double get lgPlusH => 18.h;
  static double get xlH => 20.h;
  static double get xxlH => 24.h;
  static double get xxxlH => 32.h;
  static double get sectionH => 44.h;

  // Border radii
  static double get radiusXs => 4.r;
  static double get radiusSm => 8.r;
  static double get radiusMd => 10.r;
  static double get radiusLg => 12.r;
  static double get radiusXl => 14.r;
  static double get radiusPill => 20.r;

  static BorderRadius get borderRadiusXs => BorderRadius.circular(radiusXs);
  static BorderRadius get borderRadiusSm => BorderRadius.circular(radiusSm);
  static BorderRadius get borderRadiusMd => BorderRadius.circular(radiusMd);
  static BorderRadius get borderRadiusLg => BorderRadius.circular(radiusLg);
  static BorderRadius get borderRadiusXl => BorderRadius.circular(radiusXl);
  static BorderRadius get borderRadiusPill => BorderRadius.circular(radiusPill);

  // Common SizedBox gaps (vertical)
  static SizedBox get gapH4 => SizedBox(height: xsH);
  static SizedBox get gapH8 => SizedBox(height: smH);
  static SizedBox get gapH12 => SizedBox(height: mdH);
  static SizedBox get gapH16 => SizedBox(height: lgH);
  static SizedBox get gapH18 => SizedBox(height: lgPlusH);
  static SizedBox get gapH20 => SizedBox(height: xlH);
  static SizedBox get gapH24 => SizedBox(height: xxlH);

  // Common SizedBox gaps (horizontal)
  static SizedBox get gapW4 => SizedBox(width: xsW);
  static SizedBox get gapW8 => SizedBox(width: smW);
  static SizedBox get gapW12 => SizedBox(width: mdW);
  static SizedBox get gapW14 => SizedBox(width: mdPlusW);
  static SizedBox get gapW16 => SizedBox(width: lgW);

  // Common EdgeInsets presets
  static EdgeInsets get screenHorizontal =>
      EdgeInsets.symmetric(horizontal: xlW);
  static EdgeInsets get screenPadding =>
      EdgeInsets.symmetric(horizontal: xlW, vertical: lgH);
  static EdgeInsets get splashPadding =>
      EdgeInsets.symmetric(horizontal: xxlW);
  static EdgeInsets get splashLoaderBottom => EdgeInsets.only(bottom: sectionH);
  static EdgeInsets get headerPadding => EdgeInsets.fromLTRB(xlW, lgH, xlW, 0);
  static EdgeInsets get cardPadding =>
      EdgeInsets.symmetric(horizontal: mdPlusW, vertical: mdPlusH);
  static EdgeInsets get cardExpandedOuterPadding =>
      EdgeInsets.fromLTRB(xsW, msH, xsW, xxsH);
  static EdgeInsets get cardExpandedInnerPadding => EdgeInsets.all(mdPlusW);
  static EdgeInsets get chipPadding =>
      EdgeInsets.symmetric(horizontal: lgW, vertical: 7.h);
  static EdgeInsets get bannerPadding =>
      EdgeInsets.symmetric(horizontal: lgW, vertical: 13.h);
  static EdgeInsets get bannerActionPadding =>
      EdgeInsets.symmetric(horizontal: xsW, vertical: xxsH);
  static EdgeInsets get buttonPadding =>
      EdgeInsets.symmetric(vertical: 17.h, horizontal: lgW);
  static EdgeInsets get inputContentPadding =>
      EdgeInsets.symmetric(vertical: mdH, horizontal: mdW);
  static EdgeInsets get inputIconPadding =>
      EdgeInsets.symmetric(horizontal: 11.w);
  static EdgeInsets get dropdownPadding =>
      EdgeInsets.symmetric(horizontal: 18.w, vertical: 15.h);
  static EdgeInsets get arrowContainerPadding =>
      EdgeInsets.symmetric(horizontal: msW, vertical: mdPlusH);
  static EdgeInsets listPadding({required bool hasBanner}) =>
      EdgeInsets.fromLTRB(xlW, 0, xlW, hasBanner ? 84.h : xxlH);

  // Component sizing tokens
  static double get noticeIconBoxSize => 44.r;
  static double get noticeIconSize => 22.r;
  static double get skeletonThumbSize => 54.r;
  static double get skeletonBarHeight => 11.h;
  static double get stateBadgeSize => 88.r;
  static double get stateBadgeIconSize => 40.r;
  static double get splashLogoSize => 240.r;
  static double get splashLoaderSize => 46.r;
  static double get buttonIconSize => 22.r;
  static double get smallIconSize => 16.r;
  static double get mediumIconSize => 24.r;
  static EdgeInsets get retryButtonPadding =>
      EdgeInsets.symmetric(horizontal: 28.w, vertical: 11.h);
}
