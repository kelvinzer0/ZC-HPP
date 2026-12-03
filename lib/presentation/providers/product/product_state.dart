import 'package:equatable/equatable.dart';

import '../../../data/models/product_model.dart';
import '../../../domain/entities/product_entity.dart';

/// State for product
class ProductState extends Equatable {
  final List<ProductModel> products;
  final List<ProductEntity> entities;
  final bool isLoading;
  final String? errorMessage;

  const ProductState({
    required this.products,
    required this.entities,
    required this.isLoading,
    this.errorMessage,
  });

  factory ProductState.initial() => ProductState(
        products: [],
        entities: [],
        isLoading: true,
        errorMessage: null,
      );

  ProductState copyWith({
    List<ProductModel>? products,
    List<ProductEntity>? entities,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ProductState(
      products: products ?? this.products,
      entities: entities ?? this.entities,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        products,
        entities,
        isLoading,
        errorMessage,
      ];
}
