import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/di/app_providers.dart';

import '../../../core/themes/app_sizes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_progress_indicator.dart';
import 'components/recipe_form.dart';

/// Recipe add / edit screen
class RecipeFormScreen extends ConsumerWidget {
  final bool isEditing;
  final String? recipeId;

  const RecipeFormScreen({
    super.key,
    required this.isEditing,
    this.recipeId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeNotifier = ref.watch(recipeNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Resep' : 'Tambah Resep',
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
                if (isEditing && recipeId != null) {
                  final recipe = recipeNotifier.recipes.firstWhere(
                    (entity) => entity.id == recipeId!,
                  );
                  final form = RecipeForm(
                    recipe: recipe,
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
      body: recipeNotifier.isLoading
          ? const Center(
              child: AppProgressIndicator(message: 'Memuat data...'),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.padding),
              child: RecipeForm(
                recipe: recipeNotifier.recipes.firstWhere(
                  (entity) => entity.id == recipeId,
                ),
                isEditing: isEditing,
              ),
            ),
    );
  }
}
