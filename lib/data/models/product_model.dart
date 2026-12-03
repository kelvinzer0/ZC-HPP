import 'package:json_annotation/json_annotation.dart';

import "../../core/common/run_close_compare.dart";
part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  final String id;
  final String name;
  final String category;
  final double sellingPrice;
  final String unit;
  final String? description;
  final bool isActive;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.sellingPrice,
    required this.unit,
    this.description,
    required this.isActive,
    required this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  ProductModel copyWith({
    String? name,
    String? category,
    double? sellingPrice,
    String? unit,
    String? description,
    bool? isActive,
  }) {
    return ProductModel(
      id: id,
      name: name ?? this.name,
      category: category ?? this.category,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      unit: unit ?? this.unit,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductModel && runCloseCompare(this, other);

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      category.hashCode ^
      sellingPrice.hashCode ^
      unit.hashCode ^
      description.hashCode ^
      isActive.hashCode ^
      createdAt.hashCode;
}