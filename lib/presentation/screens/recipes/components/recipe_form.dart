import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/extensions/app_extensions.dart';
import '../../../../core/themes/app_sizes.dart';
import '../../../../data/models/recipe_model.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';


/// Recipe (BOM) form
class RecipeForm extends StatefulWidget {
  final Recipe? recipe;
  final bool isEditing;

  const RecipeForm({
    super.key,
    this.recipe,
    this.isEditing = false,
  });

  @override
  State<RecipeForm> createState() => _RecipeFormState();
}

class _RecipeFormState extends State<RecipeForm> {
  final _formKey = GlobalKey<FormState>();
  final _productIdController = TextEditingController();
  final _productNameController = TextEditingController();
  final _versionController = TextEditingController();

  final List<RecipeMaterial> _materials = [];
  final List<TextEditingController> _materialNameControllers = [];
  final List<TextEditingController> _materialQtyControllers = [];
  final List<TextEditingController> _materialUnitControllers = [];
  final List<TextEditingController> _materialTypeControllers = [];

  @override
  void initState() {
    super.initState();

    final recipe = widget.recipe;
    if (recipe != null) {
      _productIdController.text = recipe.productId;
      _productNameController.text = recipe.productId;
      _versionController.text = recipe.version.toString();

      for (final material in recipe.materials) {
        _materials.add(material);
        _materialNameControllers.add(TextEditingController(text: material.materialId));
        _materialQtyControllers.add(TextEditingController(text: material.quantity.toStringAsFixed(2)));
        _materialUnitControllers.add(TextEditingController(text: material.unit));
        _materialTypeControllers.add(TextEditingController(text: material.type));
      }

    }
  }

  @override
  void dispose() {
    _productIdController.dispose();
    _productNameController.dispose();
    _versionController.dispose();

    for (final controller in _materialNameControllers) {
      controller.dispose();
    }
    for (final controller in _materialQtyControllers) {
      controller.dispose();
    }
    for (final controller in _materialUnitControllers) {
      controller.dispose();
    }
    for (final controller in _materialTypeControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  void _addMaterial() {
    _materialNameControllers.add(TextEditingController());
    _materialQtyControllers.add(TextEditingController(text: '0'));
    _materialUnitControllers.add(TextEditingController(text: 'pcs'));
    _materialTypeControllers.add(TextEditingController(text: 'absolut'));
    setState(() {
    });
  }

  void _removeMaterial(int index) {
    _materialNameControllers[index].dispose();
    _materialQtyControllers[index].dispose();
    _materialUnitControllers[index].dispose();
    _materialTypeControllers[index].dispose();

    _materials.removeAt(index);
    _materialNameControllers.removeAt(index);
    _materialQtyControllers.removeAt(index);
    _materialUnitControllers.removeAt(index);
    _materialTypeControllers.removeAt(index);

    setState(() {
    });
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
                    controller: _productIdController,
                    labelText: 'Nama Produk',
                    hintText: 'Contoh: Es Sachet',
                    onChanged: (val) {
                      setState(() {
                        _productIdController.text = val;
                        _productNameController.text = val;
                      });
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.padding),
                SizedBox(
                  width: 100,
                  child: AppTextField(
                    controller: _versionController,
                    type: AppTextFieldType.currency,
                    hintText: '1',
                    onChanged: (val) {
                      setState(() {
                        _versionController.text = val;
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
              controller: _productNameController,
              hintText: 'Nama Bahan',
              labelText: 'Tambah Bahan',
              prefixWidget: Icon(
                Icons.add,
                color: Theme.of(context).colorScheme.primary,
              ),
              suffixWidget: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: _addMaterial,
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.padding / 2),
                  child: Text(
                    'Tambah',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ),
              ),
              onChanged: (_) {},
            ),
          ),
          const SizedBox(height: AppSizes.padding),
          Column(
            children: [
              for (int i = 0; i < _materialNameControllers.length; i++)
                Card(
                  margin: const EdgeInsets.only(bottom: AppSizes.padding),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppTextField(
                                controller: _materialNameControllers[i],
                                labelText: 'Nama Bahan',
                                hintText: 'Contoh: Cup',
                                onChanged: (val) {
                                  setState(() {
                                    _materialNameControllers[i].text = val;
                                    final old = _materials[i];
                                    _materials[i] = RecipeMaterial(
                                      id: old.id,
                                      recipeId: old.recipeId,
                                      materialId: val,
                                      quantity: old.quantity,
                                      unit: old.unit,
                                      type: old.type,
                                      createdAt: old.createdAt,
                                    );
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: AppSizes.padding),
                            SizedBox(
                              width: 90,
                              child: AppTextField(
                                controller: _materialQtyControllers[i],
                                type: AppTextFieldType.currency,
                                labelText: 'Jumlah',
                                hintText: '1',
                                onChanged: (val) {
                                  setState(() {
                                    _materialQtyControllers[i].text = val;
                                    final old = _materials[i];
                                    _materials[i] = RecipeMaterial(
                                      id: old.id,
                                      recipeId: old.recipeId,
                                      materialId: old.materialId,
                                      quantity: double.tryParse(val) ?? 0,
                                      unit: old.unit,
                                      type: old.type,
                                      createdAt: old.createdAt,
                                    );
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: AppSizes.padding),
                            SizedBox(
                              width: 90,
                              child: AppTextField(
                                controller: _materialUnitControllers[i],
                                hintText: 'Satuan',
                                onChanged: (val) {
                                  setState(() {
                                    _materialUnitControllers[i].text = val;
                                    final old = _materials[i];
                                    _materials[i] = RecipeMaterial(
                                      id: old.id,
                                      recipeId: old.recipeId,
                                      materialId: old.materialId,
                                      quantity: old.quantity,
                                      unit: val,
                                      type: old.type,
                                      createdAt: old.createdAt,
                                    );
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: AppSizes.padding),
                            SizedBox(
                              width: 110,
                              child: AppTextField(
                                controller: _materialTypeControllers[i],
                                hintText: 'Tipe',
                                onChanged: (val) {
                                  setState(() {
                                    _materialTypeControllers[i].text = val;
                                    final old = _materials[i];
                                    _materials[i] = RecipeMaterial(
                                      id: old.id,
                                      recipeId: old.recipeId,
                                      materialId: old.materialId,
                                      quantity: old.quantity,
                                      unit: old.unit,
                                      type: val,
                                      createdAt: old.createdAt,
                                    );
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: AppSizes.padding),
                            InkWell(
                              borderRadius: BorderRadius.circular(100),
                              onTap: () => _removeMaterial(i),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSizes.padding / 2),
                                child: Text(
                                  'Hapus',
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context).colorScheme.error,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: AppButton(
              text: widget.isEditing ? 'Simpan' : 'Simpan Resep',
              onTap: () {
                if (!_formKey.currentState!.validate()) return;

                Navigator.of(context).pop();

                if (widget.isEditing) {
                  context.pushReplacement(AppRoutes.recipeDetailPath);
                } else {
                  context.push(AppRoutes.recipeDetailPath);
                }
              },
            ),
          ),
        ],   // close Column's children
      ),   // close Column at line 182
    ],   // close outer children
  ),   // close outer Column at line 116
);   // close Form at line 114
  }
}
