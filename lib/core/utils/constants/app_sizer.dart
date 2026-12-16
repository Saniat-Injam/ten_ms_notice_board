import 'dart:math' as math;

import 'package:flutter/material.dart';

const double kFigmaDesignWidth = 390;
const double kFigmaDesignHeight = 844;

enum DeviceType { mobile, tablet, desktop }

typedef ResponsiveBuild = Widget Function(
    BuildContext context,
    Orientation orientation,
    DeviceType deviceType,
    );


extension ResponsiveExtension on num {
  /// Width — Responsive width
  double get w => this * SizeUtils.scaleWidth;

  /// Height — Responsive height
  double get h => this * SizeUtils.scaleHeight;

  /// Radius — Responsive radius
  double get r => this * SizeUtils.radius;

  /// Scalable Pixels — Responsive font size
  double get sp => this * SizeUtils.scaleText;

  /// Screen Width — Percentage of screen width (e.g., 0.5.sw = 50%)
  double get sw => this * SizeUtils.width;

  /// Screen Height — Percentage of screen height (e.g., 0.5.sh = 50%)
  double get sh => this * SizeUtils.height;
}


extension FormatExtension on double {
  double toFixed(int fractionDigits) => double.parse(toStringAsFixed(fractionDigits));
  double nonZero({double defaultValue = 0.0}) => this > 0 ? this : defaultValue;
  String toFormattedString({int fractionDigits = 2}) => toStringAsFixed(fractionDigits);
}

class Sizer extends StatelessWidget {
  const Sizer({
    super.key,
    required this.builder,
    this.minTextAdapt = false,
  });
  final ResponsiveBuild builder;
  final bool minTextAdapt;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            SizeUtils.setScreenSize(
              constraints,
              orientation,
              context,
              minTextAdapt: minTextAdapt,
            );
            return builder(
              context,
              orientation,
              SizeUtils.deviceType,
            );
          },
        );
      },
    );
  }
}

class SizeUtils {
  static late BoxConstraints boxConstraints;
  static late Orientation orientation;
  static late DeviceType deviceType;
  static late double width;
  static late double height;
  static late double scaleWidth;
  static late double scaleHeight;
  static late double scaleText;
  static late double radius;
  static late EdgeInsets safeAreaPadding;
  static bool minTextAdapt = false;
  static bool debugMode = false;

  static double get statusBarHeight => safeAreaPadding.top;

  static void setScreenSize(
      BoxConstraints constraints,
      Orientation currentOrientation,
      BuildContext context, {
        bool? minTextAdapt,
      }) {
    boxConstraints = constraints;
    orientation = currentOrientation;
    safeAreaPadding = MediaQuery.of(context).padding;
    if (minTextAdapt != null) {
      SizeUtils.minTextAdapt = minTextAdapt;
    }

    if (orientation == Orientation.portrait) {
      width = boxConstraints.maxWidth.nonZero(defaultValue: kFigmaDesignWidth);
      height = boxConstraints.maxHeight.nonZero();
    } else {
      width = boxConstraints.maxHeight.nonZero(defaultValue: kFigmaDesignWidth);
      height = boxConstraints.maxWidth.nonZero();
    }
    scaleWidth = width / kFigmaDesignWidth;
    scaleHeight = height / kFigmaDesignHeight;
    scaleText = SizeUtils.minTextAdapt
        ? math.min(scaleWidth, scaleHeight)
        : scaleWidth;
    radius = math.min(scaleWidth, scaleHeight);
    if (width >= 1200) {
      deviceType = DeviceType.desktop;
    } else if (width >= 600) {
      deviceType = DeviceType.tablet;
    } else {
      deviceType = DeviceType.mobile;
    }
    if (debugMode) debugPrintInfo();
  }

  static void debugPrintInfo() {
    debugPrint("Device Width: $width");
    debugPrint("Device Height: $height");
    debugPrint("Safe Area Padding: $safeAreaPadding");
    debugPrint("Device Type: $deviceType");
    debugPrint("Orientation: $orientation");
  }
  static double adaptivePadding({
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    switch (deviceType) {
      case DeviceType.tablet:
        return tablet;
      case DeviceType.desktop:
        return desktop;
      default:
        return mobile;
    }
  }
  static bool get isPortrait => orientation == Orientation.portrait;
  static bool get isLandscape => orientation == Orientation.landscape;
}