import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/supplier_model.dart';
import '../../../domain/entities/supplier_entity.dart';
import '../../../domain/repositories/supplier_repository.dart';
import '../../../domain/usecases/supplier_usecases.dart';
import '../supplier/supplier_state.dart';
import '../../../app/di/app_providers.dart';

/// Notifier for supplier
class SupplierNotifier extends Notifier<SupplierState> {
  @override
  SupplierState build() {
    Future.microtask(() => loadAll());
    return SupplierState.initial();
  }

  SupplierRepository get _repo => ref.read(supplierRepositoryProvider);

  Future<void> loadAll() async {
    final result = await GetSupplierUsecase(repository: _repo).call();

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      suppliers: result.data ?? [],
      entities: (result.data ?? []).map((model) => SupplierEntity.fromModel(model)).toList(),
      isLoading: false,
    );
  }

  Future<void> insert(SupplierModel model) async {
    final result = await CreateSupplierUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      suppliers: [model, ...state.suppliers],
      entities: [SupplierEntity.fromModel(model), ...state.entities],
      errorMessage: null,
      isLoading: false,
    );
  }

  Future<void> update(SupplierModel model) async {
    final result = await UpdateSupplierUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    final suppliers = state.suppliers.where((item) => item.id != model.id).toList();
    final entities = state.entities.where((item) => item.id != model.id).toList();

    state = state.copyWith(
      suppliers: [model, ...suppliers],
      entities: [SupplierEntity.fromModel(model), ...entities],
      errorMessage: null,
      isLoading: false,
    );
  }

  Future<void> delete(String id) async {
    final result = await DeleteSupplierUsecase(repository: _repo).call(id);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      suppliers: state.suppliers.where((item) => item.id != id).toList(),
      entities: state.entities.where((item) => item.id != id).toList(),
      errorMessage: null,
      isLoading: false,
    );
  }
}