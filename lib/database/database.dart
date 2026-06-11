import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

class NutritionalPlanTable extends Table {
  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get description => text().withLength(min: 1, max: 100)();
  IntColumn get dailyKcal => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class IngredientTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get energy => integer()();
}

class MealTable extends Table {
  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get planId => text().customConstraint('REFERENCES nutritional_plan_table(id) ON DELETE CASCADE')();
  TextColumn get name => text().withLength(min: 1, max: 50)();

  @override
  Set<Column> get primaryKey => {id};
}

class MealItemTable extends Table {
  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get mealId => text().customConstraint('REFERENCES meal_table(id) ON DELETE CASCADE')();
  IntColumn get ingredientId => integer().customConstraint('REFERENCES ingredient_table(id) ON DELETE CASCADE')();
  RealColumn get amount => real()(); // 4th column: Required choice for relational data tracking

  @override
  Set<Column> get primaryKey => {id};
}

class LogItemTable extends Table {
  TextColumn get id => text().withLength(min: 36, max: 36)();
  TextColumn get mealId => text().customConstraint('REFERENCES meal_table(id) ON DELETE CASCADE')();
  RealColumn get amount => real()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [NutritionalPlanTable, IngredientTable, MealTable, MealItemTable, LogItemTable])
class RealDriftDatabase extends _$RealDriftDatabase {
  RealDriftDatabase() : super(_openLazyConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          final count = await select(ingredientTable).get();
          if (count.isEmpty) {
            await into(ingredientTable).insert(IngredientTableCompanion.insert(name: 'Oatmeal', energy: 389));
            await into(ingredientTable).insert(IngredientTableCompanion.insert(name: 'Chicken Breast', energy: 165));
            await into(ingredientTable).insert(IngredientTableCompanion.insert(name: 'White Rice', energy: 130));
          }
        },
      );
}

LazyDatabase _openLazyConnection() {
  return LazyDatabase(() async {
    
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'realdrift_local_storage.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}