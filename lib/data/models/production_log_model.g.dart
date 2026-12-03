part of 'package:zc_hpp/data/models/production_log_model.dart';

// GENERATED CODE — DO NOT EDIT


ProductionLogModel _$ProductionLogModelFromJson(Map<String, dynamic> json) => ProductionLogModel(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      recipeVersion: json['recipe_version'] as int? ?? 1,
      producedAt: DateTime.parse(json['produced_at'] as String),
      producedQty: json['produced_qty'] as int? ?? 0,
      hppPerUnit: (json['hpp_per_unit'] as num).toDouble(),
      totalCost: (json['total_cost'] as num).toDouble(),
      sellingTotal: (json['selling_total'] as num).toDouble(),
      grossProfit: (json['gross_profit'] as num).toDouble(),
      marginPercent: (json['margin_percent'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductionLogModelToJson(ProductionLogModel instance) => {
      'id': instance.id,
      'product_id': instance.productId,
      'recipe_version': instance.recipeVersion,
      'produced_at': instance.producedAt.toIso8601String(),
      'produced_qty': instance.producedQty,
      'hpp_per_unit': instance.hppPerUnit,
      'total_cost': instance.totalCost,
      'selling_total': instance.sellingTotal,
      'gross_profit': instance.grossProfit,
      'margin_percent': instance.marginPercent,
    };
