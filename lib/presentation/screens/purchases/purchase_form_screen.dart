import 'package:flutter/material.dart';

/// Purchase form screen
class PurchaseFormScreen extends StatefulWidget {
  final String? id;

  const PurchaseFormScreen({super.key, this.id});

  @override
  State<PurchaseFormScreen> createState() => _PurchaseFormScreenState();
}

class _PurchaseFormScreenState extends State<PurchaseFormScreen> {
  bool get isEditing => widget.id != null && widget.id!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Pembelian' : 'Tambah Pembelian'),
      ),
      body: const Center(
        child: Text('Form pembelian akan diimplementasikan'),
      ),
    );
  }
}