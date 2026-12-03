import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/extensions/app_extensions.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/locale/app_locale.dart';
import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_progress_indicator.dart';
import '../../../data/models/purchase_model.dart';

/// Purchase screen
class PurchaseScreen extends ConsumerWidget {
  const PurchaseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final purchaseNotifier = ref.watch(purchaseNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Pembelian',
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
                Icons.add,
                size: 12,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () => context.push(AppRoutes.purchaseAddPath),
            ),
          ),
        ],
      ),
      body: purchaseNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : purchaseNotifier.purchases.isEmpty
              ? Center(
                  child: AppEmptyState(
                    title: 'Belum ada pembelian',
                    subtitle: 'Catat pembelian untuk memperbarui harga bahan',
                    onTapButton: () => context.push(AppRoutes.purchaseAddPath),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(purchaseNotifierProvider.notifier).loadAll();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.padding),
                    itemCount: purchaseNotifier.purchases.length,
                    itemBuilder: (context, index) {
                      final purchase = purchaseNotifier.purchases[index];
                      return _PurchaseCard(
                        purchase: purchase,
                        onTap: () => context.push('${AppRoutes.purchaseDetailPath}/${purchase.id}'),
                      );
                    },
                  ),
                ),
    );
  }
}

class _PurchaseCard extends ConsumerWidget {
  final PurchaseModel purchase;
  final VoidCallback? onTap;

  const _PurchaseCard({
    required this.purchase,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.padding / 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.padding),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocale.formatDate(purchase.purchaseAt),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${purchase.quantity.toStringAsFixed(0)} @ ${AppLocale.formatCurrency(purchase.unitCost)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSizes.padding / 2),
              Icon(
                Icons.arrow_forward_ios_outlined,
                size: 18,
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
