import '../../../core/utilities/console_logger.dart';
import '../datasources/interfaces/product_datasource.dart';
import '../models/product_model.dart';
import '../../domain/repositories/product_repository.dart';

/// Repository implementation
class ProductRepositoryImpl implements ProductRepository {
  final ProductDatasource datasource;

  ProductRepositoryImpl({required this.datasource});

  @override
  Future<void> insert(ProductModel model) async {
    try {
      await datasource.insert(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }

  @override
  Future<void> update(ProductModel model) async {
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
  Future<List<ProductModel>> getAll() async {
    try {
      return await datasource.getAll();
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<ProductModel?> getById(String id) async {
    try {
      return await datasource.getById(id);
    } catch (e) {
      ConsoleLogger.ce(e);
      return null;
    }
  }

  @override
  Future<void> updateOrCreate(ProductModel model) async {
    try {
      await datasource.updateOrCreate(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }
}