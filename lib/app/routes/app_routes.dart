import 'package:flutter/widgets.dart';

/// App routes
class AppRoutes {
  AppRoutes._();

  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

  static const String homePath = '/';
  static const String productsPath = '/products';
  static const String productCreatePath = '/products/product-create';
  static const String productEditPath = '/products/product-edit';
  static const String productDetailPath = '/products/product-detail';
  static const String bahanPath = '/bahan';
  static const String bahanAddPath = '/bahan/bahan-add';
  static const String bahanEditPath = '/bahan/bahan-edit';
  static const String bahanDetailPath = '/bahan/bahan-detail';
  static const String recipesPath = '/recipes';
  static const String recipeAddPath = '/recipes/recipe-add';
  static const String recipeEditPath = '/recipes/recipe-edit';
  static const String recipeDetailPath = '/recipes/recipe-detail';
  static const String productionPath = '/production';
  static const String productionDetailPath = '/production/production-detail';
  static const String suppliersPath = '/suppliers';
  static const String supplierAddPath = '/suppliers/supplier-add';
  static const String supplierEditPath = '/suppliers/supplier-edit';
  static const String supplierDetailPath = '/suppliers/supplier-detail';
  static const String purchasesPath = '/purchases';
  static const String purchaseAddPath = '/purchases/purchase-add';
  static const String purchaseEditPath = '/purchases/purchase-edit';
  static const String purchaseDetailPath = '/purchases/purchase-detail';
  static const String reportsPath = '/reports';
}
