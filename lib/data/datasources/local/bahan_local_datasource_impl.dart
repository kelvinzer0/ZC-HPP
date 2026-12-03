import 'package:sqflite/sqflite.dart';
import '../../models/bahan_model.dart';
import '../interfaces/bahan_datasource.dart';

/// Local datasource implementation (sqflite)
class BahanLocalDatasourceImpl implements BahanDatasource {
  final Database db;

  BahanLocalDatasourceImpl({required this.db});

  @override
  Future<void> insert(BahanModel model) async {
    await db.insert('bahan', model.toJson());
  }

  @override
  Future<void> update(BahanModel model) async {
    await db.update('bahan', model.toJson(), where: 'id = ?', whereArgs: [model.id]);
  }

  @override
  Future<void> delete(String id) async {
    await db.delete('bahan', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<BahanModel>> getAll() async {
    final rows = await db.query('bahan');
    return rows.map((row) => BahanModel.fromJson(row)).toList();
  }

  @override
  Future<BahanModel?> getById(String id) async {
    final row = await db.rawQuery('SELECT * FROM bahan WHERE id = ?', [id]);
    if (row.isEmpty) return null;
    return BahanModel.fromJson(row.first);
  }

  @override
  Future<void> updateOrCreate(BahanModel model) async {
    await db.insert('bahan', model.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
