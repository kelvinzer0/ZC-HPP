import 'package:equatable/equatable.dart';

import '../../core/common/result.dart';
import '../../data/models/purchase_model.dart';
import '../repositories/purchase_repository.dart';

/// Usecases for purchase operations
abstract class PurchaseUsecase extends Equatable {
  final PurchaseRepository repository;

  const PurchaseUsecase({required this.repository});

  @override
  List<Object?> get props => [repository];
}

class GetPurchaseUsecase extends PurchaseUsecase {
  const GetPurchaseUsecase({required super.repository});

  Future<Result<List<PurchaseModel>>> call() async {
    try {
      final data = await repository.getAll();
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class CreatePurchaseUsecase extends PurchaseUsecase {
  const CreatePurchaseUsecase({required super.repository});

  Future<Result<PurchaseModel>> call(PurchaseModel model) async {
    try {
      await repository.insert(model);
      return Result.success(data: model);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}