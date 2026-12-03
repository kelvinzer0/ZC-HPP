import '../../../core/utilities/console_logger.dart';
import '../datasources/interfaces/production_log_datasource.dart';
import '../models/production_log_model.dart';
import '../../domain/repositories/production_log_repository.dart';

/// Repository implementation
class ProductionLogRepositoryImpl implements ProductionLogRepository {
  final ProductionLogDatasource datasource;

  ProductionLogRepositoryImpl({required this.datasource});

  @override
  Future<void> insert(ProductionLogModel model) async {
    try {
      await datasource.insert(model);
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
  Future<List<ProductionLogModel>> getAll() async {
    try {
      return await datasource.getAll();
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<List<ProductionLogModel>> getByProductId(String productId) async {
    try {
      return await datasource.getByProductId(productId);
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<List<ProductionLogModel>> getByDate(DateTime date) async {
    try {
      return await datasource.getByDate(date);
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<void> updateOrCreate(ProductionLogModel model) async {
    try {
      await datasource.updateOrCreate(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }
}