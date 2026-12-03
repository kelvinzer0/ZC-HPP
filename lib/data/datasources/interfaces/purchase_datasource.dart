import '../../models/purchase_model.dart';

/// Datasource interface (shared by local & remote)
abstract class PurchaseDatasource {
  Future<void> insert(PurchaseModel model);
  Future<void> delete(String id);
  Future<List<PurchaseModel>> getAll();
  Future<void> updateOrCreate(PurchaseModel model);
}
