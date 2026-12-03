import '../../../core/utilities/console_logger.dart';
import '../datasources/interfaces/bahan_datasource.dart';
import '../models/bahan_model.dart';
import '../../domain/repositories/bahan_repository.dart';

/// Repository implementation
class BahanRepositoryImpl implements BahanRepository {
  final BahanDatasource datasource;

  BahanRepositoryImpl({required this.datasource});

  @override
  Future<void> insert(BahanModel model) async {
    try {
      await datasource.insert(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }

  @override
  Future<void> update(BahanModel model) async {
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
  Future<List<BahanModel>> getAll() async {
    try {
      return await datasource.getAll();
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<BahanModel?> getById(String id) async {
    try {
      return await datasource.getById(id);
    } catch (e) {
      ConsoleLogger.ce(e);
      return null;
    }
  }

  @override
  Future<void> updateOrCreate(BahanModel model) async {
    try {
      await datasource.updateOrCreate(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }
}