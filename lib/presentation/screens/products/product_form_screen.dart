import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/di/app_providers.dart';

import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_progress_indicator.dart';
import 'components/product_form.dart';

/// Product create / edit screen
class ProductFormScreen extends ConsumerWidget {
  final bool isEditing;
  final String? productId;

  const ProductFormScreen({
    super.key,
    required this.isEditing,
    this.productId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsNotifier = ref.watch(productNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Produk' : 'Tambah Produk',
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
                Icons.save,
                size: 12,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                if (isEditing && productId != null) {
                  final product = productsNotifier.products.firstWhere(
                    (entity) => entity.id == productId!,
                  );
                  final form = ProductForm(
                    product: product,
                    isEditing: true,
                  );
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => form,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
      body: productsNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.padding),
              child: ProductForm(
                product: productsNotifier.products.firstWhere(
                  (entity) => entity.id == productId,
                ),
                isEditing: isEditing,
              ),
            ),
    );
  }
}
