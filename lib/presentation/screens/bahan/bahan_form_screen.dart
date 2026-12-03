import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/di/app_providers.dart';

import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_progress_indicator.dart';
import 'components/bahan_form.dart';

/// Bahan add / edit screen
class BahanFormScreen extends ConsumerWidget {
  final bool isEditing;
  final String? bahanId;

  const BahanFormScreen({
    super.key,
    required this.isEditing,
    this.bahanId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bahanNotifier = ref.watch(bahanNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Bahan' : 'Tambah Bahan',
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
                if (isEditing && bahanId != null) {
                  final bahan = bahanNotifier.bahan.firstWhere(
                    (entity) => entity.id == bahanId!,
                  );
                  final form = BahanForm(
                    bahan: bahan,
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
      body: bahanNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.padding),
              child: BahanForm(
                bahan: bahanNotifier.bahan.firstWhere(
                  (entity) => entity.id == bahanId,
                ),
                isEditing: isEditing,
              ),
            ),
    );
  }
}
