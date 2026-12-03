import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/recipe_model.dart';
import '../../../domain/entities/production_log_entity.dart';
import '../../../domain/repositories/production_log_repository.dart';
import '../../../domain/repositories/bahan_repository.dart';
import '../../../domain/usecases/production_usecases.dart';
import '../production/production_state.dart';
import '../../../app/di/app_providers.dart';

/// Notifier for production
class ProductionNotifier extends Notifier<ProductionState> {
  @override
  ProductionState build() {
    Future.microtask(() => loadAll());
    return ProductionState.initial();
  }

  ProductionLogRepository get _repo => ref.read(productionRepositoryProvider);
  BahanRepository get _bahanRepo => ref.read(bahanRepositoryProvider);

  Future<void> loadAll() async {
    final result = await _repo.getAll();

    state = state.copyWith(
      logs: result,
      entities: result.map((model) => ProductionLogEntity.fromModel(model)).toList(),
      isLoading: false,
      isCalculating: false,
    );
  }

  /// Calculate HPP per unit from recipe
  double calculateHPP(Recipe recipe, {double producedQty = 1}) {
    var total = 0.0;
    for (final material in recipe.materials) {
      total += material.quantity;
    }
    return total / producedQty;
  }

  Future<void> createLog(
    Recipe recipe, {
    required double producedQty,
    required double sellingPrice,
  }) async {
    state = state.copyWith(isCalculating: true);

    final result = await CreateProductionLogUsecase(repository: _repo, bahanRepository: _bahanRepo).call(
      recipe,
      producedQty: producedQty,
      sellingPrice: sellingPrice,
    );

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
        isCalculating: false,
      );
      return;
    }

    final log = result.data!;
    state = state.copyWith(
      logs: [log, ...state.logs],
      entities: [ProductionLogEntity.fromModel(log), ...state.entities],
      isLoading: false,
      isCalculating: false,
    );
  }
}