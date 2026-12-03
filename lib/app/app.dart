import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/themes/app_theme.dart';
import '../main.dart';

/// App root
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'ZC HPP',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: AppTheme().init(),
      darkTheme: AppTheme().initDark(),
    );
  }
}