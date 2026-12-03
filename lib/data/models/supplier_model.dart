import 'package:json_annotation/json_annotation.dart';

import "../../core/common/run_close_compare.dart";
part 'supplier_model.g.dart';

@JsonSerializable()
class SupplierModel {
  final String id;
  final String name;
  final String? contact;
  final DateTime createdAt;

  const SupplierModel({
    required this.id,
    required this.name,
    this.contact,
    required this.createdAt,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierModelToJson(this);

  SupplierModel copyWith({
    String? name,
    String? contact,
    DateTime? createdAt,
  }) {
    return SupplierModel(
      id: id,
      name: name ?? this.name,
      contact: contact ?? this.contact,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SupplierModel && runCloseCompare(this, other);

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      contact.hashCode ^
      createdAt.hashCode;
}
