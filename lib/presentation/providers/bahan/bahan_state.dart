import 'package:equatable/equatable.dart';

import '../../../data/models/bahan_model.dart';
import '../../../domain/entities/bahan_entity.dart';

/// State for bahan
class BahanState extends Equatable {
  final List<BahanModel> bahan;
  final List<BahanEntity> entities;
  final bool isLoading;
  final String? errorMessage;

  const BahanState({
    required this.bahan,
    required this.entities,
    required this.isLoading,
    this.errorMessage,
  });

  factory BahanState.initial() => BahanState(
        bahan: [],
        entities: [],
        isLoading: true,
        errorMessage: null,
      );

  
  BahanState copyWith({
    List<BahanModel>? bahan,
    List<BahanEntity>? entities,
    bool? isLoading,
    String? errorMessage,
  }) {
    return BahanState(
      bahan: bahan ?? this.bahan,
      entities: entities ?? this.entities,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        bahan,
        entities,
        isLoading,
        errorMessage,
      ];
}
