import '../../data/models/purchase_model.dart';

/// Repository interface for purchase
abstract class PurchaseRepository  {
  Future<void> insert(PurchaseModel model);
  Future<void> delete(String id);
  Future<List<PurchaseModel>> getAll();
  Future<void> updateOrCreate(PurchaseModel model);
}
