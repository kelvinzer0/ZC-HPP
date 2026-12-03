import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/extensions/app_extensions.dart';
import '../../../../core/themes/app_sizes.dart';
import '../../../../data/models/bahan_model.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';


/// Bahan form
class BahanForm extends StatefulWidget {
  final BahanModel? bahan;
  final bool isEditing;

  const BahanForm({
    super.key,
    this.bahan,
    this.isEditing = false,
  });

  @override
  State<BahanForm> createState() => _BahanFormState();
}

class _BahanFormState extends State<BahanForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _unitController = TextEditingController();
  final _costPerUnitController = TextEditingController();
  final _purchasePriceController = TextEditingController();
  final _supplierController = TextEditingController();
  final _stockOnHandController = TextEditingController();
  final _stockMinimumController = TextEditingController();

  String category = 'lainnya';
  String unit = 'pcs';
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();

    final bahan = widget.bahan;
    if (bahan != null) {
      _nameController.text = bahan.name;
      _categoryController.text = bahan.category;
      _unitController.text = bahan.unit;
      _costPerUnitController.text = bahan.costPerUnit.toStringAsFixed(2);
      _purchasePriceController.text = bahan.purchasePrice.toStringAsFixed(2);
      _supplierController.text = bahan.supplier ?? '';
      _stockOnHandController.text = bahan.stockOnHand.toStringAsFixed(2);
      _stockMinimumController.text = bahan.stockMinimum.toStringAsFixed(2);
      category = bahan.category;
      unit = bahan.unit;
      _hasChanges = false;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _unitController.dispose();
    _costPerUnitController.dispose();
    _purchasePriceController.dispose();
    _supplierController.dispose();
    _stockOnHandController.dispose();
    _stockMinimumController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _nameController,
                    labelText: 'Nama Bahan',
                    hintText: 'Contoh: Cup',
                    onChanged: (val) {
                      setState(() {
                        _nameController.text = val;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                SizedBox(
                  width: 120,
                  child: AppTextField(
                    controller: _categoryController,
                    hintText: 'Kategori',
                    onChanged: (val) {
                      setState(() {
                        category = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _unitController,
                    hintText: 'Satuan',
                    onChanged: (val) {
                      setState(() {
                        unit = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                SizedBox(
                  width: 120,
                  child: AppTextField(
                    controller: _supplierController,
                    hintText: 'Supplier',
                    onChanged: (val) {
                      setState(() {
                        _supplierController.text = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _costPerUnitController,
                    type: AppTextFieldType.currency,
                    labelText: 'Harga per Satuan',
                    hintText: '1000',
                    onChanged: (val) {
                      setState(() {
                        _costPerUnitController.text = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                Expanded(
                  child: AppTextField(
                    controller: _purchasePriceController,
                    type: AppTextFieldType.currency,
                    labelText: 'Harga Beli',
                    hintText: '1000',
                    onChanged: (val) {
                      setState(() {
                        _purchasePriceController.text = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _stockOnHandController,
                    type: AppTextFieldType.currency,
                    labelText: 'Stok Saat Ini',
                    hintText: '0',
                    onChanged: (val) {
                      setState(() {
                        _stockOnHandController.text = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                Expanded(
                  child: AppTextField(
                    controller: _stockMinimumController,
                    type: AppTextFieldType.currency,
                    labelText: 'Stok Minimum',
                    hintText: '0',
                    onChanged: (val) {
                      setState(() {
                        _stockMinimumController.text = val;
                        _hasChanges = true;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: AppButton(
              text: widget.isEditing ? 'Simpan' : 'Tambahkan',
              onTap: () {
                if (!_formKey.currentState!.validate()) return;

                Navigator.of(context).pop();

                if (widget.isEditing) {
                  context.pushReplacement(AppRoutes.bahanDetailPath);
                } else {
                  context.push(AppRoutes.bahanDetailPath);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
