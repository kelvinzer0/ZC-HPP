import 'package:equatable/equatable.dart';

import '../../core/common/result.dart';
import '../../data/models/supplier_model.dart';
import '../repositories/supplier_repository.dart';

/// Usecases for supplier operations
abstract class SupplierUsecase extends Equatable {
  final SupplierRepository repository;

  const SupplierUsecase({required this.repository});

  @override
  List<Object?> get props => [repository];
}

class GetSupplierUsecase extends SupplierUsecase {
  const GetSupplierUsecase({required super.repository});

  Future<Result<List<SupplierModel>>> call() async {
    try {
      final data = await repository.getAll();
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class GetSupplierByIdUsecase extends SupplierUsecase {
  const GetSupplierByIdUsecase({required super.repository});

  Future<Result<SupplierModel?>> call(String id) async {
    try {
      final data = await repository.getById(id);
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class CreateSupplierUsecase extends SupplierUsecase {
  const CreateSupplierUsecase({required super.repository});

  Future<Result<SupplierModel>> call(SupplierModel model) async {
    try {
      await repository.insert(model);
      return Result.success(data: model);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class UpdateSupplierUsecase extends SupplierUsecase {
  const UpdateSupplierUsecase({required super.repository});

  Future<Result<void>> call(SupplierModel model) async {
    try {
      await repository.update(model);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class DeleteSupplierUsecase extends SupplierUsecase {
  const DeleteSupplierUsecase({required super.repository});

  Future<Result<void>> call(String id) async {
    try {
      await repository.delete(id);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}