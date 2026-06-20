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
import 'cooking_plan.dart' as _i2;
import 'greetings/greeting.dart' as _i3;
import 'grocery_item.dart' as _i4;
import 'meal.dart' as _i5;
import 'substitution.dart' as _i6;
import 'todo.dart' as _i7;
import 'package:app_client/src/protocol/cooking_plan.dart' as _i8;
import 'package:app_client/src/protocol/todo.dart' as _i9;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i10;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i11;
export 'cooking_plan.dart';
export 'greetings/greeting.dart';
export 'grocery_item.dart';
export 'meal.dart';
export 'substitution.dart';
export 'todo.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.CookingPlan) {
      return _i2.CookingPlan.fromJson(data) as T;
    }
    if (t == _i3.Greeting) {
      return _i3.Greeting.fromJson(data) as T;
    }
    if (t == _i4.GroceryItem) {
      return _i4.GroceryItem.fromJson(data) as T;
    }
    if (t == _i5.Meal) {
      return _i5.Meal.fromJson(data) as T;
    }
    if (t == _i6.Substitution) {
      return _i6.Substitution.fromJson(data) as T;
    }
    if (t == _i7.Todo) {
      return _i7.Todo.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.CookingPlan?>()) {
      return (data != null ? _i2.CookingPlan.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Greeting?>()) {
      return (data != null ? _i3.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.GroceryItem?>()) {
      return (data != null ? _i4.GroceryItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Meal?>()) {
      return (data != null ? _i5.Meal.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Substitution?>()) {
      return (data != null ? _i6.Substitution.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Todo?>()) {
      return (data != null ? _i7.Todo.fromJson(data) : null) as T;
    }
    if (t == List<_i4.GroceryItem>) {
      return (data as List).map((e) => deserialize<_i4.GroceryItem>(e)).toList()
          as T;
    }
    if (t == List<_i6.Substitution>) {
      return (data as List)
              .map((e) => deserialize<_i6.Substitution>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i8.CookingPlan>) {
      return (data as List).map((e) => deserialize<_i8.CookingPlan>(e)).toList()
          as T;
    }
    if (t == List<_i9.Todo>) {
      return (data as List).map((e) => deserialize<_i9.Todo>(e)).toList() as T;
    }
    try {
      return _i10.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i11.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.CookingPlan => 'CookingPlan',
      _i3.Greeting => 'Greeting',
      _i4.GroceryItem => 'GroceryItem',
      _i5.Meal => 'Meal',
      _i6.Substitution => 'Substitution',
      _i7.Todo => 'Todo',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('app.', '');
    }

    switch (data) {
      case _i2.CookingPlan():
        return 'CookingPlan';
      case _i3.Greeting():
        return 'Greeting';
      case _i4.GroceryItem():
        return 'GroceryItem';
      case _i5.Meal():
        return 'Meal';
      case _i6.Substitution():
        return 'Substitution';
      case _i7.Todo():
        return 'Todo';
    }
    className = _i10.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i11.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CookingPlan') {
      return deserialize<_i2.CookingPlan>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i3.Greeting>(data['data']);
    }
    if (dataClassName == 'GroceryItem') {
      return deserialize<_i4.GroceryItem>(data['data']);
    }
    if (dataClassName == 'Meal') {
      return deserialize<_i5.Meal>(data['data']);
    }
    if (dataClassName == 'Substitution') {
      return deserialize<_i6.Substitution>(data['data']);
    }
    if (dataClassName == 'Todo') {
      return deserialize<_i7.Todo>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i10.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i11.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i10.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i11.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
