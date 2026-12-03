import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/app_extensions.dart';

import '../../../app/routes/app_routes.dart';
import '../home/home_screen.dart';

/// Main navigation screen
class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: const HomeScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go(AppRoutes.homePath);
              break;
            case 1:
              context.go(AppRoutes.productsPath);
              break;
            case 2:
              context.go(AppRoutes.bahanPath);
              break;
            case 3:
              context.go(AppRoutes.reportsPath);
              break;
            case 4:
              context.go(AppRoutes.suppliersPath);
              break;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.point_of_sale),
            selectedIcon: Icon(Icons.point_of_sale_outlined),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Produk',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: 'Bahan',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Laporan',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Supplier',
          ),
        ],
      ),
    );
  }
}
