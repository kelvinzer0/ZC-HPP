import 'package:equatable/equatable.dart';

import '../../core/common/result.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

/// Usecases for product operations
abstract class ProductUsecase extends Equatable {
  final ProductRepository repository;

  const ProductUsecase({required this.repository});

  @override
  List<Object?> get props => [repository];
}

class GetProductUsecase extends ProductUsecase {
  const GetProductUsecase({required super.repository});

  Future<Result<List<ProductModel>>> call() async {
    try {
      final data = await repository.getAll();
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class GetProductByIdUsecase extends ProductUsecase {
  const GetProductByIdUsecase({required super.repository});

  Future<Result<ProductModel?>> call(String id) async {
    try {
      final data = await repository.getById(id);
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class CreateProductUsecase extends ProductUsecase {
  const CreateProductUsecase({required super.repository});

  Future<Result<ProductModel>> call(ProductModel model) async {
    try {
      await repository.insert(model);
      return Result.success(data: model);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class UpdateProductUsecase extends ProductUsecase {
  const UpdateProductUsecase({required super.repository});

  Future<Result<void>> call(ProductModel model) async {
    try {
      await repository.update(model);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class DeleteProductUsecase extends ProductUsecase {
  const DeleteProductUsecase({required super.repository});

  Future<Result<void>> call(String id) async {
    try {
      await repository.delete(id);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}