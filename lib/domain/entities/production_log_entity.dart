import 'package:equatable/equatable.dart';

import '../../data/models/production_log_model.dart';

/// Business entity for production log
class ProductionLogEntity extends Equatable {
  final String id;
  final String productId;
  final int recipeVersion;
  final DateTime producedAt;
  final int producedQty;
  final double hppPerUnit;
  final double totalCost;
  final double sellingTotal;
  final double grossProfit;
  final double marginPercent;

  const ProductionLogEntity({
    required this.id,
    required this.productId,
    required this.recipeVersion,
    required this.producedAt,
    required this.producedQty,
    required this.hppPerUnit,
    required this.totalCost,
    required this.sellingTotal,
    required this.grossProfit,
    required this.marginPercent,
  });

  factory ProductionLogEntity.fromModel(ProductionLogModel model) {
    return ProductionLogEntity(
      id: model.id,
      productId: model.productId,
      recipeVersion: model.recipeVersion,
      producedAt: model.producedAt,
      producedQty: model.producedQty,
      hppPerUnit: model.hppPerUnit,
      totalCost: model.totalCost,
      sellingTotal: model.sellingTotal,
      grossProfit: model.grossProfit,
      marginPercent: model.marginPercent,
    );
  }

  ProductionLogModel toModel() {
    return ProductionLogModel(
      id: id,
      productId: productId,
      recipeVersion: recipeVersion,
      producedAt: producedAt,
      producedQty: producedQty,
      hppPerUnit: hppPerUnit,
      totalCost: totalCost,
      sellingTotal: sellingTotal,
      grossProfit: grossProfit,
      marginPercent: marginPercent,
    );
  }

  @override
  List<Object?> get props => [
        id,
        productId,
        recipeVersion,
        producedAt,
        producedQty,
        hppPerUnit,
        totalCost,
        sellingTotal,
        grossProfit,
        marginPercent,
      ];
}
