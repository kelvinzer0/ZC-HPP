part of 'package:zc_hpp/data/models/bahan_model.dart';

// GENERATED CODE — DO NOT EDIT


BahanModel _$BahanModelFromJson(Map<String, dynamic> json) => BahanModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      unit: json['unit'] as String,
      costPerUnit: (json['cost_per_unit'] as num).toDouble(),
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      supplier: json['supplier'] as String?,
      stockOnHand: (json['stock_on_hand'] as num).toDouble(),
      stockMinimum: (json['stock_minimum'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$BahanModelToJson(BahanModel instance) => {
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'unit': instance.unit,
      'cost_per_unit': instance.costPerUnit,
      'purchase_price': instance.purchasePrice,
      'supplier': instance.supplier,
      'stock_on_hand': instance.stockOnHand,
      'stock_minimum': instance.stockMinimum,
      'created_at': instance.createdAt.toIso8601String(),
    };
