import 'package:equatable/equatable.dart';

import '../../data/models/recipe_model.dart';

/// Business entity for recipe (BOM)
class RecipeEntity extends Equatable {
  final String id;
  final String productId;
  final int version;
  final List<RecipeMaterialEntity> materials;
  final DateTime createdAt;

  const RecipeEntity({
    required this.id,
    required this.productId,
    required this.version,
    required this.materials,
    required this.createdAt,
  });

  factory RecipeEntity.fromModel(Recipe model) {
    return RecipeEntity(
      id: model.id,
      productId: model.productId,
      version: model.version,
      materials: model.materials
          .map((material) => RecipeMaterialEntity(
                id: material.id,
                recipeId: material.recipeId,
                materialId: material.materialId,
                quantity: material.quantity,
                unit: material.unit,
                type: material.type,
                createdAt: material.createdAt,
              ))
          .toList(),
      createdAt: model.createdAt,
    );
  }

  Recipe toModel() {
    return Recipe(
      id: id,
      productId: productId,
      version: version,
      materials: materials
          .map((material) => RecipeMaterial(
                id: material.id,
                recipeId: material.recipeId,
                materialId: material.materialId,
                quantity: material.quantity,
                unit: material.unit,
                type: material.type,
                createdAt: material.createdAt,
              ))
          .toList(),
      createdAt: createdAt,
    );
  }

  /// Get total material cost
  double get totalMaterialCost {
    var total = 0.0;
    for (final material in materials) {
      total += material.quantity;
    }
    return total;
  }

  @override
  List<Object?> get props => [
        id,
        productId,
        version,
        materials,
        createdAt,
      ];
}

/// Material entry in a recipe
class RecipeMaterialEntity extends Equatable {
  final String id;
  final String recipeId;
  final String materialId;
  final double quantity;
  final String unit;
  final String type;
  final DateTime createdAt;

  const RecipeMaterialEntity({
    required this.id,
    required this.recipeId,
    required this.materialId,
    required this.quantity,
    required this.unit,
    required this.type,
    required this.createdAt,
  });

  factory RecipeMaterialEntity.fromModel(RecipeMaterial model) {
    return RecipeMaterialEntity(
      id: model.id,
      recipeId: model.recipeId,
      materialId: model.materialId,
      quantity: model.quantity,
      unit: model.unit,
      type: model.type,
      createdAt: model.createdAt,
    );
  }

  RecipeMaterial toModel() {
    return RecipeMaterial(
      id: id,
      recipeId: recipeId,
      materialId: materialId,
      quantity: quantity,
      unit: unit,
      type: type,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        recipeId,
        materialId,
        quantity,
        unit,
        type,
        createdAt,
      ];
}
