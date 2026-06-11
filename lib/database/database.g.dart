// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $NutritionalPlanTableTable extends NutritionalPlanTable
    with TableInfo<$NutritionalPlanTableTable, NutritionalPlanTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionalPlanTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyKcalMeta = const VerificationMeta(
    'dailyKcal',
  );
  @override
  late final GeneratedColumn<int> dailyKcal = GeneratedColumn<int>(
    'daily_kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, description, dailyKcal];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutritional_plan_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<NutritionalPlanTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('daily_kcal')) {
      context.handle(
        _dailyKcalMeta,
        dailyKcal.isAcceptableOrUnknown(data['daily_kcal']!, _dailyKcalMeta),
      );
    } else if (isInserting) {
      context.missing(_dailyKcalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NutritionalPlanTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionalPlanTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      dailyKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_kcal'],
      )!,
    );
  }

  @override
  $NutritionalPlanTableTable createAlias(String alias) {
    return $NutritionalPlanTableTable(attachedDatabase, alias);
  }
}

class NutritionalPlanTableData extends DataClass
    implements Insertable<NutritionalPlanTableData> {
  final String id;
  final String description;
  final int dailyKcal;
  const NutritionalPlanTableData({
    required this.id,
    required this.description,
    required this.dailyKcal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['description'] = Variable<String>(description);
    map['daily_kcal'] = Variable<int>(dailyKcal);
    return map;
  }

  NutritionalPlanTableCompanion toCompanion(bool nullToAbsent) {
    return NutritionalPlanTableCompanion(
      id: Value(id),
      description: Value(description),
      dailyKcal: Value(dailyKcal),
    );
  }

  factory NutritionalPlanTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionalPlanTableData(
      id: serializer.fromJson<String>(json['id']),
      description: serializer.fromJson<String>(json['description']),
      dailyKcal: serializer.fromJson<int>(json['dailyKcal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'description': serializer.toJson<String>(description),
      'dailyKcal': serializer.toJson<int>(dailyKcal),
    };
  }

  NutritionalPlanTableData copyWith({
    String? id,
    String? description,
    int? dailyKcal,
  }) => NutritionalPlanTableData(
    id: id ?? this.id,
    description: description ?? this.description,
    dailyKcal: dailyKcal ?? this.dailyKcal,
  );
  NutritionalPlanTableData copyWithCompanion(
    NutritionalPlanTableCompanion data,
  ) {
    return NutritionalPlanTableData(
      id: data.id.present ? data.id.value : this.id,
      description: data.description.present
          ? data.description.value
          : this.description,
      dailyKcal: data.dailyKcal.present ? data.dailyKcal.value : this.dailyKcal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionalPlanTableData(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('dailyKcal: $dailyKcal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, description, dailyKcal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionalPlanTableData &&
          other.id == this.id &&
          other.description == this.description &&
          other.dailyKcal == this.dailyKcal);
}

class NutritionalPlanTableCompanion
    extends UpdateCompanion<NutritionalPlanTableData> {
  final Value<String> id;
  final Value<String> description;
  final Value<int> dailyKcal;
  final Value<int> rowid;
  const NutritionalPlanTableCompanion({
    this.id = const Value.absent(),
    this.description = const Value.absent(),
    this.dailyKcal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NutritionalPlanTableCompanion.insert({
    required String id,
    required String description,
    required int dailyKcal,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       description = Value(description),
       dailyKcal = Value(dailyKcal);
  static Insertable<NutritionalPlanTableData> custom({
    Expression<String>? id,
    Expression<String>? description,
    Expression<int>? dailyKcal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (description != null) 'description': description,
      if (dailyKcal != null) 'daily_kcal': dailyKcal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NutritionalPlanTableCompanion copyWith({
    Value<String>? id,
    Value<String>? description,
    Value<int>? dailyKcal,
    Value<int>? rowid,
  }) {
    return NutritionalPlanTableCompanion(
      id: id ?? this.id,
      description: description ?? this.description,
      dailyKcal: dailyKcal ?? this.dailyKcal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (dailyKcal.present) {
      map['daily_kcal'] = Variable<int>(dailyKcal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionalPlanTableCompanion(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('dailyKcal: $dailyKcal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IngredientTableTable extends IngredientTable
    with TableInfo<$IngredientTableTable, IngredientTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _energyMeta = const VerificationMeta('energy');
  @override
  late final GeneratedColumn<int> energy = GeneratedColumn<int>(
    'energy',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, energy];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredient_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<IngredientTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('energy')) {
      context.handle(
        _energyMeta,
        energy.isAcceptableOrUnknown(data['energy']!, _energyMeta),
      );
    } else if (isInserting) {
      context.missing(_energyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IngredientTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngredientTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      energy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy'],
      )!,
    );
  }

  @override
  $IngredientTableTable createAlias(String alias) {
    return $IngredientTableTable(attachedDatabase, alias);
  }
}

class IngredientTableData extends DataClass
    implements Insertable<IngredientTableData> {
  final int id;
  final String name;
  final int energy;
  const IngredientTableData({
    required this.id,
    required this.name,
    required this.energy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['energy'] = Variable<int>(energy);
    return map;
  }

  IngredientTableCompanion toCompanion(bool nullToAbsent) {
    return IngredientTableCompanion(
      id: Value(id),
      name: Value(name),
      energy: Value(energy),
    );
  }

  factory IngredientTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngredientTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      energy: serializer.fromJson<int>(json['energy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'energy': serializer.toJson<int>(energy),
    };
  }

  IngredientTableData copyWith({int? id, String? name, int? energy}) =>
      IngredientTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        energy: energy ?? this.energy,
      );
  IngredientTableData copyWithCompanion(IngredientTableCompanion data) {
    return IngredientTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      energy: data.energy.present ? data.energy.value : this.energy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngredientTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('energy: $energy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, energy);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngredientTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.energy == this.energy);
}

class IngredientTableCompanion extends UpdateCompanion<IngredientTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> energy;
  const IngredientTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.energy = const Value.absent(),
  });
  IngredientTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int energy,
  }) : name = Value(name),
       energy = Value(energy);
  static Insertable<IngredientTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? energy,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (energy != null) 'energy': energy,
    });
  }

  IngredientTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? energy,
  }) {
    return IngredientTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      energy: energy ?? this.energy,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (energy.present) {
      map['energy'] = Variable<int>(energy.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('energy: $energy')
          ..write(')'))
        .toString();
  }
}

class $MealTableTable extends MealTable
    with TableInfo<$MealTableTable, MealTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'REFERENCES nutritional_plan_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, planId, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $MealTableTable createAlias(String alias) {
    return $MealTableTable(attachedDatabase, alias);
  }
}

class MealTableData extends DataClass implements Insertable<MealTableData> {
  final String id;
  final String planId;
  final String name;
  const MealTableData({
    required this.id,
    required this.planId,
    required this.name,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['name'] = Variable<String>(name);
    return map;
  }

  MealTableCompanion toCompanion(bool nullToAbsent) {
    return MealTableCompanion(
      id: Value(id),
      planId: Value(planId),
      name: Value(name),
    );
  }

  factory MealTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealTableData(
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'name': serializer.toJson<String>(name),
    };
  }

  MealTableData copyWith({String? id, String? planId, String? name}) =>
      MealTableData(
        id: id ?? this.id,
        planId: planId ?? this.planId,
        name: name ?? this.name,
      );
  MealTableData copyWithCompanion(MealTableCompanion data) {
    return MealTableData(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealTableData(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, planId, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealTableData &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.name == this.name);
}

class MealTableCompanion extends UpdateCompanion<MealTableData> {
  final Value<String> id;
  final Value<String> planId;
  final Value<String> name;
  final Value<int> rowid;
  const MealTableCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealTableCompanion.insert({
    required String id,
    required String planId,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       name = Value(name);
  static Insertable<MealTableData> custom({
    Expression<String>? id,
    Expression<String>? planId,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealTableCompanion copyWith({
    Value<String>? id,
    Value<String>? planId,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return MealTableCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealTableCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealItemTableTable extends MealItemTable
    with TableInfo<$MealItemTableTable, MealItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES meal_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _ingredientIdMeta = const VerificationMeta(
    'ingredientId',
  );
  @override
  late final GeneratedColumn<int> ingredientId = GeneratedColumn<int>(
    'ingredient_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES ingredient_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, mealId, ingredientId, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('ingredient_id')) {
      context.handle(
        _ingredientIdMeta,
        ingredientId.isAcceptableOrUnknown(
          data['ingredient_id']!,
          _ingredientIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ingredientIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
      ingredientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ingredient_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
    );
  }

  @override
  $MealItemTableTable createAlias(String alias) {
    return $MealItemTableTable(attachedDatabase, alias);
  }
}

class MealItemTableData extends DataClass
    implements Insertable<MealItemTableData> {
  final String id;
  final String mealId;
  final int ingredientId;
  final double amount;
  const MealItemTableData({
    required this.id,
    required this.mealId,
    required this.ingredientId,
    required this.amount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_id'] = Variable<String>(mealId);
    map['ingredient_id'] = Variable<int>(ingredientId);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  MealItemTableCompanion toCompanion(bool nullToAbsent) {
    return MealItemTableCompanion(
      id: Value(id),
      mealId: Value(mealId),
      ingredientId: Value(ingredientId),
      amount: Value(amount),
    );
  }

  factory MealItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealItemTableData(
      id: serializer.fromJson<String>(json['id']),
      mealId: serializer.fromJson<String>(json['mealId']),
      ingredientId: serializer.fromJson<int>(json['ingredientId']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealId': serializer.toJson<String>(mealId),
      'ingredientId': serializer.toJson<int>(ingredientId),
      'amount': serializer.toJson<double>(amount),
    };
  }

  MealItemTableData copyWith({
    String? id,
    String? mealId,
    int? ingredientId,
    double? amount,
  }) => MealItemTableData(
    id: id ?? this.id,
    mealId: mealId ?? this.mealId,
    ingredientId: ingredientId ?? this.ingredientId,
    amount: amount ?? this.amount,
  );
  MealItemTableData copyWithCompanion(MealItemTableCompanion data) {
    return MealItemTableData(
      id: data.id.present ? data.id.value : this.id,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      ingredientId: data.ingredientId.present
          ? data.ingredientId.value
          : this.ingredientId,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealItemTableData(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, mealId, ingredientId, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealItemTableData &&
          other.id == this.id &&
          other.mealId == this.mealId &&
          other.ingredientId == this.ingredientId &&
          other.amount == this.amount);
}

class MealItemTableCompanion extends UpdateCompanion<MealItemTableData> {
  final Value<String> id;
  final Value<String> mealId;
  final Value<int> ingredientId;
  final Value<double> amount;
  final Value<int> rowid;
  const MealItemTableCompanion({
    this.id = const Value.absent(),
    this.mealId = const Value.absent(),
    this.ingredientId = const Value.absent(),
    this.amount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealItemTableCompanion.insert({
    required String id,
    required String mealId,
    required int ingredientId,
    required double amount,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mealId = Value(mealId),
       ingredientId = Value(ingredientId),
       amount = Value(amount);
  static Insertable<MealItemTableData> custom({
    Expression<String>? id,
    Expression<String>? mealId,
    Expression<int>? ingredientId,
    Expression<double>? amount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealId != null) 'meal_id': mealId,
      if (ingredientId != null) 'ingredient_id': ingredientId,
      if (amount != null) 'amount': amount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealItemTableCompanion copyWith({
    Value<String>? id,
    Value<String>? mealId,
    Value<int>? ingredientId,
    Value<double>? amount,
    Value<int>? rowid,
  }) {
    return MealItemTableCompanion(
      id: id ?? this.id,
      mealId: mealId ?? this.mealId,
      ingredientId: ingredientId ?? this.ingredientId,
      amount: amount ?? this.amount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (ingredientId.present) {
      map['ingredient_id'] = Variable<int>(ingredientId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealItemTableCompanion(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('amount: $amount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LogItemTableTable extends LogItemTable
    with TableInfo<$LogItemTableTable, LogItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 36,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES meal_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, mealId, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
    );
  }

  @override
  $LogItemTableTable createAlias(String alias) {
    return $LogItemTableTable(attachedDatabase, alias);
  }
}

class LogItemTableData extends DataClass
    implements Insertable<LogItemTableData> {
  final String id;
  final String mealId;
  final double amount;
  const LogItemTableData({
    required this.id,
    required this.mealId,
    required this.amount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_id'] = Variable<String>(mealId);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  LogItemTableCompanion toCompanion(bool nullToAbsent) {
    return LogItemTableCompanion(
      id: Value(id),
      mealId: Value(mealId),
      amount: Value(amount),
    );
  }

  factory LogItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogItemTableData(
      id: serializer.fromJson<String>(json['id']),
      mealId: serializer.fromJson<String>(json['mealId']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealId': serializer.toJson<String>(mealId),
      'amount': serializer.toJson<double>(amount),
    };
  }

  LogItemTableData copyWith({String? id, String? mealId, double? amount}) =>
      LogItemTableData(
        id: id ?? this.id,
        mealId: mealId ?? this.mealId,
        amount: amount ?? this.amount,
      );
  LogItemTableData copyWithCompanion(LogItemTableCompanion data) {
    return LogItemTableData(
      id: data.id.present ? data.id.value : this.id,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogItemTableData(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, mealId, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogItemTableData &&
          other.id == this.id &&
          other.mealId == this.mealId &&
          other.amount == this.amount);
}

class LogItemTableCompanion extends UpdateCompanion<LogItemTableData> {
  final Value<String> id;
  final Value<String> mealId;
  final Value<double> amount;
  final Value<int> rowid;
  const LogItemTableCompanion({
    this.id = const Value.absent(),
    this.mealId = const Value.absent(),
    this.amount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LogItemTableCompanion.insert({
    required String id,
    required String mealId,
    required double amount,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mealId = Value(mealId),
       amount = Value(amount);
  static Insertable<LogItemTableData> custom({
    Expression<String>? id,
    Expression<String>? mealId,
    Expression<double>? amount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealId != null) 'meal_id': mealId,
      if (amount != null) 'amount': amount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LogItemTableCompanion copyWith({
    Value<String>? id,
    Value<String>? mealId,
    Value<double>? amount,
    Value<int>? rowid,
  }) {
    return LogItemTableCompanion(
      id: id ?? this.id,
      mealId: mealId ?? this.mealId,
      amount: amount ?? this.amount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogItemTableCompanion(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('amount: $amount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$RealDriftDatabase extends GeneratedDatabase {
  _$RealDriftDatabase(QueryExecutor e) : super(e);
  $RealDriftDatabaseManager get managers => $RealDriftDatabaseManager(this);
  late final $NutritionalPlanTableTable nutritionalPlanTable =
      $NutritionalPlanTableTable(this);
  late final $IngredientTableTable ingredientTable = $IngredientTableTable(
    this,
  );
  late final $MealTableTable mealTable = $MealTableTable(this);
  late final $MealItemTableTable mealItemTable = $MealItemTableTable(this);
  late final $LogItemTableTable logItemTable = $LogItemTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    nutritionalPlanTable,
    ingredientTable,
    mealTable,
    mealItemTable,
    logItemTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'nutritional_plan_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_item_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ingredient_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_item_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('log_item_table', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$NutritionalPlanTableTableCreateCompanionBuilder =
    NutritionalPlanTableCompanion Function({
      required String id,
      required String description,
      required int dailyKcal,
      Value<int> rowid,
    });
typedef $$NutritionalPlanTableTableUpdateCompanionBuilder =
    NutritionalPlanTableCompanion Function({
      Value<String> id,
      Value<String> description,
      Value<int> dailyKcal,
      Value<int> rowid,
    });

final class $$NutritionalPlanTableTableReferences
    extends
        BaseReferences<
          _$RealDriftDatabase,
          $NutritionalPlanTableTable,
          NutritionalPlanTableData
        > {
  $$NutritionalPlanTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MealTableTable, List<MealTableData>>
  _mealTableRefsTable(_$RealDriftDatabase db) => MultiTypedResultKey.fromTable(
    db.mealTable,
    aliasName: $_aliasNameGenerator(
      db.nutritionalPlanTable.id,
      db.mealTable.planId,
    ),
  );

  $$MealTableTableProcessedTableManager get mealTableRefs {
    final manager = $$MealTableTableTableManager(
      $_db,
      $_db.mealTable,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NutritionalPlanTableTableFilterComposer
    extends Composer<_$RealDriftDatabase, $NutritionalPlanTableTable> {
  $$NutritionalPlanTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyKcal => $composableBuilder(
    column: $table.dailyKcal,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealTableRefs(
    Expression<bool> Function($$MealTableTableFilterComposer f) f,
  ) {
    final $$MealTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableFilterComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NutritionalPlanTableTableOrderingComposer
    extends Composer<_$RealDriftDatabase, $NutritionalPlanTableTable> {
  $$NutritionalPlanTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyKcal => $composableBuilder(
    column: $table.dailyKcal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NutritionalPlanTableTableAnnotationComposer
    extends Composer<_$RealDriftDatabase, $NutritionalPlanTableTable> {
  $$NutritionalPlanTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyKcal =>
      $composableBuilder(column: $table.dailyKcal, builder: (column) => column);

  Expression<T> mealTableRefs<T extends Object>(
    Expression<T> Function($$MealTableTableAnnotationComposer a) f,
  ) {
    final $$MealTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NutritionalPlanTableTableTableManager
    extends
        RootTableManager<
          _$RealDriftDatabase,
          $NutritionalPlanTableTable,
          NutritionalPlanTableData,
          $$NutritionalPlanTableTableFilterComposer,
          $$NutritionalPlanTableTableOrderingComposer,
          $$NutritionalPlanTableTableAnnotationComposer,
          $$NutritionalPlanTableTableCreateCompanionBuilder,
          $$NutritionalPlanTableTableUpdateCompanionBuilder,
          (NutritionalPlanTableData, $$NutritionalPlanTableTableReferences),
          NutritionalPlanTableData,
          PrefetchHooks Function({bool mealTableRefs})
        > {
  $$NutritionalPlanTableTableTableManager(
    _$RealDriftDatabase db,
    $NutritionalPlanTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionalPlanTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionalPlanTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NutritionalPlanTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> dailyKcal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NutritionalPlanTableCompanion(
                id: id,
                description: description,
                dailyKcal: dailyKcal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String description,
                required int dailyKcal,
                Value<int> rowid = const Value.absent(),
              }) => NutritionalPlanTableCompanion.insert(
                id: id,
                description: description,
                dailyKcal: dailyKcal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$NutritionalPlanTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (mealTableRefs) db.mealTable],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mealTableRefs)
                    await $_getPrefetchedData<
                      NutritionalPlanTableData,
                      $NutritionalPlanTableTable,
                      MealTableData
                    >(
                      currentTable: table,
                      referencedTable: $$NutritionalPlanTableTableReferences
                          ._mealTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$NutritionalPlanTableTableReferences(
                            db,
                            table,
                            p0,
                          ).mealTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.planId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$NutritionalPlanTableTableProcessedTableManager =
    ProcessedTableManager<
      _$RealDriftDatabase,
      $NutritionalPlanTableTable,
      NutritionalPlanTableData,
      $$NutritionalPlanTableTableFilterComposer,
      $$NutritionalPlanTableTableOrderingComposer,
      $$NutritionalPlanTableTableAnnotationComposer,
      $$NutritionalPlanTableTableCreateCompanionBuilder,
      $$NutritionalPlanTableTableUpdateCompanionBuilder,
      (NutritionalPlanTableData, $$NutritionalPlanTableTableReferences),
      NutritionalPlanTableData,
      PrefetchHooks Function({bool mealTableRefs})
    >;
typedef $$IngredientTableTableCreateCompanionBuilder =
    IngredientTableCompanion Function({
      Value<int> id,
      required String name,
      required int energy,
    });
typedef $$IngredientTableTableUpdateCompanionBuilder =
    IngredientTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> energy,
    });

final class $$IngredientTableTableReferences
    extends
        BaseReferences<
          _$RealDriftDatabase,
          $IngredientTableTable,
          IngredientTableData
        > {
  $$IngredientTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MealItemTableTable, List<MealItemTableData>>
  _mealItemTableRefsTable(_$RealDriftDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealItemTable,
        aliasName: $_aliasNameGenerator(
          db.ingredientTable.id,
          db.mealItemTable.ingredientId,
        ),
      );

  $$MealItemTableTableProcessedTableManager get mealItemTableRefs {
    final manager = $$MealItemTableTableTableManager(
      $_db,
      $_db.mealItemTable,
    ).filter((f) => f.ingredientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealItemTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IngredientTableTableFilterComposer
    extends Composer<_$RealDriftDatabase, $IngredientTableTable> {
  $$IngredientTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealItemTableRefs(
    Expression<bool> Function($$MealItemTableTableFilterComposer f) f,
  ) {
    final $$MealItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealItemTable,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealItemTableTableFilterComposer(
            $db: $db,
            $table: $db.mealItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IngredientTableTableOrderingComposer
    extends Composer<_$RealDriftDatabase, $IngredientTableTable> {
  $$IngredientTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IngredientTableTableAnnotationComposer
    extends Composer<_$RealDriftDatabase, $IngredientTableTable> {
  $$IngredientTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get energy =>
      $composableBuilder(column: $table.energy, builder: (column) => column);

  Expression<T> mealItemTableRefs<T extends Object>(
    Expression<T> Function($$MealItemTableTableAnnotationComposer a) f,
  ) {
    final $$MealItemTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealItemTable,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealItemTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IngredientTableTableTableManager
    extends
        RootTableManager<
          _$RealDriftDatabase,
          $IngredientTableTable,
          IngredientTableData,
          $$IngredientTableTableFilterComposer,
          $$IngredientTableTableOrderingComposer,
          $$IngredientTableTableAnnotationComposer,
          $$IngredientTableTableCreateCompanionBuilder,
          $$IngredientTableTableUpdateCompanionBuilder,
          (IngredientTableData, $$IngredientTableTableReferences),
          IngredientTableData,
          PrefetchHooks Function({bool mealItemTableRefs})
        > {
  $$IngredientTableTableTableManager(
    _$RealDriftDatabase db,
    $IngredientTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngredientTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IngredientTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> energy = const Value.absent(),
              }) =>
                  IngredientTableCompanion(id: id, name: name, energy: energy),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int energy,
              }) => IngredientTableCompanion.insert(
                id: id,
                name: name,
                energy: energy,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IngredientTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealItemTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (mealItemTableRefs) db.mealItemTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mealItemTableRefs)
                    await $_getPrefetchedData<
                      IngredientTableData,
                      $IngredientTableTable,
                      MealItemTableData
                    >(
                      currentTable: table,
                      referencedTable: $$IngredientTableTableReferences
                          ._mealItemTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$IngredientTableTableReferences(
                            db,
                            table,
                            p0,
                          ).mealItemTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.ingredientId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$IngredientTableTableProcessedTableManager =
    ProcessedTableManager<
      _$RealDriftDatabase,
      $IngredientTableTable,
      IngredientTableData,
      $$IngredientTableTableFilterComposer,
      $$IngredientTableTableOrderingComposer,
      $$IngredientTableTableAnnotationComposer,
      $$IngredientTableTableCreateCompanionBuilder,
      $$IngredientTableTableUpdateCompanionBuilder,
      (IngredientTableData, $$IngredientTableTableReferences),
      IngredientTableData,
      PrefetchHooks Function({bool mealItemTableRefs})
    >;
typedef $$MealTableTableCreateCompanionBuilder =
    MealTableCompanion Function({
      required String id,
      required String planId,
      required String name,
      Value<int> rowid,
    });
typedef $$MealTableTableUpdateCompanionBuilder =
    MealTableCompanion Function({
      Value<String> id,
      Value<String> planId,
      Value<String> name,
      Value<int> rowid,
    });

final class $$MealTableTableReferences
    extends
        BaseReferences<_$RealDriftDatabase, $MealTableTable, MealTableData> {
  $$MealTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NutritionalPlanTableTable _planIdTable(_$RealDriftDatabase db) =>
      db.nutritionalPlanTable.createAlias(
        $_aliasNameGenerator(db.mealTable.planId, db.nutritionalPlanTable.id),
      );

  $$NutritionalPlanTableTableProcessedTableManager get planId {
    final $_column = $_itemColumn<String>('plan_id')!;

    final manager = $$NutritionalPlanTableTableTableManager(
      $_db,
      $_db.nutritionalPlanTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MealItemTableTable, List<MealItemTableData>>
  _mealItemTableRefsTable(_$RealDriftDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealItemTable,
        aliasName: $_aliasNameGenerator(
          db.mealTable.id,
          db.mealItemTable.mealId,
        ),
      );

  $$MealItemTableTableProcessedTableManager get mealItemTableRefs {
    final manager = $$MealItemTableTableTableManager(
      $_db,
      $_db.mealItemTable,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealItemTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LogItemTableTable, List<LogItemTableData>>
  _logItemTableRefsTable(_$RealDriftDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.logItemTable,
        aliasName: $_aliasNameGenerator(
          db.mealTable.id,
          db.logItemTable.mealId,
        ),
      );

  $$LogItemTableTableProcessedTableManager get logItemTableRefs {
    final manager = $$LogItemTableTableTableManager(
      $_db,
      $_db.logItemTable,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_logItemTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealTableTableFilterComposer
    extends Composer<_$RealDriftDatabase, $MealTableTable> {
  $$MealTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  $$NutritionalPlanTableTableFilterComposer get planId {
    final $$NutritionalPlanTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.nutritionalPlanTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NutritionalPlanTableTableFilterComposer(
            $db: $db,
            $table: $db.nutritionalPlanTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mealItemTableRefs(
    Expression<bool> Function($$MealItemTableTableFilterComposer f) f,
  ) {
    final $$MealItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealItemTable,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealItemTableTableFilterComposer(
            $db: $db,
            $table: $db.mealItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> logItemTableRefs(
    Expression<bool> Function($$LogItemTableTableFilterComposer f) f,
  ) {
    final $$LogItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.logItemTable,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogItemTableTableFilterComposer(
            $db: $db,
            $table: $db.logItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealTableTableOrderingComposer
    extends Composer<_$RealDriftDatabase, $MealTableTable> {
  $$MealTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  $$NutritionalPlanTableTableOrderingComposer get planId {
    final $$NutritionalPlanTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.planId,
          referencedTable: $db.nutritionalPlanTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NutritionalPlanTableTableOrderingComposer(
                $db: $db,
                $table: $db.nutritionalPlanTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MealTableTableAnnotationComposer
    extends Composer<_$RealDriftDatabase, $MealTableTable> {
  $$MealTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  $$NutritionalPlanTableTableAnnotationComposer get planId {
    final $$NutritionalPlanTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.planId,
          referencedTable: $db.nutritionalPlanTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NutritionalPlanTableTableAnnotationComposer(
                $db: $db,
                $table: $db.nutritionalPlanTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> mealItemTableRefs<T extends Object>(
    Expression<T> Function($$MealItemTableTableAnnotationComposer a) f,
  ) {
    final $$MealItemTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealItemTable,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealItemTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> logItemTableRefs<T extends Object>(
    Expression<T> Function($$LogItemTableTableAnnotationComposer a) f,
  ) {
    final $$LogItemTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.logItemTable,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogItemTableTableAnnotationComposer(
            $db: $db,
            $table: $db.logItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealTableTableTableManager
    extends
        RootTableManager<
          _$RealDriftDatabase,
          $MealTableTable,
          MealTableData,
          $$MealTableTableFilterComposer,
          $$MealTableTableOrderingComposer,
          $$MealTableTableAnnotationComposer,
          $$MealTableTableCreateCompanionBuilder,
          $$MealTableTableUpdateCompanionBuilder,
          (MealTableData, $$MealTableTableReferences),
          MealTableData,
          PrefetchHooks Function({
            bool planId,
            bool mealItemTableRefs,
            bool logItemTableRefs,
          })
        > {
  $$MealTableTableTableManager(_$RealDriftDatabase db, $MealTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealTableCompanion(
                id: id,
                planId: planId,
                name: name,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String planId,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => MealTableCompanion.insert(
                id: id,
                planId: planId,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MealTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                planId = false,
                mealItemTableRefs = false,
                logItemTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealItemTableRefs) db.mealItemTable,
                    if (logItemTableRefs) db.logItemTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (planId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.planId,
                                    referencedTable: $$MealTableTableReferences
                                        ._planIdTable(db),
                                    referencedColumn: $$MealTableTableReferences
                                        ._planIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealItemTableRefs)
                        await $_getPrefetchedData<
                          MealTableData,
                          $MealTableTable,
                          MealItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$MealTableTableReferences
                              ._mealItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealTableTableReferences(
                                db,
                                table,
                                p0,
                              ).mealItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.mealId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (logItemTableRefs)
                        await $_getPrefetchedData<
                          MealTableData,
                          $MealTableTable,
                          LogItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$MealTableTableReferences
                              ._logItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealTableTableReferences(
                                db,
                                table,
                                p0,
                              ).logItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.mealId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MealTableTableProcessedTableManager =
    ProcessedTableManager<
      _$RealDriftDatabase,
      $MealTableTable,
      MealTableData,
      $$MealTableTableFilterComposer,
      $$MealTableTableOrderingComposer,
      $$MealTableTableAnnotationComposer,
      $$MealTableTableCreateCompanionBuilder,
      $$MealTableTableUpdateCompanionBuilder,
      (MealTableData, $$MealTableTableReferences),
      MealTableData,
      PrefetchHooks Function({
        bool planId,
        bool mealItemTableRefs,
        bool logItemTableRefs,
      })
    >;
typedef $$MealItemTableTableCreateCompanionBuilder =
    MealItemTableCompanion Function({
      required String id,
      required String mealId,
      required int ingredientId,
      required double amount,
      Value<int> rowid,
    });
typedef $$MealItemTableTableUpdateCompanionBuilder =
    MealItemTableCompanion Function({
      Value<String> id,
      Value<String> mealId,
      Value<int> ingredientId,
      Value<double> amount,
      Value<int> rowid,
    });

final class $$MealItemTableTableReferences
    extends
        BaseReferences<
          _$RealDriftDatabase,
          $MealItemTableTable,
          MealItemTableData
        > {
  $$MealItemTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealTableTable _mealIdTable(_$RealDriftDatabase db) =>
      db.mealTable.createAlias(
        $_aliasNameGenerator(db.mealItemTable.mealId, db.mealTable.id),
      );

  $$MealTableTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealTableTableTableManager(
      $_db,
      $_db.mealTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IngredientTableTable _ingredientIdTable(_$RealDriftDatabase db) =>
      db.ingredientTable.createAlias(
        $_aliasNameGenerator(
          db.mealItemTable.ingredientId,
          db.ingredientTable.id,
        ),
      );

  $$IngredientTableTableProcessedTableManager get ingredientId {
    final $_column = $_itemColumn<int>('ingredient_id')!;

    final manager = $$IngredientTableTableTableManager(
      $_db,
      $_db.ingredientTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ingredientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealItemTableTableFilterComposer
    extends Composer<_$RealDriftDatabase, $MealItemTableTable> {
  $$MealItemTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  $$MealTableTableFilterComposer get mealId {
    final $$MealTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableFilterComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientTableTableFilterComposer get ingredientId {
    final $$IngredientTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientTableTableFilterComposer(
            $db: $db,
            $table: $db.ingredientTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealItemTableTableOrderingComposer
    extends Composer<_$RealDriftDatabase, $MealItemTableTable> {
  $$MealItemTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealTableTableOrderingComposer get mealId {
    final $$MealTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableOrderingComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientTableTableOrderingComposer get ingredientId {
    final $$IngredientTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientTableTableOrderingComposer(
            $db: $db,
            $table: $db.ingredientTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealItemTableTableAnnotationComposer
    extends Composer<_$RealDriftDatabase, $MealItemTableTable> {
  $$MealItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$MealTableTableAnnotationComposer get mealId {
    final $$MealTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientTableTableAnnotationComposer get ingredientId {
    final $$IngredientTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredientTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientTableTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredientTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealItemTableTableTableManager
    extends
        RootTableManager<
          _$RealDriftDatabase,
          $MealItemTableTable,
          MealItemTableData,
          $$MealItemTableTableFilterComposer,
          $$MealItemTableTableOrderingComposer,
          $$MealItemTableTableAnnotationComposer,
          $$MealItemTableTableCreateCompanionBuilder,
          $$MealItemTableTableUpdateCompanionBuilder,
          (MealItemTableData, $$MealItemTableTableReferences),
          MealItemTableData,
          PrefetchHooks Function({bool mealId, bool ingredientId})
        > {
  $$MealItemTableTableTableManager(
    _$RealDriftDatabase db,
    $MealItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealItemTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mealId = const Value.absent(),
                Value<int> ingredientId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealItemTableCompanion(
                id: id,
                mealId: mealId,
                ingredientId: ingredientId,
                amount: amount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mealId,
                required int ingredientId,
                required double amount,
                Value<int> rowid = const Value.absent(),
              }) => MealItemTableCompanion.insert(
                id: id,
                mealId: mealId,
                ingredientId: ingredientId,
                amount: amount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MealItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false, ingredientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mealId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.mealId,
                                referencedTable: $$MealItemTableTableReferences
                                    ._mealIdTable(db),
                                referencedColumn: $$MealItemTableTableReferences
                                    ._mealIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (ingredientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ingredientId,
                                referencedTable: $$MealItemTableTableReferences
                                    ._ingredientIdTable(db),
                                referencedColumn: $$MealItemTableTableReferences
                                    ._ingredientIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MealItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$RealDriftDatabase,
      $MealItemTableTable,
      MealItemTableData,
      $$MealItemTableTableFilterComposer,
      $$MealItemTableTableOrderingComposer,
      $$MealItemTableTableAnnotationComposer,
      $$MealItemTableTableCreateCompanionBuilder,
      $$MealItemTableTableUpdateCompanionBuilder,
      (MealItemTableData, $$MealItemTableTableReferences),
      MealItemTableData,
      PrefetchHooks Function({bool mealId, bool ingredientId})
    >;
typedef $$LogItemTableTableCreateCompanionBuilder =
    LogItemTableCompanion Function({
      required String id,
      required String mealId,
      required double amount,
      Value<int> rowid,
    });
typedef $$LogItemTableTableUpdateCompanionBuilder =
    LogItemTableCompanion Function({
      Value<String> id,
      Value<String> mealId,
      Value<double> amount,
      Value<int> rowid,
    });

final class $$LogItemTableTableReferences
    extends
        BaseReferences<
          _$RealDriftDatabase,
          $LogItemTableTable,
          LogItemTableData
        > {
  $$LogItemTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MealTableTable _mealIdTable(_$RealDriftDatabase db) =>
      db.mealTable.createAlias(
        $_aliasNameGenerator(db.logItemTable.mealId, db.mealTable.id),
      );

  $$MealTableTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealTableTableTableManager(
      $_db,
      $_db.mealTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LogItemTableTableFilterComposer
    extends Composer<_$RealDriftDatabase, $LogItemTableTable> {
  $$LogItemTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  $$MealTableTableFilterComposer get mealId {
    final $$MealTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableFilterComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogItemTableTableOrderingComposer
    extends Composer<_$RealDriftDatabase, $LogItemTableTable> {
  $$LogItemTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealTableTableOrderingComposer get mealId {
    final $$MealTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableOrderingComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogItemTableTableAnnotationComposer
    extends Composer<_$RealDriftDatabase, $LogItemTableTable> {
  $$LogItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$MealTableTableAnnotationComposer get mealId {
    final $$MealTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogItemTableTableTableManager
    extends
        RootTableManager<
          _$RealDriftDatabase,
          $LogItemTableTable,
          LogItemTableData,
          $$LogItemTableTableFilterComposer,
          $$LogItemTableTableOrderingComposer,
          $$LogItemTableTableAnnotationComposer,
          $$LogItemTableTableCreateCompanionBuilder,
          $$LogItemTableTableUpdateCompanionBuilder,
          (LogItemTableData, $$LogItemTableTableReferences),
          LogItemTableData,
          PrefetchHooks Function({bool mealId})
        > {
  $$LogItemTableTableTableManager(
    _$RealDriftDatabase db,
    $LogItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogItemTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mealId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LogItemTableCompanion(
                id: id,
                mealId: mealId,
                amount: amount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mealId,
                required double amount,
                Value<int> rowid = const Value.absent(),
              }) => LogItemTableCompanion.insert(
                id: id,
                mealId: mealId,
                amount: amount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LogItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mealId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.mealId,
                                referencedTable: $$LogItemTableTableReferences
                                    ._mealIdTable(db),
                                referencedColumn: $$LogItemTableTableReferences
                                    ._mealIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LogItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$RealDriftDatabase,
      $LogItemTableTable,
      LogItemTableData,
      $$LogItemTableTableFilterComposer,
      $$LogItemTableTableOrderingComposer,
      $$LogItemTableTableAnnotationComposer,
      $$LogItemTableTableCreateCompanionBuilder,
      $$LogItemTableTableUpdateCompanionBuilder,
      (LogItemTableData, $$LogItemTableTableReferences),
      LogItemTableData,
      PrefetchHooks Function({bool mealId})
    >;

class $RealDriftDatabaseManager {
  final _$RealDriftDatabase _db;
  $RealDriftDatabaseManager(this._db);
  $$NutritionalPlanTableTableTableManager get nutritionalPlanTable =>
      $$NutritionalPlanTableTableTableManager(_db, _db.nutritionalPlanTable);
  $$IngredientTableTableTableManager get ingredientTable =>
      $$IngredientTableTableTableManager(_db, _db.ingredientTable);
  $$MealTableTableTableManager get mealTable =>
      $$MealTableTableTableManager(_db, _db.mealTable);
  $$MealItemTableTableTableManager get mealItemTable =>
      $$MealItemTableTableTableManager(_db, _db.mealItemTable);
  $$LogItemTableTableTableManager get logItemTable =>
      $$LogItemTableTableTableManager(_db, _db.logItemTable);
}
