import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/di/app_providers.dart';

import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_progress_indicator.dart';
import 'components/supplier_form.dart';

/// Supplier add / edit screen
class SupplierFormScreen extends ConsumerWidget {
  final bool isEditing;
  final String? supplierId;

  const SupplierFormScreen({
    super.key,
    required this.isEditing,
    this.supplierId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supplierNotifier = ref.watch(supplierNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Supplier' : 'Tambah Supplier',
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
                if (isEditing && supplierId != null) {
                  final supplier = supplierNotifier.suppliers.firstWhere(
                    (entity) => entity.id == supplierId!,
                  );
                  final form = SupplierForm(
                    supplier: supplier,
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
      body: supplierNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.padding),
              child: SupplierForm(
                supplier: supplierNotifier.suppliers.firstWhere(
                  (entity) => entity.id == supplierId,
                ),
                isEditing: isEditing,
              ),
            ),
    );
  }
}
