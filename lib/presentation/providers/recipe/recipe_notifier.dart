import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/recipe_model.dart';
import '../../../domain/entities/recipe_entity.dart';
import '../../../domain/repositories/recipe_repository.dart';
import '../../../domain/usecases/recipe_usecases.dart';
import '../recipe/recipe_state.dart';
import '../../../app/di/app_providers.dart';

/// Notifier for recipe
class RecipeNotifier extends Notifier<RecipeState> {
  @override
  RecipeState build() {
    Future.microtask(() => loadAll());
    return RecipeState.initial();
  }

  RecipeRepository get _repo => ref.read(recipeRepositoryProvider);

  Future<void> loadAll() async {
    final result = await GetRecipeUsecase(repository: _repo).call();

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      recipes: result.data ?? [],
      entities: (result.data ?? []).map((model) => RecipeEntity.fromModel(model)).toList(),
      isLoading: false,
    );
  }

  Future<void> loadByProductId(String productId) async {
    final result = await GetRecipeByProductIdUsecase(repository: _repo).call(productId);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      recipes: result.data ?? [],
      entities: (result.data ?? []).map((model) => RecipeEntity.fromModel(model)).toList(),
      isLoading: false,
    );
  }

  Future<void> insert(Recipe model) async {
    final result = await CreateRecipeUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      recipes: [model, ...state.recipes],
      entities: [RecipeEntity.fromModel(model), ...state.entities],
      errorMessage: null,
      isLoading: false,
    );
  }

  Future<void> update(Recipe model) async {
    final result = await UpdateRecipeUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    final recipes = state.recipes.where((item) => item.id != model.id).toList();
    final entities = state.entities.where((item) => item.id != model.id).toList();

    state = state.copyWith(
      recipes: [model, ...recipes],
      entities: [RecipeEntity.fromModel(model), ...entities],
      errorMessage: null,
      isLoading: false,
    );
  }

  Future<void> delete(String id) async {
    final result = await DeleteRecipeUsecase(repository: _repo).call(id);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      recipes: state.recipes.where((item) => item.id != id).toList(),
      entities: state.entities.where((item) => item.id != id).toList(),
      errorMessage: null,
      isLoading: false,
    );
  }
}