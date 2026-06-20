/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class GroceryItem
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  GroceryItem._({
    required this.name,
    required this.estimatedCost,
    required this.isBought,
  });

  factory GroceryItem({
    required String name,
    required double estimatedCost,
    required bool isBought,
  }) = _GroceryItemImpl;

  factory GroceryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroceryItem(
      name: jsonSerialization['name'] as String,
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      isBought: _i1.BoolJsonExtension.fromJson(jsonSerialization['isBought']),
    );
  }

  String name;

  double estimatedCost;

  bool isBought;

  /// Returns a shallow copy of this [GroceryItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GroceryItem copyWith({
    String? name,
    double? estimatedCost,
    bool? isBought,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroceryItem',
      'name': name,
      'estimatedCost': estimatedCost,
      'isBought': isBought,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroceryItem',
      'name': name,
      'estimatedCost': estimatedCost,
      'isBought': isBought,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _GroceryItemImpl extends GroceryItem {
  _GroceryItemImpl({
    required String name,
    required double estimatedCost,
    required bool isBought,
  }) : super._(
         name: name,
         estimatedCost: estimatedCost,
         isBought: isBought,
       );

  /// Returns a shallow copy of this [GroceryItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GroceryItem copyWith({
    String? name,
    double? estimatedCost,
    bool? isBought,
  }) {
    return GroceryItem(
      name: name ?? this.name,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      isBought: isBought ?? this.isBought,
    );
  }
}
