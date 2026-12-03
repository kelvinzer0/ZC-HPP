import 'package:flutter/material.dart';

import 'app_button.dart';

/// Empty state placeholder
class AppEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTapButton;

  const AppEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTapButton,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.inventory_2_outlined,
          size: 72,
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
        const SizedBox(height: 16),
        if (onTapButton != null)
          AppButton(
            text: 'Lanjut',
            onTap: onTapButton,
          ),
      ],
    );
  }
}
