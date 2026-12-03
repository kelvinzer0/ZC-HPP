import '../../../core/utilities/console_logger.dart';
import '../datasources/interfaces/recipe_datasource.dart';
import '../models/recipe_model.dart';
import '../../domain/repositories/recipe_repository.dart';

/// Repository implementation
class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeDatasource datasource;

  RecipeRepositoryImpl({required this.datasource});

  @override
  Future<void> insert(Recipe model) async {
    try {
      await datasource.insert(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }

  @override
  Future<void> update(Recipe model) async {
    try {
      await datasource.update(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await datasource.delete(id);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }

  @override
  Future<List<Recipe>> getAll() async {
    try {
      return await datasource.getAll();
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<List<Recipe>> getByProductId(String productId) async {
    try {
      return await datasource.getByProductId(productId);
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<Recipe?> getById(String id) async {
    try {
      return await datasource.getById(id);
    } catch (e) {
      ConsoleLogger.ce(e);
      return null;
    }
  }

  @override
  Future<void> updateOrCreate(Recipe model) async {
    try {
      await datasource.updateOrCreate(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }
}