import '../../data/models/bahan_model.dart';

/// Repository interface for bahan (material)
abstract class BahanRepository  {
  Future<void> insert(BahanModel model);
  Future<void> update(BahanModel model);
  Future<void> delete(String id);
  Future<List<BahanModel>> getAll();
  Future<BahanModel?> getById(String id);
  Future<void> updateOrCreate(BahanModel model);
}
