import 'package:flutter/material.dart';

import 'app_button.dart';

/// Error display (full or text-only)
class AppErrorWidget extends StatelessWidget {
  final Exception error;
  final String message;
  final bool textOnly;

  const AppErrorWidget({
    super.key,
    required this.error,
    required this.message,
    this.textOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.error_outline,
          size: 72,
          color: Theme.of(context).colorScheme.error,
        ),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 16),
        if (!textOnly)
          AppButton(
            text: 'Coba Lagi',
            buttonColor: Theme.of(context).colorScheme.error,
            textColor: Theme.of(context).colorScheme.surface,
            onTap: () => Navigator.of(context).pop(),
          ),
      ],
    );
  }
}
