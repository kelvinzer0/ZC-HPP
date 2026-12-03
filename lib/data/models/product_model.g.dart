part of 'package:zc_hpp/data/models/product_model.dart';

// GENERATED CODE — DO NOT EDIT


ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      sellingPrice: (json['selling_price'] as num).toDouble(),
      unit: json['unit'] as String,
      description: json['description'] as String?,
      isActive: json['is_active'] == 1,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) => {
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'selling_price': instance.sellingPrice,
      'unit': instance.unit,
      'description': instance.description,
      'is_active': instance.isActive ? 1 : 0,
      'created_at': instance.createdAt.toIso8601String(),
    };