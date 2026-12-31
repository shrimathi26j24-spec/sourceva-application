import 'package:flutter/material.dart';

enum ScreenSize { compact, medium, expanded }

/// Responsive breakpoints and layout metrics based on Material 3 window classes.
class Responsive {
  Responsive._();

  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 840;
  static const double maxContentWidth = 1040;

  static ScreenSize sizeOf(BuildContext context) {
    return sizeForWidth(MediaQuery.sizeOf(context).width);
  }

  static ScreenSize sizeForWidth(double width) {
    if (width >= expandedBreakpoint) {
      return ScreenSize.expanded;
    }
    if (width >= compactBreakpoint) {
      return ScreenSize.medium;
    }
    return ScreenSize.compact;
  }

  static bool isCompact(BuildContext context) =>
      sizeOf(context) == ScreenSize.compact;

  static bool isMedium(BuildContext context) =>
      sizeOf(context) == ScreenSize.medium;

  static bool isExpanded(BuildContext context) =>
      sizeOf(context) == ScreenSize.expanded;

  static EdgeInsets pagePadding(BuildContext context) {
    switch (sizeOf(context)) {
      case ScreenSize.expanded:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 24);
      case ScreenSize.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
      case ScreenSize.compact:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 16);
    }
  }

  static int gridColumns(BuildContext context) {
    return gridColumnsForWidth(MediaQuery.sizeOf(context).width);
  }

  static int gridColumnsForWidth(double width) {
    if (width >= expandedBreakpoint) {
      return 3;
    }
    if (width >= compactBreakpoint) {
      return 2;
    }
    return 1;
  }

  static double cardSpacing(BuildContext context) {
    switch (sizeOf(context)) {
      case ScreenSize.expanded:
        return 16;
      case ScreenSize.medium:
        return 14;
      case ScreenSize.compact:
        return 12;
    }
  }
}
