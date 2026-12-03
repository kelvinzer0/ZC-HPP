import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/extensions/app_extensions.dart';
import '../../../../core/themes/app_sizes.dart';
import '../../../../data/models/purchase_model.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';


/// Purchase form
class PurchaseForm extends StatefulWidget {
  final PurchaseModel? purchase;
  final bool isEditing;

  const PurchaseForm({
    super.key,
    this.purchase,
    this.isEditing = false,
  });

  @override
  State<PurchaseForm> createState() => _PurchaseFormState();
}

class _PurchaseFormState extends State<PurchaseForm> {
  final _formKey = GlobalKey<FormState>();
  final _supplierController = TextEditingController();
  final _bahanController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitCostController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final purchase = widget.purchase;
    if (purchase != null) {
      _supplierController.text = purchase.supplierId;
      _bahanController.text = purchase.bahanId;
      _quantityController.text = purchase.quantity.toStringAsFixed(2);
      _unitCostController.text = purchase.unitCost.toStringAsFixed(2);
    }
  }

  @override
  void dispose() {
    _supplierController.dispose();
    _bahanController.dispose();
    _quantityController.dispose();
    _unitCostController.dispose();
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
            child: AppTextField(
              controller: _supplierController,
              labelText: 'Supplier',
              hintText: 'Contoh: PT. Maju Jaya',
              onChanged: (val) {
                setState(() {
                  _supplierController.text = val;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: AppTextField(
              controller: _bahanController,
              labelText: 'Bahan',
              hintText: 'Contoh: Cup',
              onChanged: (val) {
                setState(() {
                  _bahanController.text = val;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _quantityController,
                    type: AppTextFieldType.currency,
                    labelText: 'Jumlah',
                    hintText: '100',
                    onChanged: (val) {
                      setState(() {
                        _quantityController.text = val;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                Expanded(
                  child: AppTextField(
                    controller: _unitCostController,
                    type: AppTextFieldType.currency,
                    labelText: 'Harga Satuan',
                    hintText: '1000',
                    onChanged: (val) {
                      setState(() {
                        _unitCostController.text = val;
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
              text: widget.isEditing ? 'Simpan' : 'Simpan Pembelian',
              onTap: () {
                if (!_formKey.currentState!.validate()) return;

                Navigator.of(context).pop();

                if (widget.isEditing) {
                  context.pushReplacement(AppRoutes.purchaseDetailPath);
                } else {
                  context.push(AppRoutes.purchaseDetailPath);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
