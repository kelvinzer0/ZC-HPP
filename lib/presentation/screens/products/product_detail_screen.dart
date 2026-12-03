import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/extensions/app_extensions.dart';

import '../../../core/locale/app_locale.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../data/models/product_model.dart';
import '../../widgets/app_button.dart';

/// Product detail screen
class ProductDetailScreen extends ConsumerWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsNotifier = ref.watch(productNotifierProvider);
    final product = productsNotifier.products.firstWhere((p) => p.id == productId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Produk',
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
              onTap: () => context.push('${AppRoutes.productEditPath}/$productId'),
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
              product.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '${product.category} • ${AppLocale.currencySymbol}${product.sellingPrice.round().toString()}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: AppSizes.padding),
            _infoRow(context: context, 
              label: 'Satuan',
              value: product.unit,
            ),
            const SizedBox(height: 8),
            _infoRow(context: context, 
              label: 'Deskripsi',
              value: product.description ?? '-',
            ),
            const SizedBox(height: 8),
            _infoRow(context: context, 
              label: 'Ditambahkan',
              value: AppLocale.formatDate(product.createdAt),
            ),
            const SizedBox(height: AppSizes.padding),
            AppButton(
              text: 'Hapus Produk',
              buttonColor: Theme.of(context).colorScheme.error,
              textColor: Theme.of(context).colorScheme.surface,
              onTap: () => _confirmDelete(context, product, ref),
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
            width: 120,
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

  void _confirmDelete(BuildContext context, ProductModel product, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Theme.of(dialogContext).colorScheme.surfaceContainerLowest,
        title: Text(
          'Hapus Produk?',
          style: Theme.of(dialogContext).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(dialogContext).colorScheme.onSurface,
              ),
        ),
        content: Text(
          'Apakah kamu yakin ingin menghapus produk "${product.name}"?',
          style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
                color: Theme.of(dialogContext).colorScheme.onSurfaceVariant,
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'Batal',
              style: Theme.of(dialogContext).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(dialogContext).colorScheme.onSurface,
                  ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              ref.read(productNotifierProvider.notifier).delete(product.id);
            },
            child: Text(
              'Hapus',
              style: Theme.of(dialogContext).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(dialogContext).colorScheme.error,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
