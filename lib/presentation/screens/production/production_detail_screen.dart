import 'package:flutter/material.dart';

/// Production detail screen
class ProductionDetailScreen extends StatelessWidget {
  final String id;

  const ProductionDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produksi')),
      body: Center(child: Text('Detail produksi: $id')),
    );
  }
}