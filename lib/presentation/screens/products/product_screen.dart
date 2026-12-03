import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/extensions/app_extensions.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_progress_indicator.dart';
import '../home/components/product_card.dart';

/// Products list screen
class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsNotifier = ref.watch(productNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Produk',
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
              onTap: () => context.push(AppRoutes.productCreatePath),
            ),
          ),
        ],
      ),
      body: productsNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : productsNotifier.products.isEmpty
              ? Center(
                  child: AppEmptyState(
                    title: 'Belum ada produk',
                    subtitle: 'Tambahkan produk untuk mulai menghitung HPP',
                    onTapButton: () => context.push(AppRoutes.productCreatePath),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(productNotifierProvider.notifier).loadAll();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.padding),
                    itemCount: productsNotifier.products.length,
                    itemBuilder: (context, index) {
                      final product = productsNotifier.products[index];
                      return ProductCard(
                        product: product,
                        onTap: () => context.push('${AppRoutes.productDetailPath}/${product.id}'),
                      );
                    },
                  ),
                ),
    );
  }
}
