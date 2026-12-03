import 'package:sqflite/sqflite.dart';
import '../../models/production_log_model.dart';
import '../interfaces/production_log_datasource.dart';

/// Local datasource implementation (sqflite)
class ProductionLogLocalDatasourceImpl implements ProductionLogDatasource {
  final Database db;

  ProductionLogLocalDatasourceImpl({required this.db});

  @override
  Future<void> insert(ProductionLogModel model) async {
    await db.insert('production_logs', model.toJson());
  }

  @override
  Future<void> delete(String id) async {
    await db.delete('production_logs', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<ProductionLogModel>> getAll() async {
    final rows = await db.query('production_logs');
    return rows.map((row) => ProductionLogModel.fromJson(row)).toList();
  }

  @override
  Future<List<ProductionLogModel>> getByProductId(String productId) async {
    final rows = await db.query(
      'production_logs',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    return rows.map((row) => ProductionLogModel.fromJson(row)).toList();
  }

  @override
  Future<List<ProductionLogModel>> getByDate(DateTime date) async {
    final rows = await db.query(
      'production_logs',
      where: 'produced_at >= ? AND produced_at < ?',
      whereArgs: [
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} 00:00:00',
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} 23:59:59',
      ],
    );
    return rows.map((row) => ProductionLogModel.fromJson(row)).toList();
  }

  @override
  Future<void> updateOrCreate(ProductionLogModel model) async {
    await db.insert('production_logs', model.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
