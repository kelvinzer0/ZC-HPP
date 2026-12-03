import '../../models/product_model.dart';

/// Datasource interface (shared by local & remote)
abstract class ProductDatasource {
  Future<void> insert(ProductModel model);
  Future<void> update(ProductModel model);
  Future<void> delete(String id);
  Future<List<ProductModel>> getAll();
  Future<ProductModel?> getById(String id);
  Future<void> updateOrCreate(ProductModel model);
}
