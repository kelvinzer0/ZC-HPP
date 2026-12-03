import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/extensions/app_extensions.dart';
import '../../../../core/themes/app_sizes.dart';
import '../../../../data/models/supplier_model.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';


/// Supplier form
class SupplierForm extends StatefulWidget {
  final SupplierModel? supplier;
  final bool isEditing;

  const SupplierForm({
    super.key,
    this.supplier,
    this.isEditing = false,
  });

  @override
  State<SupplierForm> createState() => _SupplierFormState();
}

class _SupplierFormState extends State<SupplierForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final supplier = widget.supplier;
    if (supplier != null) {
      _nameController.text = supplier.name;
      _contactController.text = supplier.contact ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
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
              controller: _nameController,
              labelText: 'Nama Supplier',
              hintText: 'Contoh: PT. Maju Jaya',
              onChanged: (val) {
                setState(() {
                  _nameController.text = val;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: AppTextField(
              controller: _contactController,
              labelText: 'Kontak',
              hintText: 'Contoh: 0812-3456-7890',
              onChanged: (val) {
                setState(() {
                  _contactController.text = val;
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
                  context.pushReplacement(AppRoutes.supplierDetailPath);
                } else {
                  context.push(AppRoutes.supplierDetailPath);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
