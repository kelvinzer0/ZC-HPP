import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/extensions/app_extensions.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/locale/app_locale.dart';
import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_progress_indicator.dart';
import 'components/product_card.dart';

/// Home / POS screen
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsNotifier = ref.watch(productNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocale.appName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        actions: const [
          Icon(Icons.settings_outlined, size: 24),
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
                    onTapButton: () => context.push(AppRoutes.productsPath),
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
                        onTap: () => context.push(AppRoutes.productsPath),
                      );
                    },
                  ),
                ),
    );
  }
}
