import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/extensions/app_extensions.dart';
import '../../widgets/app_button.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/locale/app_locale.dart';
import '../../../core/themes/app_sizes.dart';

/// Purchase detail screen
class PurchaseDetailScreen extends ConsumerWidget {
  final String purchaseId;

  const PurchaseDetailScreen({super.key, required this.purchaseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final purchaseNotifier = ref.watch(purchaseNotifierProvider);
    final purchase = purchaseNotifier.purchases.firstWhere((p) => p.id == purchaseId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Pembelian',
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
              onTap: () => context.push('${AppRoutes.purchaseEditPath}/$purchaseId'),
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
              AppLocale.formatDate(purchase.purchaseAt),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '${purchase.quantity.toStringAsFixed(0)} @ ${AppLocale.formatCurrency(purchase.unitCost)}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: AppSizes.padding),
            _infoRow(context: context, 
              label: 'Supplier',
              value: purchase.supplierId,
            ),
            const SizedBox(height: 8),
            _infoRow(context: context, 
              label: 'Bahan',
              value: purchase.bahanId,
            ),
            const SizedBox(height: 8),
            _infoRow(context: context, 
              label: 'Total',
              value: AppLocale.formatCurrency(purchase.totalCost),
            ),
            const SizedBox(height: AppSizes.padding),
            AppButton(
              text: 'Edit Pembelian',
              buttonColor: Theme.of(context).colorScheme.surfaceContainer,
              textColor: Theme.of(context).colorScheme.onSurface,
              onTap: () => context.push('${AppRoutes.purchaseEditPath}/$purchaseId'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow({required BuildContext context,required String label, required String value}) {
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
