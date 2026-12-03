import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/purchase_model.dart';
import '../../../domain/repositories/purchase_repository.dart';
import '../../../domain/usecases/purchase_usecases.dart';
import '../purchase/purchase_state.dart';
import '../../../app/di/app_providers.dart';

/// Notifier for purchase
class PurchaseNotifier extends Notifier<PurchaseState> {
  @override
  PurchaseState build() {
    Future.microtask(() => loadAll());
    return PurchaseState.initial();
  }

  PurchaseRepository get _repo => ref.read(purchaseRepositoryProvider);

  Future<void> loadAll() async {
    final result = await GetPurchaseUsecase(repository: _repo).call();

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      purchases: result.data ?? [],
      isLoading: false,
    );
  }

  Future<void> insert(PurchaseModel model) async {
    final result = await CreatePurchaseUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = state.copyWith(
        errorMessage: result.message,
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      purchases: [model, ...state.purchases],
      isLoading: false,
    );
  }
}