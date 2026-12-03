import '../../models/bahan_model.dart';

/// Datasource interface (shared by local & remote)
abstract class BahanDatasource {
  Future<void> insert(BahanModel model);
  Future<void> update(BahanModel model);
  Future<void> delete(String id);
  Future<List<BahanModel>> getAll();
  Future<BahanModel?> getById(String id);
  Future<void> updateOrCreate(BahanModel model);
}
