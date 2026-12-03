import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/di/app_providers.dart';
import 'app/routes/app_routes.dart';
import 'core/services/database/database_service.dart';
import 'presentation/screens/bahan/bahan_detail_screen.dart';
import 'presentation/screens/bahan/bahan_form_screen.dart';
import 'presentation/screens/bahan/bahan_screen.dart';
import 'presentation/screens/main/main_screen.dart';
import 'presentation/screens/production/production_detail_screen.dart';
import 'presentation/screens/production/production_screen.dart';
import 'presentation/screens/products/product_detail_screen.dart';
import 'presentation/screens/products/product_form_screen.dart';
import 'presentation/screens/products/product_screen.dart';
import 'presentation/screens/purchases/purchase_detail_screen.dart';
import 'presentation/screens/purchases/purchase_form_screen.dart';
import 'presentation/screens/purchases/purchase_screen.dart';
import 'presentation/screens/recipes/recipe_detail_screen.dart';
import 'presentation/screens/recipes/recipe_form_screen.dart';
import 'presentation/screens/recipes/recipe_screen.dart';
import 'presentation/screens/reports/report_screen.dart';
import 'presentation/screens/suppliers/supplier_detail_screen.dart';
import 'presentation/screens/suppliers/supplier_form_screen.dart';
import 'presentation/screens/suppliers/supplier_screen.dart';

/// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: AppRoutes.rootNavigatorKey,
    initialLocation: AppRoutes.homePath,
    routes: [
      GoRoute(
        path: AppRoutes.homePath,
        name: 'home',
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: AppRoutes.productsPath,
        name: 'products',
        builder: (context, state) => const ProductScreen(),
      ),
      GoRoute(
        path: AppRoutes.productCreatePath,
        name: 'product-create',
        builder: (context, state) => ProductFormScreen(isEditing: false),
      ),
      GoRoute(
        path: '${AppRoutes.productEditPath}/:id',
        name: 'product-edit',
        builder: (context, state) => ProductFormScreen(
          isEditing: true,
          productId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.productDetailPath,
        name: 'product-detail',
        builder: (context, state) => ProductDetailScreen(
          productId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.bahanPath,
        name: 'bahan',
        builder: (context, state) => const BahanScreen(),
      ),
      GoRoute(
        path: AppRoutes.bahanAddPath,
        name: 'bahan-add',
        builder: (context, state) => BahanFormScreen(isEditing: false),
      ),
      GoRoute(
        path: '${AppRoutes.bahanEditPath}/:id',
        name: 'bahan-edit',
        builder: (context, state) => BahanFormScreen(
          isEditing: true,
          bahanId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.bahanDetailPath,
        name: 'bahan-detail',
        builder: (context, state) => BahanDetailScreen(
          bahanId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.recipesPath,
        name: 'recipes',
        builder: (context, state) => const RecipeScreen(),
      ),
      GoRoute(
        path: AppRoutes.recipeAddPath,
        name: 'recipe-add',
        builder: (context, state) => RecipeFormScreen(isEditing: false),
      ),
      GoRoute(
        path: '${AppRoutes.recipeEditPath}/:id',
        name: 'recipe-edit',
        builder: (context, state) => RecipeFormScreen(
          isEditing: true,
          recipeId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.recipeDetailPath,
        name: 'recipe-detail',
        builder: (context, state) => RecipeDetailScreen(
          recipeId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.productionPath,
        name: 'production',
        builder: (context, state) => const ProductionScreen(),
      ),
      GoRoute(
        path: AppRoutes.productionDetailPath,
        name: 'production-detail',
        builder: (context, state) => ProductionDetailScreen(
          id: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.suppliersPath,
        name: 'suppliers',
        builder: (context, state) => const SupplierScreen(),
      ),
      GoRoute(
        path: AppRoutes.supplierAddPath,
        name: 'supplier-add',
        builder: (context, state) => SupplierFormScreen(isEditing: false),
      ),
      GoRoute(
        path: '${AppRoutes.supplierEditPath}/:id',
        name: 'supplier-edit',
        builder: (context, state) => SupplierFormScreen(
          isEditing: true,
          supplierId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.supplierDetailPath,
        name: 'supplier-detail',
        builder: (context, state) => SupplierDetailScreen(
          supplierId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.purchasesPath,
        name: 'purchases',
        builder: (context, state) => const PurchaseScreen(),
      ),
      GoRoute(
        path: AppRoutes.purchaseAddPath,
        name: 'purchase-add',
        builder: (context, state) => const PurchaseFormScreen(),
      ),
      GoRoute(
        path: '${AppRoutes.purchaseEditPath}/:id',
        name: 'purchase-edit',
        builder: (context, state) => PurchaseFormScreen(
          id: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.purchaseDetailPath,
        name: 'purchase-detail',
        builder: (context, state) => PurchaseDetailScreen(
          purchaseId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.reportsPath,
        name: 'reports',
        builder: (context, state) => const ReportScreen(),
      ),
    ],
  );
});

/// Shared database instance (used by all repositories)
final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return _sharedDatabase;
});

final _sharedDatabase = DatabaseService();

void main() async {
  // Initialize binding
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database
  await _sharedDatabase.init();

  // Set/lock screen orientation
  await SystemChrome.setPreferredOrientations([]);

  // Set Default SystemUIOverlayStyle
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      statusBarColor: Colors.transparent,
    ),
  );

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(await SharedPreferences.getInstance()),
      ],
      child: const App(),
    ),
  );
}