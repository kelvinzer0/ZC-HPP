part of 'package:zc_hpp/data/models/recipe_model.dart';

// GENERATED CODE — DO NOT EDIT


RecipeMaterial _$RecipeMaterialFromJson(Map<String, dynamic> json) => RecipeMaterial(
      id: json['id'] as String,
      recipeId: json['recipe_id'] as String,
      materialId: json['material_id'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      type: json['type'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$RecipeMaterialToJson(RecipeMaterial instance) => {
      'id': instance.id,
      'recipe_id': instance.recipeId,
      'material_id': instance.materialId,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'type': instance.type,
      'created_at': instance.createdAt.toIso8601String(),
    };

Recipe _$RecipeFromJson(Map<String, dynamic> json) => Recipe(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      version: json['version'] as int? ?? 1,
      materials: (json['materials'] as List<dynamic>?)
              ?.map((e) => RecipeMaterial.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$RecipeToJson(Recipe instance) => {
      'id': instance.id,
      'product_id': instance.productId,
      'version': instance.version,
      'materials': instance.materials.map((e) => e.toJson()).toList(),
      'created_at': instance.createdAt.toIso8601String(),
    };
