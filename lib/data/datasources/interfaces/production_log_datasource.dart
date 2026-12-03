import '../../models/production_log_model.dart';

/// Datasource interface (shared by local & remote)
abstract class ProductionLogDatasource {
  Future<void> insert(ProductionLogModel model);
  Future<void> delete(String id);
  Future<List<ProductionLogModel>> getAll();
  Future<List<ProductionLogModel>> getByProductId(String productId);
  Future<List<ProductionLogModel>> getByDate(DateTime date);
  Future<void> updateOrCreate(ProductionLogModel model);
}
