import '../../data/models/recipe_model.dart';

/// Repository interface for recipe (BOM)
abstract class RecipeRepository  {
  Future<void> insert(Recipe model);
  Future<void> update(Recipe model);
  Future<void> delete(String id);
  Future<List<Recipe>> getAll();
  Future<List<Recipe>> getByProductId(String productId);
  Future<Recipe?> getById(String id);
  Future<void> updateOrCreate(Recipe model);
}
