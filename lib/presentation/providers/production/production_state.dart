import 'package:equatable/equatable.dart';

import '../../../data/models/production_log_model.dart';
import '../../../domain/entities/production_log_entity.dart';

/// State for production
class ProductionState extends Equatable {
  final List<ProductionLogModel> logs;
  final List<ProductionLogEntity> entities;
  final bool isLoading;
  final bool isCalculating;
  final String? errorMessage;

  const ProductionState({
    required this.logs,
    required this.entities,
    required this.isLoading,
    required this.isCalculating,
    this.errorMessage,
  });

  factory ProductionState.initial() => ProductionState(
        logs: [],
        entities: [],
        isLoading: true,
        isCalculating: false,
        errorMessage: null,
      );

  
  ProductionState copyWith({
    List<ProductionLogModel>? logs,
    List<ProductionLogEntity>? entities,
    bool? isLoading,
    bool? isCalculating,
    String? errorMessage,
  }) {
    return ProductionState(
      logs: logs ?? this.logs,
      entities: entities ?? this.entities,
      isLoading: isLoading ?? this.isLoading,
      isCalculating: isCalculating ?? this.isCalculating,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        logs,
        entities,
        isLoading,
        isCalculating,
        errorMessage,
      ];
}
