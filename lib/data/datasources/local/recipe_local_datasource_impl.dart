import 'package:sqflite/sqflite.dart';
import '../../models/recipe_model.dart';
import '../interfaces/recipe_datasource.dart';

/// Local datasource implementation (sqflite)
class RecipeLocalDatasourceImpl implements RecipeDatasource {
  final Database db;

  RecipeLocalDatasourceImpl({required this.db});

  @override
  Future<void> insert(Recipe model) async {
    await db.insert('recipes', model.toJson());
  }

  @override
  Future<void> update(Recipe model) async {
    await db.update('recipes', model.toJson(), where: 'id = ?', whereArgs: [model.id]);
  }

  @override
  Future<void> delete(String id) async {
    await db.delete('recipes', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<Recipe>> getAll() async {
    final recipesRows = await db.query('recipes');
    final materialsRows = await db.query('recipe_materials');

    // Group materials by recipeId
    final materialMap = <String, List<RecipeMaterial>>{};
    for (final row in materialsRows) {
      final m = RecipeMaterial.fromJson(row);
      materialMap.putIfAbsent(m.recipeId, () => []).add(m);
    }

    return recipesRows.map((row) {
      final recipe = Recipe.fromJson(row);
      return Recipe(
        id: recipe.id,
        productId: recipe.productId,
        version: recipe.version,
        materials: materialMap[recipe.id] ?? [],
        createdAt: recipe.createdAt,
      );
    }).toList();
  }

  @override
  Future<List<Recipe>> getByProductId(String productId) async {
    final recipesRows = await db.query(
      'recipes',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    if (recipesRows.isEmpty) return [];

    final results = <Recipe>[];
    for (final row in recipesRows) {
      final recipe = Recipe.fromJson(row);
      final materialsRows = await _getMaterials(recipe.id);
      results.add(Recipe(
        id: recipe.id,
        productId: recipe.productId,
        version: recipe.version,
        materials: materialsRows,
        createdAt: recipe.createdAt,
      ));
    }
    return results;
  }

  @override
  Future<Recipe?> getById(String id) async {
    final row = await db.rawQuery('SELECT * FROM recipes WHERE id = ?', [id]);
    if (row.isEmpty) return null;
    final recipe = Recipe.fromJson(row.first);
    final materialsRows = await _getMaterials(id);
    return Recipe(
      id: recipe.id,
      productId: recipe.productId,
      version: recipe.version,
      materials: materialsRows,
      createdAt: recipe.createdAt,
    );
  }

  Future<List<RecipeMaterial>> _getMaterials(String recipeId) async {
    final rows = await db.query('recipe_materials',
        where: 'recipe_id = ?', whereArgs: [recipeId]);
    return rows.map((row) => RecipeMaterial.fromJson(row)).toList();
  }

  @override
  Future<void> updateOrCreate(Recipe model) async {
    await db.insert('recipes', model.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
