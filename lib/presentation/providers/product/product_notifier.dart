import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/product_model.dart';
import '../../../domain/entities/product_entity.dart';
import '../../../domain/repositories/product_repository.dart';
import '../../../domain/usecases/product_usecases.dart';
import '../product/product_state.dart';
import '../../../app/di/app_providers.dart';

/// Notifier for product
class ProductNotifier extends Notifier<ProductState> {
  @override
  ProductState build() {
    Future.microtask(() => loadAll());
    return ProductState.initial();
  }

  ProductRepository get _repo => ref.read(productRepositoryProvider);

  Future<void> loadAll({int? offset}) async {
    final result = await GetProductUsecase(repository: _repo).call();

    if (result.isFailure) {
      state = ProductState(
        products: state.products,
        entities: state.entities,
        isLoading: false,
        errorMessage: result.message,
      );
      return;
    }

    state = ProductState(
      products: result.data ?? [],
      entities: (result.data ?? []).map((model) => ProductEntity.fromModel(model)).toList(),
      isLoading: false,
      errorMessage: null,
    );
  }

  Future<void> insert(ProductModel model) async {
    final result = await CreateProductUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = ProductState(
        products: state.products,
        entities: state.entities,
        isLoading: false,
        errorMessage: result.message,
      );
      return;
    }

    state = ProductState(
      products: [model, ...state.products],
      entities: [ProductEntity.fromModel(model), ...state.entities],
      isLoading: false,
      errorMessage: null,
    );
  }

  Future<void> update(ProductModel model) async {
    final result = await UpdateProductUsecase(repository: _repo).call(model);

    if (result.isFailure) {
      state = ProductState(
        products: state.products,
        entities: state.entities,
        isLoading: false,
        errorMessage: result.message,
      );
      return;
    }

    final products = state.products.where((product) => product.id != model.id).toList();
    final entities = state.entities.where((entity) => entity.id != model.id).toList();

    state = ProductState(
      products: [model, ...products],
      entities: [ProductEntity.fromModel(model), ...entities],
      isLoading: false,
      errorMessage: null,
    );
  }

  Future<void> delete(String id) async {
    final result = await DeleteProductUsecase(repository: _repo).call(id);

    if (result.isFailure) {
      state = ProductState(
        products: state.products,
        entities: state.entities,
        isLoading: false,
        errorMessage: result.message,
      );
      return;
    }

    state = ProductState(
      products: state.products.where((product) => product.id != id).toList(),
      entities: state.entities.where((entity) => entity.id != id).toList(),
      isLoading: false,
      errorMessage: null,
    );
  }
}