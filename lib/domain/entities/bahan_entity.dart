import 'package:equatable/equatable.dart';

import '../../data/models/bahan_model.dart';

/// Business entity for bahan (material)
class BahanEntity extends Equatable {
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

  const BahanEntity({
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

  factory BahanEntity.fromModel(BahanModel model) {
    return BahanEntity(
      id: model.id,
      name: model.name,
      category: model.category,
      unit: model.unit,
      costPerUnit: model.costPerUnit,
      purchasePrice: model.purchasePrice,
      supplier: model.supplier,
      stockOnHand: model.stockOnHand,
      stockMinimum: model.stockMinimum,
      createdAt: model.createdAt,
    );
  }

  BahanModel toModel() {
    return BahanModel(
      id: id,
      name: name,
      category: category,
      unit: unit,
      costPerUnit: costPerUnit,
      purchasePrice: purchasePrice,
      supplier: supplier,
      stockOnHand: stockOnHand,
      stockMinimum: stockMinimum,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        unit,
        costPerUnit,
        purchasePrice,
        supplier,
        stockOnHand,
        stockMinimum,
        createdAt,
      ];
}
