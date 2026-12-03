import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Extensions for common used operations
extension AppTextExtension on String {
  /// Convert string to lower case
  String toLower() => toLowerCase();

  /// Convert string to upper case
  String toUpper() => toUpperCase();

  /// Trim string and convert to lower case
  String trimLower() => trim().toLowerCase();

  /// Validate if string is not empty
  bool isNotEmpty() => trim().isNotEmpty;
}

extension AppDoubleExtension on double {
  /// Convert double to int (round)
  int toInt() => round();

  /// Format percentage value (e.g. 0.25 -> "25%")
  String toPercentString() => '${(this * 100).round()}%';
}

extension AppColorExtension on Color {
  /// Apply alpha value to color
  Color withAlpha(double alpha) => withValues(alpha: alpha);
}

/// Navigation helpers for BuildContext (go_router based)
extension AppRouteExtension on BuildContext {
  /// Navigate to a path (replaces the current route)
  void go(String path, {Object? arguments}) {
    GoRouter.of(this).go(path, extra: arguments);
  }

  /// Push a new route on top of the current one
  void push(String path, {Object? arguments}) {
    GoRouter.of(this).push(path, extra: arguments);
  }

  /// Pop the current route
  void pop() => Navigator.of(this).pop();

  /// Pop until reaching a given path
  void popTo(String path) {
    GoRouter.of(this).pop();
  }

  /// Replace current route with a new one
  void pushReplacement(String path, {Object? arguments}) {
    GoRouter.of(this).replace(path, extra: arguments);
  }
}