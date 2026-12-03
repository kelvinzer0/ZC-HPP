import 'package:equatable/equatable.dart';

import '../../core/common/result.dart';
import '../../data/models/bahan_model.dart';
import '../repositories/bahan_repository.dart';

/// Usecases for bahan operations
abstract class BahanUsecase extends Equatable {
  final BahanRepository repository;

  const BahanUsecase({required this.repository});

  @override
  List<Object?> get props => [repository];
}

class GetBahanUsecase extends BahanUsecase {
  const GetBahanUsecase({required super.repository});

  Future<Result<List<BahanModel>>> call() async {
    try {
      final data = await repository.getAll();
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class GetBahanByIdUsecase extends BahanUsecase {
  const GetBahanByIdUsecase({required super.repository});

  Future<Result<BahanModel?>> call(String id) async {
    try {
      final data = await repository.getById(id);
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class CreateBahanUsecase extends BahanUsecase {
  const CreateBahanUsecase({required super.repository});

  Future<Result<BahanModel>> call(BahanModel model) async {
    try {
      await repository.insert(model);
      return Result.success(data: model);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class UpdateBahanUsecase extends BahanUsecase {
  const UpdateBahanUsecase({required super.repository});

  Future<Result<void>> call(BahanModel model) async {
    try {
      await repository.update(model);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class DeleteBahanUsecase extends BahanUsecase {
  const DeleteBahanUsecase({required super.repository});

  Future<Result<void>> call(String id) async {
    try {
      await repository.delete(id);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}