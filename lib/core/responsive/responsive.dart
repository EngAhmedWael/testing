import 'dart:math' as math;

import 'package:flutter/widgets.dart';



enum ScreenType { mobile, tablet, desktop }

abstract final class Responsive {
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1024;

  /// Width of the Figma frame the UI was designed on.
  static const double designWidth = 428;

  /// Content never grows wider than this (keeps desktop layouts readable).
  static const double maxContentWidth = 1200;

  static ScreenType typeOf(double width) {
    if (width < mobileMaxWidth) return ScreenType.mobile;
    if (width < tabletMaxWidth) return ScreenType.tablet;
    return ScreenType.desktop;
  }

  /// Multiplier applied to design sizes (dimensions + fonts).
  static double scaleFor(double width) {
    switch (typeOf(width)) {
      case ScreenType.mobile:
        return (width / designWidth).clamp(0.85, 1.2).toDouble();
      case ScreenType.tablet:
        return 1.1;
      case ScreenType.desktop:
        return 1.15;
    }
  }
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  ScreenType get screenType => Responsive.typeOf(screenWidth);

  bool get isMobile => screenType == ScreenType.mobile;
  bool get isTablet => screenType == ScreenType.tablet;
  bool get isDesktop => screenType == ScreenType.desktop;

  double get layoutScale => Responsive.scaleFor(screenWidth);

  /// Scales a value taken from the 428px-wide design.
  double scaled(double value) => value * layoutScale;

  double get contentWidth =>
      math.min(screenWidth, Responsive.maxContentWidth);

  /// Horizontal page margin.
  double get pagePadding =>
      responsive(mobile: scaled(24), tablet: 32.0, desktop: 40.0);

  T responsive<T>({required T mobile, T? tablet, T? desktop}) {
    switch (screenType) {
      case ScreenType.mobile:
        return mobile;
      case ScreenType.tablet:
        return tablet ?? mobile;
      case ScreenType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }
}
