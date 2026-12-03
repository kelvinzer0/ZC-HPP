import 'package:sqflite/sqflite.dart';
import '../../models/product_model.dart';
import '../interfaces/product_datasource.dart';

/// Local datasource implementation (sqflite)
class ProductLocalDatasourceImpl implements ProductDatasource {
  final Database db;

  ProductLocalDatasourceImpl({required this.db});

  @override
  Future<void> insert(ProductModel model) async {
    await db.insert('products', model.toJson());
  }

  @override
  Future<void> update(ProductModel model) async {
    await db.update('products', model.toJson(), where: 'id = ?', whereArgs: [model.id]);
  }

  @override
  Future<void> delete(String id) async {
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<ProductModel>> getAll() async {
    final rows = await db.query('products');
    return rows.map((row) => ProductModel.fromJson(row)).toList();
  }

  @override
  Future<ProductModel?> getById(String id) async {
    final row = await db.rawQuery('SELECT * FROM products WHERE id = ?', [id]);
    if (row.isEmpty) return null;
    return ProductModel.fromJson(row.first);
  }

  @override
  Future<void> updateOrCreate(ProductModel model) async {
    await db.insert(
      'products',
      model.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
