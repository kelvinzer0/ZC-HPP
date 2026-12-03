import 'package:flutter/material.dart';

/// Centered loading spinner
class AppProgressIndicator extends StatelessWidget {
  final String message;
  final bool showMessage;

  const AppProgressIndicator({
    super.key,
    this.message = '',
    this.showMessage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(),
        const SizedBox(height: 12),
        if (showMessage)
          Text(
            message,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
      ],
    );
  }
}
