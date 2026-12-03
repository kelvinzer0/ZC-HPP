import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/extensions/app_extensions.dart';
import '../../../../core/themes/app_sizes.dart';
import '../../../../data/models/product_model.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';


/// Product form
class ProductForm extends StatefulWidget {
  final ProductModel? product;
  final bool isEditing;

  const ProductForm({
    super.key,
    this.product,
    this.isEditing = false,
  });

  @override
  State<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<ProductForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _sellingPriceController = TextEditingController();
  final _unitController = TextEditingController();
  final _descriptionController = TextEditingController();

  String category = 'makanan';
  String unit = 'pcs';

  @override
  void initState() {
    super.initState();

    final product = widget.product;
    if (product != null) {
      _nameController.text = product.name;
      _categoryController.text = product.category;
      _sellingPriceController.text = product.sellingPrice.toStringAsFixed(2);
      _unitController.text = product.unit;
      _descriptionController.text = product.description ?? '';
      category = product.category;
      unit = product.unit;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _sellingPriceController.dispose();
    _unitController.dispose();
    _descriptionController.dispose();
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
                    labelText: 'Nama Produk',
                    hintText: 'Contoh: Es Sachet',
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
                    controller: _sellingPriceController,
                    type: AppTextFieldType.currency,
                    labelText: 'Harga Jual',
                    hintText: '5000',
                    onChanged: (val) {
                      setState(() {
                        _sellingPriceController.text = val;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                SizedBox(
                  width: 120,
                  child: AppTextField(
                    controller: _unitController,
                    hintText: 'Satuan',
                    onChanged: (val) {
                      setState(() {
                        unit = val;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: AppTextField(
              controller: _descriptionController,
              hintText: 'Deskripsi (opsional)',
              minLines: 3,
              maxLines: 3,
              onChanged: (val) {
                setState(() {
                  _descriptionController.text = val;
                });
              },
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
                  context.pushReplacement(AppRoutes.productDetailPath);
                } else {
                  context.push(AppRoutes.productDetailPath);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
