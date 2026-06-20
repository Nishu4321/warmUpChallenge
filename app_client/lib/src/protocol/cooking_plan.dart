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
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'meal.dart' as _i2;
import 'grocery_item.dart' as _i3;
import 'substitution.dart' as _i4;
import 'package:app_client/src/protocol/protocol.dart' as _i5;

abstract class CookingPlan implements _i1.SerializableModel {
  CookingPlan._({
    this.id,
    required this.dayDescription,
    required this.budgetLimit,
    required this.estimatedTotalCost,
    required this.isBudgetFeasible,
    required this.budgetStatus,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.groceryList,
    required this.substitutions,
    required this.createdAt,
  });

  factory CookingPlan({
    int? id,
    required String dayDescription,
    required double budgetLimit,
    required double estimatedTotalCost,
    required bool isBudgetFeasible,
    required String budgetStatus,
    required _i2.Meal breakfast,
    required _i2.Meal lunch,
    required _i2.Meal dinner,
    required List<_i3.GroceryItem> groceryList,
    required List<_i4.Substitution> substitutions,
    required DateTime createdAt,
  }) = _CookingPlanImpl;

  factory CookingPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return CookingPlan(
      id: jsonSerialization['id'] as int?,
      dayDescription: jsonSerialization['dayDescription'] as String,
      budgetLimit: (jsonSerialization['budgetLimit'] as num).toDouble(),
      estimatedTotalCost: (jsonSerialization['estimatedTotalCost'] as num)
          .toDouble(),
      isBudgetFeasible: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['isBudgetFeasible'],
      ),
      budgetStatus: jsonSerialization['budgetStatus'] as String,
      breakfast: _i5.Protocol().deserialize<_i2.Meal>(
        jsonSerialization['breakfast'],
      ),
      lunch: _i5.Protocol().deserialize<_i2.Meal>(jsonSerialization['lunch']),
      dinner: _i5.Protocol().deserialize<_i2.Meal>(jsonSerialization['dinner']),
      groceryList: _i5.Protocol().deserialize<List<_i3.GroceryItem>>(
        jsonSerialization['groceryList'],
      ),
      substitutions: _i5.Protocol().deserialize<List<_i4.Substitution>>(
        jsonSerialization['substitutions'],
      ),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String dayDescription;

  double budgetLimit;

  double estimatedTotalCost;

  bool isBudgetFeasible;

  String budgetStatus;

  _i2.Meal breakfast;

  _i2.Meal lunch;

  _i2.Meal dinner;

  List<_i3.GroceryItem> groceryList;

  List<_i4.Substitution> substitutions;

  DateTime createdAt;

  /// Returns a shallow copy of this [CookingPlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CookingPlan copyWith({
    int? id,
    String? dayDescription,
    double? budgetLimit,
    double? estimatedTotalCost,
    bool? isBudgetFeasible,
    String? budgetStatus,
    _i2.Meal? breakfast,
    _i2.Meal? lunch,
    _i2.Meal? dinner,
    List<_i3.GroceryItem>? groceryList,
    List<_i4.Substitution>? substitutions,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CookingPlan',
      if (id != null) 'id': id,
      'dayDescription': dayDescription,
      'budgetLimit': budgetLimit,
      'estimatedTotalCost': estimatedTotalCost,
      'isBudgetFeasible': isBudgetFeasible,
      'budgetStatus': budgetStatus,
      'breakfast': breakfast.toJson(),
      'lunch': lunch.toJson(),
      'dinner': dinner.toJson(),
      'groceryList': groceryList.toJson(valueToJson: (v) => v.toJson()),
      'substitutions': substitutions.toJson(valueToJson: (v) => v.toJson()),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CookingPlanImpl extends CookingPlan {
  _CookingPlanImpl({
    int? id,
    required String dayDescription,
    required double budgetLimit,
    required double estimatedTotalCost,
    required bool isBudgetFeasible,
    required String budgetStatus,
    required _i2.Meal breakfast,
    required _i2.Meal lunch,
    required _i2.Meal dinner,
    required List<_i3.GroceryItem> groceryList,
    required List<_i4.Substitution> substitutions,
    required DateTime createdAt,
  }) : super._(
         id: id,
         dayDescription: dayDescription,
         budgetLimit: budgetLimit,
         estimatedTotalCost: estimatedTotalCost,
         isBudgetFeasible: isBudgetFeasible,
         budgetStatus: budgetStatus,
         breakfast: breakfast,
         lunch: lunch,
         dinner: dinner,
         groceryList: groceryList,
         substitutions: substitutions,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CookingPlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CookingPlan copyWith({
    Object? id = _Undefined,
    String? dayDescription,
    double? budgetLimit,
    double? estimatedTotalCost,
    bool? isBudgetFeasible,
    String? budgetStatus,
    _i2.Meal? breakfast,
    _i2.Meal? lunch,
    _i2.Meal? dinner,
    List<_i3.GroceryItem>? groceryList,
    List<_i4.Substitution>? substitutions,
    DateTime? createdAt,
  }) {
    return CookingPlan(
      id: id is int? ? id : this.id,
      dayDescription: dayDescription ?? this.dayDescription,
      budgetLimit: budgetLimit ?? this.budgetLimit,
      estimatedTotalCost: estimatedTotalCost ?? this.estimatedTotalCost,
      isBudgetFeasible: isBudgetFeasible ?? this.isBudgetFeasible,
      budgetStatus: budgetStatus ?? this.budgetStatus,
      breakfast: breakfast ?? this.breakfast.copyWith(),
      lunch: lunch ?? this.lunch.copyWith(),
      dinner: dinner ?? this.dinner.copyWith(),
      groceryList:
          groceryList ?? this.groceryList.map((e0) => e0.copyWith()).toList(),
      substitutions:
          substitutions ??
          this.substitutions.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
