import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/connectivity/connectivity_service.dart';
import '../../core/services/database/database_service.dart';
import '../../data/datasources/local/bahan_local_datasource_impl.dart';
import '../../data/datasources/local/purchase_local_datasource_impl.dart';
import '../../data/datasources/local/product_local_datasource_impl.dart';
import '../../data/datasources/local/production_log_local_datasource_impl.dart';
import '../../data/datasources/local/recipe_local_datasource_impl.dart';
import '../../data/datasources/local/supplier_local_datasource_impl.dart';
import '../../data/repositories/bahan_repository_impl.dart';
import '../../data/repositories/purchase_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/production_log_repository_impl.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../data/repositories/supplier_repository_impl.dart';
import '../../domain/repositories/bahan_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/production_log_repository.dart';
import '../../domain/repositories/purchase_repository.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/repositories/supplier_repository.dart';
import '../../presentation/providers/bahan/bahan_notifier.dart';
import '../../presentation/providers/bahan/bahan_state.dart';
import '../../presentation/providers/purchase/purchase_notifier.dart';
import '../../presentation/providers/purchase/purchase_state.dart';
import '../../presentation/providers/product/product_notifier.dart';
import '../../presentation/providers/product/product_state.dart';
import '../../presentation/providers/production/production_notifier.dart';
import '../../presentation/providers/production/production_state.dart';
import '../../presentation/providers/recipe/recipe_notifier.dart';
import '../../presentation/providers/recipe/recipe_state.dart';
import '../../presentation/providers/supplier/supplier_notifier.dart';
import '../../presentation/providers/supplier/supplier_state.dart';

/// Database service provider (referenced from main.dart)
final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return _sharedDatabase;
});

final DatabaseService _sharedDatabase = DatabaseService();

/// Provider family for connectivity
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

/// Provider for shared preferences — initialised manually in main.dart
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden in main.dart');
});

/// Provider family for product
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final database = ref.watch(databaseServiceProvider);
  return ProductRepositoryImpl(
    datasource: ProductLocalDatasourceImpl(db: database.db),
  );
});

final productNotifierProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);

/// Provider family for bahan
final bahanRepositoryProvider = Provider<BahanRepository>((ref) {
  final database = ref.watch(databaseServiceProvider);
  return BahanRepositoryImpl(
    datasource: BahanLocalDatasourceImpl(db: database.db),
  );
});

final bahanNotifierProvider = NotifierProvider<BahanNotifier, BahanState>(
  BahanNotifier.new,
);

/// Provider family for recipe
final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  final database = ref.watch(databaseServiceProvider);
  return RecipeRepositoryImpl(
    datasource: RecipeLocalDatasourceImpl(db: database.db),
  );
});

final recipeNotifierProvider = NotifierProvider<RecipeNotifier, RecipeState>(
  RecipeNotifier.new,
);

/// Provider family for production
final productionRepositoryProvider = Provider<ProductionLogRepository>((ref) {
  final database = ref.watch(databaseServiceProvider);
  return ProductionLogRepositoryImpl(
    datasource: ProductionLogLocalDatasourceImpl(db: database.db),
  );
});

final productionNotifierProvider = NotifierProvider<ProductionNotifier, ProductionState>(
  ProductionNotifier.new,
);

/// Provider family for supplier
final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  final database = ref.watch(databaseServiceProvider);
  return SupplierRepositoryImpl(
    datasource: SupplierLocalDatasourceImpl(db: database.db),
  );
});

final supplierNotifierProvider = NotifierProvider<SupplierNotifier, SupplierState>(
  SupplierNotifier.new,
);

/// Provider family for purchase
final purchaseRepositoryProvider = Provider<PurchaseRepository>((ref) {
  final database = ref.watch(databaseServiceProvider);
  return PurchaseRepositoryImpl(
    datasource: PurchaseLocalDatasourceImpl(db: database.db),
  );
});

final purchaseNotifierProvider = NotifierProvider<PurchaseNotifier, PurchaseState>(
  PurchaseNotifier.new,
);
