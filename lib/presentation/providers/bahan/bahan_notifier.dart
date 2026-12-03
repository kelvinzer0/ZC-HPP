import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/bahan_model.dart';
import '../../../domain/entities/bahan_entity.dart';
import '../../../domain/repositories/bahan_repository.dart';
import '../../../domain/usecases/bahan_usecases.dart';
import '../bahan/bahan_state.dart';
import '../../../app/di/app_providers.dart';

/// Notifier for bahan
class BahanNotifier extends Notifier<BahanState> {
  @override
  BahanState build() {
    Future.microtask(() => loadAll());
    return BahanState.initial();
  }

  BahanRepository get _repo => ref.read(bahanRepositoryProvider);

  Future<void> loadAll() async {
    final result = await GetBahanUsecase(repository: _repo).call();

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      bahan: result.data ?? [],
      entities: (result.data ?? []).map((model) => BahanEntity.fromModel(model)).toList(),
      isLoading: false,
    );
  }

  Future<void> insert(BahanModel model) async {
    final result = await CreateBahanUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      bahan: [model, ...state.bahan],
      entities: [BahanEntity.fromModel(model), ...state.entities],
      errorMessage: null,
      isLoading: false,
    );
  }

  Future<void> update(BahanModel model) async {
    final result = await UpdateBahanUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    final bahan = state.bahan.where((item) => item.id != model.id).toList();
    final entities = state.entities.where((item) => item.id != model.id).toList();

    state = state.copyWith(
      bahan: [model, ...bahan],
      entities: [BahanEntity.fromModel(model), ...entities],
      errorMessage: null,
      isLoading: false,
    );
  }

  Future<void> delete(String id) async {
    final result = await DeleteBahanUsecase(repository: _repo).call(id);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      bahan: state.bahan.where((item) => item.id != id).toList(),
      entities: state.entities.where((item) => item.id != id).toList(),
      errorMessage: null,
      isLoading: false,
    );
  }
}