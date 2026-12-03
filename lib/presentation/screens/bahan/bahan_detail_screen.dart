import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/extensions/app_extensions.dart';
import '../../../core/locale/app_locale.dart';
import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';

/// Bahan detail screen with HPP calculator
class BahanDetailScreen extends ConsumerWidget {
  final String bahanId;

  const BahanDetailScreen({super.key, required this.bahanId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bahanNotifier = ref.watch(bahanNotifierProvider);
    final bahan = bahanNotifier.entities.firstWhere((entity) => entity.id == bahanId);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detail Bahan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSizes.padding / 4),
            child: AppButton(
              height: 26,
              borderRadius: BorderRadius.circular(4),
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding / 2),
              buttonColor: Theme.of(context).colorScheme.surfaceContainer,
              child: Icon(
                Icons.edit,
                size: 12,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () => context.push('${AppRoutes.bahanEditPath}/$bahanId'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              bahan.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '${bahan.unit} • ${bahan.supplier ?? 'Tanpa supplier'}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: AppSizes.padding),
            _infoRow(
              context: context,
              label: 'Harga per Satuan',
              value: AppLocale.formatCurrency(bahan.costPerUnit),
            ),
            const SizedBox(height: 8),
            _infoRow(
              context: context,
              label: 'Harga Beli',
              value: AppLocale.formatCurrency(bahan.purchasePrice),
            ),
            const SizedBox(height: 8),
            _infoRow(
              context: context,
              label: 'Stok Saat Ini',
              value: '${bahan.stockOnHand.toStringAsFixed(0)} ${bahan.unit}',
            ),
            const SizedBox(height: 8),
            _infoRow(
              context: context,
              label: 'Stok Minimum',
              value: '${bahan.stockMinimum.toStringAsFixed(0)} ${bahan.unit}',
            ),
            const SizedBox(height: AppSizes.padding),
            AppButton(
              text: 'Edit Bahan',
              buttonColor: Theme.of(context).colorScheme.surfaceContainer,
              textColor: Theme.of(context).colorScheme.onSurface,
              onTap: () => context.push('${AppRoutes.bahanEditPath}/$bahanId'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow({
    required BuildContext context,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ),
          const SizedBox(width: AppSizes.padding / 2),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
