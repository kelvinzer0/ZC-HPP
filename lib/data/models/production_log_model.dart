import 'package:json_annotation/json_annotation.dart';

import "../../core/common/run_close_compare.dart";
part 'production_log_model.g.dart';

@JsonSerializable()
class ProductionLogModel {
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

  const ProductionLogModel({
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

  factory ProductionLogModel.fromJson(Map<String, dynamic> json) =>
      _$ProductionLogModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionLogModelToJson(this);

  ProductionLogModel copyWith({
    String? productId,
    int? recipeVersion,
    DateTime? producedAt,
    int? producedQty,
    double? hppPerUnit,
    double? totalCost,
    double? sellingTotal,
    double? grossProfit,
    double? marginPercent,
  }) {
    return ProductionLogModel(
      id: id,
      productId: productId ?? this.productId,
      recipeVersion: recipeVersion ?? this.recipeVersion,
      producedAt: producedAt ?? this.producedAt,
      producedQty: producedQty ?? this.producedQty,
      hppPerUnit: hppPerUnit ?? this.hppPerUnit,
      totalCost: totalCost ?? this.totalCost,
      sellingTotal: sellingTotal ?? this.sellingTotal,
      grossProfit: grossProfit ?? this.grossProfit,
      marginPercent: marginPercent ?? this.marginPercent,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductionLogModel && runCloseCompare(this, other);

  @override
  int get hashCode =>
      id.hashCode ^
      productId.hashCode ^
      recipeVersion.hashCode ^
      producedAt.hashCode ^
      producedQty.hashCode ^
      hppPerUnit.hashCode ^
      totalCost.hashCode ^
      sellingTotal.hashCode ^
      grossProfit.hashCode ^
      marginPercent.hashCode;
}
