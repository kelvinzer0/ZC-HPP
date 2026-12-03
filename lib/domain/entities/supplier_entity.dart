import 'package:equatable/equatable.dart';

import '../../data/models/supplier_model.dart';

/// Business entity for supplier
class SupplierEntity extends Equatable {
  final String id;
  final String name;
  final String? contact;
  final DateTime createdAt;

  const SupplierEntity({
    required this.id,
    required this.name,
    this.contact,
    required this.createdAt,
  });

  factory SupplierEntity.fromModel(SupplierModel model) {
    return SupplierEntity(
      id: model.id,
      name: model.name,
      contact: model.contact,
      createdAt: model.createdAt,
    );
  }

  SupplierModel toModel() {
    return SupplierModel(
      id: id,
      name: name,
      contact: contact,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [id, name, contact, createdAt];
}
