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
import 'meal.dart' as _i2;
import 'grocery_item.dart' as _i3;
import 'substitution.dart' as _i4;
import 'package:app_server/src/generated/protocol.dart' as _i5;

abstract class CookingPlan
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = CookingPlanTable();

  static const db = CookingPlanRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CookingPlan',
      if (id != null) 'id': id,
      'dayDescription': dayDescription,
      'budgetLimit': budgetLimit,
      'estimatedTotalCost': estimatedTotalCost,
      'isBudgetFeasible': isBudgetFeasible,
      'budgetStatus': budgetStatus,
      'breakfast': breakfast.toJsonForProtocol(),
      'lunch': lunch.toJsonForProtocol(),
      'dinner': dinner.toJsonForProtocol(),
      'groceryList': groceryList.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'substitutions': substitutions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'createdAt': createdAt.toJson(),
    };
  }

  static CookingPlanInclude include() {
    return CookingPlanInclude._();
  }

  static CookingPlanIncludeList includeList({
    _i1.WhereExpressionBuilder<CookingPlanTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CookingPlanTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CookingPlanTable>? orderByList,
    CookingPlanInclude? include,
  }) {
    return CookingPlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CookingPlan.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CookingPlan.t),
      include: include,
    );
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

class CookingPlanUpdateTable extends _i1.UpdateTable<CookingPlanTable> {
  CookingPlanUpdateTable(super.table);

  _i1.ColumnValue<String, String> dayDescription(String value) =>
      _i1.ColumnValue(
        table.dayDescription,
        value,
      );

  _i1.ColumnValue<double, double> budgetLimit(double value) => _i1.ColumnValue(
    table.budgetLimit,
    value,
  );

  _i1.ColumnValue<double, double> estimatedTotalCost(double value) =>
      _i1.ColumnValue(
        table.estimatedTotalCost,
        value,
      );

  _i1.ColumnValue<bool, bool> isBudgetFeasible(bool value) => _i1.ColumnValue(
    table.isBudgetFeasible,
    value,
  );

  _i1.ColumnValue<String, String> budgetStatus(String value) => _i1.ColumnValue(
    table.budgetStatus,
    value,
  );

  _i1.ColumnValue<_i2.Meal, _i2.Meal> breakfast(_i2.Meal value) =>
      _i1.ColumnValue(
        table.breakfast,
        value,
      );

  _i1.ColumnValue<_i2.Meal, _i2.Meal> lunch(_i2.Meal value) => _i1.ColumnValue(
    table.lunch,
    value,
  );

  _i1.ColumnValue<_i2.Meal, _i2.Meal> dinner(_i2.Meal value) => _i1.ColumnValue(
    table.dinner,
    value,
  );

  _i1.ColumnValue<List<_i3.GroceryItem>, List<_i3.GroceryItem>> groceryList(
    List<_i3.GroceryItem> value,
  ) => _i1.ColumnValue(
    table.groceryList,
    value,
  );

