import 'package:equatable/equatable.dart';

import '../../../data/models/supplier_model.dart';
import '../../../domain/entities/supplier_entity.dart';

/// State for supplier
class SupplierState extends Equatable {
  final List<SupplierModel> suppliers;
  final List<SupplierEntity> entities;
  final bool isLoading;
  final String? errorMessage;

  const SupplierState({
    required this.suppliers,
    required this.entities,
    required this.isLoading,
    this.errorMessage,
  });

  factory SupplierState.initial() => SupplierState(
        suppliers: [],
        entities: [],
        isLoading: true,
        errorMessage: null,
      );

  
  SupplierState copyWith({
    List<SupplierModel>? suppliers,
    List<SupplierEntity>? entities,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SupplierState(
      suppliers: suppliers ?? this.suppliers,
      entities: entities ?? this.entities,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        suppliers,
        entities,
        isLoading,
        errorMessage,
      ];
}
