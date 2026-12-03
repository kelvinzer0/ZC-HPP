import 'package:json_annotation/json_annotation.dart';

import "../../core/common/run_close_compare.dart";
part 'recipe_model.g.dart';

/// Material entry in a recipe
@JsonSerializable()
class RecipeMaterial {
  final String id;
  final String recipeId;
  final String materialId;
  final double quantity;
  final String unit;
  final String type;
  final DateTime createdAt;

  const RecipeMaterial({
    required this.id,
    required this.recipeId,
    required this.materialId,
    required this.quantity,
    required this.unit,
    required this.type,
    required this.createdAt,
  });

  factory RecipeMaterial.fromJson(Map<String, dynamic> json) =>
      _$RecipeMaterialFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeMaterialToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecipeMaterial && runCloseCompare(this, other);

  @override
  int get hashCode =>
      id.hashCode ^
      recipeId.hashCode ^
      materialId.hashCode ^
      quantity.hashCode ^
      unit.hashCode ^
      type.hashCode ^
      createdAt.hashCode;
}

/// Bill of Materials (Resep) for a product
@JsonSerializable()
class Recipe {
  final String id;
  final String productId;
  final int version;
  final List<RecipeMaterial> materials;
  final DateTime createdAt;

  const Recipe({
    required this.id,
    required this.productId,
    required this.version,
    required this.materials,
    required this.createdAt,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) =>
      _$RecipeFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeToJson(this);

  Recipe copyWith({
    String? productId,
    int? version,
    List<RecipeMaterial>? materials,
    DateTime? createdAt,
  }) {
    return Recipe(
      id: id,
      productId: productId ?? this.productId,
      version: version ?? this.version,
      materials: materials ?? this.materials,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Get total material cost (uses unit cost from material, not resolved from DB)
  double get totalMaterialCost {
    var total = 0.0;
    for (final material in materials) {
      total += material.quantity;
    }
    return total;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Recipe &&
          runCloseCompare(this, other) &&
          id == other.id &&
          productId == other.productId &&
          version == other.version &&
          materials == other.materials &&
          createdAt == other.createdAt;

  @override
  int get hashCode =>
      id.hashCode ^
      productId.hashCode ^
      version.hashCode ^
      materials.hashCode ^
      createdAt.hashCode;
}
