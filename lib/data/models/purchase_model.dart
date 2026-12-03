import 'package:json_annotation/json_annotation.dart';

import "../../core/common/run_close_compare.dart";
part 'purchase_model.g.dart';

@JsonSerializable()
class PurchaseModel {
  final String id;
  final String supplierId;
  final String bahanId;
  final double quantity;
  final double unitCost;
  final double totalCost;
  final DateTime purchaseAt;

  const PurchaseModel({
    required this.id,
    required this.supplierId,
    required this.bahanId,
    required this.quantity,
    required this.unitCost,
    required this.totalCost,
    required this.purchaseAt,
  });

  factory PurchaseModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseModelToJson(this);

  PurchaseModel copyWith({
    String? supplierId,
    String? bahanId,
    double? quantity,
    double? unitCost,
    double? totalCost,
    DateTime? purchaseAt,
  }) {
    return PurchaseModel(
      id: id,
      supplierId: supplierId ?? this.supplierId,
      bahanId: bahanId ?? this.bahanId,
      quantity: quantity ?? this.quantity,
      unitCost: unitCost ?? this.unitCost,
      totalCost: totalCost ?? this.totalCost,
      purchaseAt: purchaseAt ?? this.purchaseAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PurchaseModel && runCloseCompare(this, other);

  @override
  int get hashCode =>
      id.hashCode ^
      supplierId.hashCode ^
      bahanId.hashCode ^
      quantity.hashCode ^
      unitCost.hashCode ^
      totalCost.hashCode ^
      purchaseAt.hashCode;
}
