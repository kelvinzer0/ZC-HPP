import 'package:sqflite/sqflite.dart';
import '../../models/purchase_model.dart';
import '../interfaces/purchase_datasource.dart';

/// Local datasource implementation (sqflite)
class PurchaseLocalDatasourceImpl implements PurchaseDatasource {
  final Database db;

  PurchaseLocalDatasourceImpl({required this.db});

  @override
  Future<void> insert(PurchaseModel model) async {
    await db.insert('purchases', model.toJson());
  }

  @override
  Future<void> delete(String id) async {
    await db.delete('purchases', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<PurchaseModel>> getAll() async {
    final rows = await db.query('purchases');
    return rows.map((row) => PurchaseModel.fromJson(row)).toList();
  }

  @override
  Future<void> updateOrCreate(PurchaseModel model) async {
    await db.insert('purchases', model.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
