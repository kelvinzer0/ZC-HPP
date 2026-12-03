import 'package:flutter/material.dart';

import '../../app/routes/app_routes.dart';

/// Snackbar (static: show, showError)
class AppSnackBar {
  static void show(String message) {
    final context = AppRoutes.rootNavigatorKey.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Theme.of(context).colorScheme.primary,
          showCloseIcon: true,
          action: SnackBarAction(
            label: 'Tutup',
            textColor: Theme.of(context).colorScheme.surface,
            onPressed: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
          ),
          duration: const Duration(seconds: 2),
          content: Text(
            message,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      );
  }

  static void showError(String message) {
    final context = AppRoutes.rootNavigatorKey.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Theme.of(context).colorScheme.error,
          showCloseIcon: true,
          content: Text(
            message,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      );
  }
}