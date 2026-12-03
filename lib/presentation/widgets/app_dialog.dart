import 'package:flutter/material.dart';

import '../../app/routes/app_routes.dart';
import '../../core/themes/app_sizes.dart';

/// Modal dialog (static: show, showError, showProgress)
class AppDialog {
  // Prevents instantiation
  AppDialog._();

  static void show({
    required String title,
    required Widget child,
    required String rightButtonText,
    required String leftButtonText,
    VoidCallback? onTapLeftButton,
    VoidCallback? onTapRightButton,
  }) {
    final ctx = AppRoutes.rootNavigatorKey.currentContext;
    if (ctx == null) return;

    showDialog<void>(
      context: ctx,
      builder: (context) => Dialog(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.padding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: SingleChildScrollView(child: child),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _AppDialogButton(
                      text: leftButtonText,
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      textColor: Theme.of(context).colorScheme.onSurface,
                      onTap: onTapLeftButton,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AppDialogButton(
                      text: rightButtonText,
                      onTap: onTapRightButton,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void showError({
    required BuildContext context,
    required String message,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Theme.of(dialogContext).colorScheme.surfaceContainerLowest,
        title: Text(
          'Error',
          style: Theme.of(dialogContext).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(dialogContext).colorScheme.onSurface,
              ),
        ),
        content: Text(
          message,
          style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
                color: Theme.of(dialogContext).colorScheme.onSurfaceVariant,
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'Tutup',
              style: Theme.of(dialogContext).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  static void showProgress({
    required BuildContext context,
    required String message,
  }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(
              message,
              style: Theme.of(dialogContext).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppDialogButton extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? textColor;
  final VoidCallback? onTap;

  const _AppDialogButton({
    required this.text,
    this.color,
    this.textColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Material(
        color: color ?? Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          onTap: onTap,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: textColor ?? Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}