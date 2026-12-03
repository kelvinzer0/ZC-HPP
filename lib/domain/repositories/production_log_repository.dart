import '../../data/models/production_log_model.dart';

/// Repository interface for production log
abstract class ProductionLogRepository  {
  Future<void> insert(ProductionLogModel model);
  Future<void> delete(String id);
  Future<List<ProductionLogModel>> getAll();
  Future<List<ProductionLogModel>> getByProductId(String productId);
  Future<List<ProductionLogModel>> getByDate(DateTime date);
  Future<void> updateOrCreate(ProductionLogModel model);
}
