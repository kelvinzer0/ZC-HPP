import 'package:sqflite/sqflite.dart';
import '../../models/supplier_model.dart';
import '../interfaces/supplier_datasource.dart';

/// Local datasource implementation (sqflite)
class SupplierLocalDatasourceImpl implements SupplierDatasource {
  final Database db;

  SupplierLocalDatasourceImpl({required this.db});

  @override
  Future<void> insert(SupplierModel model) async {
    await db.insert('suppliers', model.toJson());
  }

  @override
  Future<void> update(SupplierModel model) async {
    await db.update('suppliers', model.toJson(), where: 'id = ?', whereArgs: [model.id]);
  }

  @override
  Future<void> delete(String id) async {
    await db.delete('suppliers', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<SupplierModel>> getAll() async {
    final rows = await db.query('suppliers');
    return rows.map((row) => SupplierModel.fromJson(row)).toList();
  }

  @override
  Future<SupplierModel?> getById(String id) async {
    final row = await db.rawQuery('SELECT * FROM suppliers WHERE id = ?', [id]);
    if (row.isEmpty) return null;
    return SupplierModel.fromJson(row.first);
  }

  @override
  Future<void> updateOrCreate(SupplierModel model) async {
    await db.insert('suppliers', model.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
