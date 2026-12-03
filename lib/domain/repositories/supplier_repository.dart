import '../../data/models/supplier_model.dart';

/// Repository interface for supplier
abstract class SupplierRepository  {
  Future<void> insert(SupplierModel model);
  Future<void> update(SupplierModel model);
  Future<void> delete(String id);
  Future<List<SupplierModel>> getAll();
  Future<SupplierModel?> getById(String id);
  Future<void> updateOrCreate(SupplierModel model);
}
