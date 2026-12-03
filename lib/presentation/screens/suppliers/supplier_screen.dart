import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/extensions/app_extensions.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_progress_indicator.dart';
import '../../../data/models/supplier_model.dart';

/// Supplier screen
class SupplierScreen extends ConsumerWidget {
  const SupplierScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supplierNotifier = ref.watch(supplierNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Supplier',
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
              onTap: () => context.push(AppRoutes.supplierAddPath),
            ),
          ),
        ],
      ),
      body: supplierNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : supplierNotifier.suppliers.isEmpty
              ? Center(
                  child: AppEmptyState(
                    title: 'Belum ada supplier',
                    subtitle: 'Tambahkan supplier untuk mulai mengelola bahan',
                    onTapButton: () => context.push(AppRoutes.supplierAddPath),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(supplierNotifierProvider.notifier).loadAll();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.padding),
                    itemCount: supplierNotifier.suppliers.length,
                    itemBuilder: (context, index) {
                      final supplier = supplierNotifier.suppliers[index];
                      return _SupplierCard(
                        supplier: supplier,
                        onTap: () => context.push('${AppRoutes.supplierDetailPath}/${supplier.id}'),
                      );
                    },
                  ),
                ),
    );
  }
}

class _SupplierCard extends ConsumerWidget {
  final SupplierModel supplier;
  final VoidCallback? onTap;

  const _SupplierCard({
    required this.supplier,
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
                      supplier.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      supplier.contact ?? 'Tanpa kontak',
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
