import '../../../core/utilities/console_logger.dart';
import '../datasources/interfaces/purchase_datasource.dart';
import '../models/purchase_model.dart';
import '../../domain/repositories/purchase_repository.dart';

/// Repository implementation
class PurchaseRepositoryImpl implements PurchaseRepository {
  final PurchaseDatasource datasource;

  PurchaseRepositoryImpl({required this.datasource});

  @override
  Future<void> insert(PurchaseModel model) async {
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
  Future<List<PurchaseModel>> getAll() async {
    try {
      return await datasource.getAll();
    } catch (e) {
      ConsoleLogger.ce(e);
      return [];
    }
  }

  @override
  Future<void> updateOrCreate(PurchaseModel model) async {
    try {
      await datasource.updateOrCreate(model);
    } catch (e) {
      ConsoleLogger.ce(e);
      rethrow;
    }
  }
}