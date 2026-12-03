import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/extensions/app_extensions.dart';
import '../../widgets/app_button.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/themes/app_sizes.dart';

/// Supplier detail screen
class SupplierDetailScreen extends ConsumerWidget {
  final String supplierId;

  const SupplierDetailScreen({super.key, required this.supplierId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supplierNotifier = ref.watch(supplierNotifierProvider);
    final supplier = supplierNotifier.entities.firstWhere((entity) => entity.id == supplierId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Supplier',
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
              onTap: () => context.push('${AppRoutes.supplierEditPath}/$supplierId'),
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
              supplier.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 8),
            _infoRow(
              context: context,
              label: 'Kontak',
              value: supplier.contact ?? '-',
            ),
            const SizedBox(height: AppSizes.padding),
            AppButton(
              text: 'Edit Supplier',
              buttonColor: Theme.of(context).colorScheme.surfaceContainer,
              textColor: Theme.of(context).colorScheme.onSurface,
              onTap: () => context.push('${AppRoutes.supplierEditPath}/$supplierId'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow({required BuildContext context, required String label, required String value}) {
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
