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
import 'package:app_server/src/generated/protocol.dart' as _i2;

abstract class Meal
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  Meal._({
    required this.name,
    required this.type,
    required this.prepTime,
    required this.instructions,
    required this.ingredients,
  });

  factory Meal({
    required String name,
    required String type,
    required String prepTime,
    required List<String> instructions,
    required List<String> ingredients,
  }) = _MealImpl;

  factory Meal.fromJson(Map<String, dynamic> jsonSerialization) {
    return Meal(
      name: jsonSerialization['name'] as String,
      type: jsonSerialization['type'] as String,
      prepTime: jsonSerialization['prepTime'] as String,
      instructions: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['instructions'],
      ),
      ingredients: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['ingredients'],
      ),
    );
  }

  String name;

  String type;

  String prepTime;

  List<String> instructions;

  List<String> ingredients;

  /// Returns a shallow copy of this [Meal]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Meal copyWith({
    String? name,
    String? type,
    String? prepTime,
    List<String>? instructions,
    List<String>? ingredients,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Meal',
      'name': name,
      'type': type,
      'prepTime': prepTime,
      'instructions': instructions.toJson(),
      'ingredients': ingredients.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Meal',
      'name': name,
      'type': type,
      'prepTime': prepTime,
      'instructions': instructions.toJson(),
      'ingredients': ingredients.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _MealImpl extends Meal {
  _MealImpl({
    required String name,
    required String type,
    required String prepTime,
    required List<String> instructions,
    required List<String> ingredients,
  }) : super._(
         name: name,
         type: type,
         prepTime: prepTime,
         instructions: instructions,
         ingredients: ingredients,
       );

  /// Returns a shallow copy of this [Meal]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Meal copyWith({
    String? name,
    String? type,
    String? prepTime,
    List<String>? instructions,
    List<String>? ingredients,
  }) {
    return Meal(
      name: name ?? this.name,
      type: type ?? this.type,
      prepTime: prepTime ?? this.prepTime,
      instructions: instructions ?? this.instructions.map((e0) => e0).toList(),
      ingredients: ingredients ?? this.ingredients.map((e0) => e0).toList(),
    );
  }
}
