part of 'package:zc_hpp/data/models/supplier_model.dart';

// GENERATED CODE — DO NOT EDIT


SupplierModel _$SupplierModelFromJson(Map<String, dynamic> json) => SupplierModel(
      id: json['id'] as String,
      name: json['name'] as String,
      contact: json['contact'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SupplierModelToJson(SupplierModel instance) => {
      'id': instance.id,
      'name': instance.name,
      'contact': instance.contact,
      'created_at': instance.createdAt.toIso8601String(),
    };
