import 'package:equatable/equatable.dart';

import '../../core/common/result.dart';
import '../../data/models/production_log_model.dart';
import '../../data/models/recipe_model.dart';
import '../repositories/bahan_repository.dart';
import '../repositories/production_log_repository.dart';

/// Usecases for production & HPP calculation
abstract class ProductionUsecase extends Equatable {
  final ProductionLogRepository repository;

  const ProductionUsecase({required this.repository});

  @override
  List<Object?> get props => [repository];
}

/// Create production log with HPP calculation
class CreateProductionLogUsecase extends ProductionUsecase {
  final BahanRepository bahanRepository;

  const CreateProductionLogUsecase({
    required super.repository,
    required this.bahanRepository,
  });

  Future<Result<ProductionLogModel>> call(
    Recipe recipe, {
    required double producedQty,
    required double sellingPrice,
  }) async {
    try {
      final hppPerUnit = _calculateHPP(recipe, producedQty: producedQty);
      final totalCost = hppPerUnit * producedQty;
      final sellingTotal = sellingPrice * producedQty;
      final grossProfit = sellingTotal - totalCost;
      final marginPercent = sellingTotal > 0 ? (grossProfit / sellingTotal).clamp(0.0, 1.0) : 0.0;

      final model = ProductionLogModel(
        id: '',
        productId: recipe.productId,
        recipeVersion: recipe.version,
        producedAt: DateTime.now(),
        producedQty: producedQty.round(),
        hppPerUnit: hppPerUnit,
        totalCost: totalCost,
        sellingTotal: sellingTotal,
        grossProfit: grossProfit,
        marginPercent: marginPercent,
      );

      await repository.insert(model);
      return Result.success(data: model);
    } catch (e) {
      return Result.failure(error: e);
    }
  }

  double _calculateHPP(Recipe recipe, {double producedQty = 1}) {
    var total = 0.0;
    for (final material in recipe.materials) {
      total += material.quantity;
    }
    return total / producedQty;
  }
}