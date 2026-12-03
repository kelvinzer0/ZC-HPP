import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/app_providers.dart';
import '../../../core/locale/app_locale.dart';
import '../../../core/themes/app_colors.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../domain/entities/production_log_entity.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_snack_bar.dart';
import '../../widgets/app_text_field.dart';

/// Production & HPP calculator screen
class ProductionScreen extends ConsumerStatefulWidget {
  const ProductionScreen({super.key});

  @override
  ConsumerState<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends ConsumerState<ProductionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _productNameController = TextEditingController();
  final _producedQtyController = TextEditingController();
  final _sellingPriceController = TextEditingController();
  bool _isCalculating = false;

  @override
  void dispose() {
    _productNameController.dispose();
    _producedQtyController.dispose();
    _sellingPriceController.dispose();
    super.dispose();
  }

  Future<void> _calculate() async {
    if (!_formKey.currentState!.validate()) return;

    final productName = _productNameController.text.trim();
    final producedQty = double.tryParse(_producedQtyController.text) ?? 0;
    final sellingPrice = double.tryParse(_sellingPriceController.text) ?? 0;

    final recipeResult =
        await ref.read(recipeRepositoryProvider).getByProductId(productName);
    final recipe = recipeResult.isEmpty ? null : recipeResult.first;

    if (recipe == null) {
      AppSnackBar.showError('Belum ada resep untuk produk ini');
      return;
    }

    setState(() {
      _isCalculating = true;
    });

    await ref.read(productionNotifierProvider.notifier).createLog(
          recipe,
          producedQty: producedQty,
          sellingPrice: sellingPrice,
        );

    if (mounted) {
      setState(() {
        _isCalculating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final productionNotifier = ref.watch(productionNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Produksi & HPP',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(productionNotifierProvider.notifier).loadAll();
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hitung HPP berdasarkan resep dan harga bahan saat ini',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
              ),
              const SizedBox(height: AppSizes.padding),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      controller: _productNameController,
                      labelText: 'Nama Produk',
                      hintText: 'Contoh: Es Sachet',
                      onChanged: (val) {
                        setState(() {
                          _productNameController.text = val;
                        });
                      },
                    ),
                    const SizedBox(height: AppSizes.padding),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: _producedQtyController,
                            type: AppTextFieldType.currency,
                            labelText: 'Jumlah Produksi',
                            hintText: '200',
                            onChanged: (val) {
                              setState(() {
                                _producedQtyController.text = val;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: AppSizes.padding),
                        Expanded(
                          child: AppTextField(
                            controller: _sellingPriceController,
                            type: AppTextFieldType.currency,
                            labelText: 'Harga Jual',
                            hintText: '5000',
                            onChanged: (val) {
                              setState(() {
                                _sellingPriceController.text = val;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.padding),
                    AppButton(
                      text: 'Hitung HPP',
                      onTap: _calculate,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.padding),
              productionNotifier.entities.isEmpty
                  ? AppEmptyState(
                      title: 'Belum ada data produksi',
                      subtitle: 'Hitung HPP untuk mulai melihat laporan',
                    )
                  : _ProductionReport(
                      logs: productionNotifier.entities,
                      isCalculating: _isCalculating,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductionReport extends StatelessWidget {
  final List<ProductionLogEntity> logs;
  final bool isCalculating;

  const _ProductionReport({
    required this.logs,
    required this.isCalculating,
  });

  @override
  Widget build(BuildContext context) {
    final totalProduced = logs.fold<int>(0, (sum, log) => sum + log.producedQty);
    final totalCost = logs.fold<double>(0.0, (sum, log) => sum + log.totalCost);
    final totalRevenue = logs.fold<double>(0.0, (sum, log) => sum + log.sellingTotal);
    final totalProfit = logs.fold<double>(0.0, (sum, log) => sum + log.grossProfit);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _ReportRow(
                        label: 'Total Produksi',
                        value: '$totalProduced',
                      ),
                    ),
                    const SizedBox(width: AppSizes.padding),
                    Expanded(
                      child: _ReportRow(
                        label: 'Total HPP',
                        value: AppLocale.formatCurrency(totalCost),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _ReportRow(
                        label: 'Total Omzet',
                        value: AppLocale.formatCurrency(totalRevenue),
                      ),
                    ),
                    const SizedBox(width: AppSizes.padding),
                    Expanded(
                      child: _ReportRow(
                        label: 'Total Untung',
                        value: AppLocale.formatCurrency(totalProfit),
                        isProfit: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSizes.padding),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Produksi',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
                const SizedBox(height: 8),
                for (final log in logs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            log.productId,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurface,
                                ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${log.producedQty} pcs',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppLocale.formatCurrency(log.hppPerUnit),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.hpp,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppLocale.formatCurrency(log.grossProfit),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.profit,
                              ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReportRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isProfit;

  const _ReportRow({
    required this.label,
    required this.value,
    this.isProfit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isProfit
                    ? AppColors.profit
                    : Theme.of(context).colorScheme.onSurface,
              ),
        ),
      ],
    );
  }
}