  _i1.ColumnValue<List<_i4.Substitution>, List<_i4.Substitution>> substitutions(
    List<_i4.Substitution> value,
  ) => _i1.ColumnValue(
    table.substitutions,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class CookingPlanTable extends _i1.Table<int?> {
  CookingPlanTable({super.tableRelation}) : super(tableName: 'cooking_plan') {
    updateTable = CookingPlanUpdateTable(this);
    dayDescription = _i1.ColumnString(
      'dayDescription',
      this,
    );
    budgetLimit = _i1.ColumnDouble(
      'budgetLimit',
      this,
    );
    estimatedTotalCost = _i1.ColumnDouble(
      'estimatedTotalCost',
      this,
    );
    isBudgetFeasible = _i1.ColumnBool(
      'isBudgetFeasible',
      this,
    );
    budgetStatus = _i1.ColumnString(
      'budgetStatus',
      this,
    );
    breakfast = _i1.ColumnSerializable<_i2.Meal>(
      'breakfast',
      this,
    );
    lunch = _i1.ColumnSerializable<_i2.Meal>(
      'lunch',
      this,
    );
    dinner = _i1.ColumnSerializable<_i2.Meal>(
      'dinner',
      this,
    );
    groceryList = _i1.ColumnSerializable<List<_i3.GroceryItem>>(
      'groceryList',
      this,
    );
    substitutions = _i1.ColumnSerializable<List<_i4.Substitution>>(
      'substitutions',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CookingPlanUpdateTable updateTable;

  late final _i1.ColumnString dayDescription;

  late final _i1.ColumnDouble budgetLimit;

  late final _i1.ColumnDouble estimatedTotalCost;

  late final _i1.ColumnBool isBudgetFeasible;

  late final _i1.ColumnString budgetStatus;

  late final _i1.ColumnSerializable<_i2.Meal> breakfast;

  late final _i1.ColumnSerializable<_i2.Meal> lunch;

  late final _i1.ColumnSerializable<_i2.Meal> dinner;

  late final _i1.ColumnSerializable<List<_i3.GroceryItem>> groceryList;

  late final _i1.ColumnSerializable<List<_i4.Substitution>> substitutions;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    dayDescription,
    budgetLimit,
    estimatedTotalCost,
    isBudgetFeasible,
    budgetStatus,
    breakfast,
    lunch,
    dinner,
    groceryList,
    substitutions,
    createdAt,
  ];
}

class CookingPlanInclude extends _i1.IncludeObject {
  CookingPlanInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CookingPlan.t;
}

class CookingPlanIncludeList extends _i1.IncludeList {
  CookingPlanIncludeList._({
    _i1.WhereExpressionBuilder<CookingPlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CookingPlan.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CookingPlan.t;
}

class CookingPlanRepository {
  const CookingPlanRepository._();

  /// Returns a list of [CookingPlan]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CookingPlan>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CookingPlanTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CookingPlanTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CookingPlanTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CookingPlan>(
      where: where?.call(CookingPlan.t),
      orderBy: orderBy?.call(CookingPlan.t),
      orderByList: orderByList?.call(CookingPlan.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CookingPlan] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CookingPlan?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CookingPlanTable>? where,
    int? offset,
    _i1.OrderByBuilder<CookingPlanTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CookingPlanTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CookingPlan>(
      where: where?.call(CookingPlan.t),
      orderBy: orderBy?.call(CookingPlan.t),
      orderByList: orderByList?.call(CookingPlan.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CookingPlan] by its [id] or null if no such row exists.
  Future<CookingPlan?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CookingPlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CookingPlan]s in the list and returns the inserted rows.
  ///
  /// The returned [CookingPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<CookingPlan>> insert(
    _i1.DatabaseSession session,
    List<CookingPlan> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<CookingPlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [CookingPlan] and returns the inserted row.
  ///
  /// The returned [CookingPlan] will have its `id` field set.
  Future<CookingPlan> insertRow(
    _i1.DatabaseSession session,
    CookingPlan row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CookingPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CookingPlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CookingPlan>> update(
    _i1.DatabaseSession session,
    List<CookingPlan> rows, {
    _i1.ColumnSelections<CookingPlanTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CookingPlan>(
      rows,
      columns: columns?.call(CookingPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CookingPlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CookingPlan> updateRow(
    _i1.DatabaseSession session,
    CookingPlan row, {
    _i1.ColumnSelections<CookingPlanTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CookingPlan>(
      row,
      columns: columns?.call(CookingPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CookingPlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CookingPlan?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CookingPlanUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CookingPlan>(
      id,
      columnValues: columnValues(CookingPlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CookingPlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CookingPlan>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CookingPlanUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CookingPlanTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CookingPlanTable>? orderBy,
    _i1.OrderByListBuilder<CookingPlanTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CookingPlan>(
      columnValues: columnValues(CookingPlan.t.updateTable),
      where: where(CookingPlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CookingPlan.t),
      orderByList: orderByList?.call(CookingPlan.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CookingPlan]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CookingPlan>> delete(
    _i1.DatabaseSession session,
    List<CookingPlan> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CookingPlan>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CookingPlan].
  Future<CookingPlan> deleteRow(
    _i1.DatabaseSession session,
    CookingPlan row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CookingPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CookingPlan>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CookingPlanTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CookingPlan>(
      where: where(CookingPlan.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CookingPlanTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CookingPlan>(
      where: where?.call(CookingPlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CookingPlan] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CookingPlanTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CookingPlan>(
      where: where(CookingPlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
