import '../../data/models/product_model.dart';

/// Repository interface for product
abstract class ProductRepository  {
  Future<void> insert(ProductModel model);
  Future<void> update(ProductModel model);
  Future<void> delete(String id);
  Future<List<ProductModel>> getAll();
  Future<ProductModel?> getById(String id);
  Future<void> updateOrCreate(ProductModel model);
}
