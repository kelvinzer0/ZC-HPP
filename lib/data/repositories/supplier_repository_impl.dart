import '../../../core/utilities/console_logger.dart';
import '../datasources/interfaces/supplier_datasource.dart';
import '../models/supplier_model.dart';
import '../../domain/repositories/supplier_repository.dart';

/// Repository implementation
class SupplierRepositoryImpl implements SupplierRepository {
  final SupplierDatasource datasource;

  SupplierRepositoryImpl({required this.datasource});

  @override
  Future<void> insert(SupplierModel model) async {
    try {
      await datasource.insert(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }

  @override
  Future<void> update(SupplierModel model) async {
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
  Future<List<SupplierModel>> getAll() async {
    try {
      return await datasource.getAll();
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<SupplierModel?> getById(String id) async {
    try {
      return await datasource.getById(id);
    } catch (e) {
      ConsoleLogger.ce(e);
      return null;
    }
  }

  @override
  Future<void> updateOrCreate(SupplierModel model) async {
    try {
      await datasource.updateOrCreate(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }
}