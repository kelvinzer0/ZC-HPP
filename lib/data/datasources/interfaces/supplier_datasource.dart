import '../../models/supplier_model.dart';

/// Datasource interface (shared by local & remote)
abstract class SupplierDatasource {
  Future<void> insert(SupplierModel model);
  Future<void> update(SupplierModel model);
  Future<void> delete(String id);
  Future<List<SupplierModel>> getAll();
  Future<SupplierModel?> getById(String id);
  Future<void> updateOrCreate(SupplierModel model);
}
