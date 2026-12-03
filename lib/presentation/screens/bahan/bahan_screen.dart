import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/extensions/app_extensions.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../data/models/bahan_model.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_progress_indicator.dart';

/// Bahan (material) screen
class BahanScreen extends ConsumerWidget {
  const BahanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bahanNotifier = ref.watch(bahanNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bahan',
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
              onTap: () => context.push(AppRoutes.bahanAddPath),
            ),
          ),
        ],
      ),
      body: bahanNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : bahanNotifier.bahan.isEmpty
              ? Center(
                  child: AppEmptyState(
                    title: 'Belum ada bahan',
                    subtitle: 'Tambahkan bahan untuk mulai menghitung HPP',
                    onTapButton: () => context.push(AppRoutes.bahanAddPath),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(bahanNotifierProvider.notifier).loadAll();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.padding),
                    itemCount: bahanNotifier.bahan.length,
                    itemBuilder: (context, index) {
                      final bahan = bahanNotifier.bahan[index];
                      return _BahanCard(
                        bahan: bahan,
                        onTap: () => context.push('${AppRoutes.bahanDetailPath}/${bahan.id}'),
                      );
                    },
                  ),
                ),
    );
  }
}

class _BahanCard extends StatelessWidget {
  final BahanModel bahan;
  final VoidCallback? onTap;

  const _BahanCard({
    required this.bahan,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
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
                      bahan.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${bahan.unit} • ${bahan.supplier ?? 'Tanpa supplier'}',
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
