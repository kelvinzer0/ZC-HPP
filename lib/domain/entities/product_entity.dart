import 'package:equatable/equatable.dart';

import '../../data/models/product_model.dart';

/// Business entity for product
class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String category;
  final double sellingPrice;
  final String unit;
  final String? description;
  final bool isActive;
  final DateTime createdAt;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.sellingPrice,
    required this.unit,
    this.description,
    required this.isActive,
    required this.createdAt,
  });

  factory ProductEntity.fromModel(ProductModel model) {
    return ProductEntity(
      id: model.id,
      name: model.name,
      category: model.category,
      sellingPrice: model.sellingPrice,
      unit: model.unit,
      description: model.description,
      isActive: model.isActive,
      createdAt: model.createdAt,
    );
  }

  ProductModel toModel() {
    return ProductModel(
      id: id,
      name: name,
      category: category,
      sellingPrice: sellingPrice,
      unit: unit,
      description: description,
      isActive: isActive,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        sellingPrice,
        unit,
        description,
        isActive,
        createdAt,
      ];
}
