import '../../models/recipe_model.dart';

/// Datasource interface (shared by local & remote)
abstract class RecipeDatasource {
  Future<void> insert(Recipe model);
  Future<void> update(Recipe model);
  Future<void> delete(String id);
  Future<List<Recipe>> getAll();
  Future<List<Recipe>> getByProductId(String productId);
  Future<Recipe?> getById(String id);
  Future<void> updateOrCreate(Recipe model);
}
