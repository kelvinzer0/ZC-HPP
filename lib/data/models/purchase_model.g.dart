part of 'package:zc_hpp/data/models/purchase_model.dart';

// GENERATED CODE — DO NOT EDIT


PurchaseModel _$PurchaseModelFromJson(Map<String, dynamic> json) => PurchaseModel(
      id: json['id'] as String,
      supplierId: json['supplier_id'] as String,
      bahanId: json['bahan_id'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unitCost: (json['unit_cost'] as num).toDouble(),
      totalCost: (json['total_cost'] as num).toDouble(),
      purchaseAt: DateTime.parse(json['purchase_at'] as String),
    );

Map<String, dynamic> _$PurchaseModelToJson(PurchaseModel instance) => {
      'id': instance.id,
      'supplier_id': instance.supplierId,
      'bahan_id': instance.bahanId,
      'quantity': instance.quantity,
      'unit_cost': instance.unitCost,
      'total_cost': instance.totalCost,
      'purchase_at': instance.purchaseAt.toIso8601String(),
    };
