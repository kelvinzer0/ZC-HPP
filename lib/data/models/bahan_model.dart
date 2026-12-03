import 'package:json_annotation/json_annotation.dart';

import "../../core/common/run_close_compare.dart";
part 'bahan_model.g.dart';

@JsonSerializable()
class BahanModel {
  final String id;
  final String name;
  final String category;
  final String unit;
  final double costPerUnit;
  final double purchasePrice;
  final String? supplier;
  final double stockOnHand;
  final double stockMinimum;
  final DateTime createdAt;

  const BahanModel({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.costPerUnit,
    required this.purchasePrice,
    this.supplier,
    required this.stockOnHand,
    required this.stockMinimum,
    required this.createdAt,
  });

  factory BahanModel.fromJson(Map<String, dynamic> json) =>
      _$BahanModelFromJson(json);

  Map<String, dynamic> toJson() => _$BahanModelToJson(this);

  BahanModel copyWith({
    String? name,
    String? category,
    String? unit,
    double? costPerUnit,
    double? purchasePrice,
    String? supplier,
    double? stockOnHand,
    double? stockMinimum,
  }) {
    return BahanModel(
      id: id,
      name: name ?? this.name,
      category: category ?? this.category,
      unit: unit ?? this.unit,
      costPerUnit: costPerUnit ?? this.costPerUnit,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      supplier: supplier ?? this.supplier,
      stockOnHand: stockOnHand ?? this.stockOnHand,
      stockMinimum: stockMinimum ?? this.stockMinimum,
      createdAt: createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BahanModel &&
          runCloseCompare(this, other);

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      category.hashCode ^
      unit.hashCode ^
      costPerUnit.hashCode ^
      purchasePrice.hashCode ^
      supplier.hashCode ^
      stockOnHand.hashCode ^
      stockMinimum.hashCode ^
      createdAt.hashCode;
}
