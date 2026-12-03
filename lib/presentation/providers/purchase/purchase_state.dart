import 'package:equatable/equatable.dart';

import '../../../data/models/purchase_model.dart';

/// State for purchase
class PurchaseState extends Equatable {
  final List<PurchaseModel> purchases;
  final bool isLoading;
  final String? errorMessage;

  const PurchaseState({
    required this.purchases,
    required this.isLoading,
    this.errorMessage,
  });

  factory PurchaseState.initial() => PurchaseState(
        purchases: [],
        isLoading: true,
        errorMessage: null,
      );

  
  PurchaseState copyWith({
    List<PurchaseModel>? purchases,
    bool? isLoading,
    String? errorMessage,
  }) {
    return PurchaseState(
      purchases: purchases ?? this.purchases,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        purchases,
        isLoading,
        errorMessage,
      ];
}
