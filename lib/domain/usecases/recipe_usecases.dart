import 'package:equatable/equatable.dart';

import '../../core/common/result.dart';
import '../../data/models/recipe_model.dart';
import '../repositories/recipe_repository.dart';

/// Usecases for recipe (BOM) operations
abstract class RecipeUsecase extends Equatable {
  final RecipeRepository repository;

  const RecipeUsecase({required this.repository});

  @override
  List<Object?> get props => [repository];
}

class GetRecipeUsecase extends RecipeUsecase {
  const GetRecipeUsecase({required super.repository});

  Future<Result<List<Recipe>>> call() async {
    try {
      final data = await repository.getAll();
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class GetRecipeByProductIdUsecase extends RecipeUsecase {
  const GetRecipeByProductIdUsecase({required super.repository});

  Future<Result<List<Recipe>>> call(String productId) async {
    try {
      final data = await repository.getByProductId(productId);
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class GetRecipeByIdUsecase extends RecipeUsecase {
  const GetRecipeByIdUsecase({required super.repository});

  Future<Result<Recipe?>> call(String id) async {
    try {
      final data = await repository.getById(id);
      return Result.success(data: data);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class CreateRecipeUsecase extends RecipeUsecase {
  const CreateRecipeUsecase({required super.repository});

  Future<Result<Recipe>> call(Recipe model) async {
    try {
      await repository.insert(model);
      return Result.success(data: model);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class UpdateRecipeUsecase extends RecipeUsecase {
  const UpdateRecipeUsecase({required super.repository});

  Future<Result<void>> call(Recipe model) async {
    try {
      await repository.update(model);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}

class DeleteRecipeUsecase extends RecipeUsecase {
  const DeleteRecipeUsecase({required super.repository});

  Future<Result<void>> call(String id) async {
    try {
      await repository.delete(id);
      return Result.success(data: null);
    } catch (e) {
      return Result.failure(error: e);
    }
  }
}