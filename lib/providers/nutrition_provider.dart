// lib/providers/nutrition_provider.dart
import 'package:flutter/material.dart' hide Table;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import 'package:realdrift/database/database.dart';
import 'package:realdrift/models/nutrition/meal.dart' as domain;
import 'package:realdrift/models/nutrition/meal_item.dart' as domain;
import 'package:realdrift/models/nutrition/log_item.dart' as domain;
import 'package:realdrift/models/nutrition/nutritional_plan.dart';
import 'package:uuid/uuid.dart';

const _u = Uuid();

final databaseProvider = Provider<RealDriftDatabase>((ref) {
  final db = RealDriftDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final selectedPlanIdProvider = NotifierProvider<PlanId, String?>(
  () => PlanId(),
);

class PlanId extends Notifier<String?> {
  @override
  // String? build() => null;
  String? build() => '019eb18f-7827-729d-b287-e39aff3da924';

  void selectPlan(String? id) => state = id;
}

// Reactive streams targeting automated updates across UI nodes
final plansStreamProvider = StreamProvider.autoDispose<List<NutritionalPlan>>((
  ref,
) {
  final db = ref.watch(databaseProvider);
  return db
      .select(db.nutritionalPlanTable)
      .watch()
      .map(
        (rows) => rows
            .map(
              (r) => NutritionalPlan(
                id: r.id,
                description: r.description,
                dailyKcal: r.dailyKcal,
              ),
            )
            .toList(),
      );
});

final mealsStreamProvider = StreamProvider.autoDispose
    .family<List<domain.Meal>, String>((ref, planId) {
      final db = ref.watch(databaseProvider);
      final query = db.select(db.mealTable)
        ..where((t) => t.planId.equals(planId));

      return query.watch().asyncMap((mealRows) async {
        final list = <domain.Meal>[];
        for (final row in mealRows) {
          final items = await (db.select(
            db.mealItemTable,
          )..where((t) => t.mealId.equals(row.id))).get();

          final targetItems = items
              .map(
                (i) => domain.MealItem(
                  id: i.id,
                  mealId: i.mealId,
                  ingredientId: i.ingredientId,
                  amount: i.amount,
                ),
              )
              .toList();

          list.add(
            domain.Meal(
              id: row.id,
              planId: row.planId, // Resolved compilation error cleanly here
              name: row.name,
              // time: row.time,     // Uses the recorded database metric field
              items: targetItems,
            ),
          );
        }
        return list;
      });
    });

final logItemsStreamProvider = StreamProvider.autoDispose<List<domain.LogItem>>(
  (ref) {
    final db = ref.watch(databaseProvider);
    return db
        .select(db.logItemTable)
        .watch()
        .map(
          (rows) => rows
              .map(
                (r) => domain.LogItem(
                  id: r.id,
                  mealId: r.mealId,
                  amount: r.amount,
                ),
              )
              .toList(),
        );
  },
);

final masterOpsProvider = Provider(
  (ref) => MasterOps(ref.watch(databaseProvider)),
);

class MasterOps {
  final RealDriftDatabase _db;
  MasterOps(this._db);

  Future<List<IngredientTableData>> fetchIngredients() =>
      _db.select(_db.ingredientTable).get();

  // Nutritional Plans CRUD Operations
  Future<void> createPlan(String desc, int kcal) async => await _db
      .into(_db.nutritionalPlanTable)
      .insert(
        NutritionalPlanTableCompanion.insert(
          id: _u.v7(),
          description: desc,
          dailyKcal: kcal,
        ),
      );

  Future<void> updatePlan(String id, String desc, int kcal) async =>
      await (_db.update(
        _db.nutritionalPlanTable,
      )..where((t) => t.id.equals(id))).write(
        NutritionalPlanTableCompanion(
          description: Value(desc),
          dailyKcal: Value(kcal),
        ),
      );

  Future<void> deletePlan(String id) async => await (_db.delete(
    _db.nutritionalPlanTable,
  )..where((t) => t.id.equals(id))).go();

  // Meals CRUD Operations
  Future<void> createMeal(String planId, String name, {String? time}) async =>
      await _db
          .into(_db.mealTable)
          .insert(
            MealTableCompanion.insert(
              id: _u.v7(),
              planId: planId,
              name: name,
              // time: time ?? '12:00',
            ),
          );

  Future<void> updateMeal(String id, String name, {String? time}) async =>
      await (_db.update(_db.mealTable)..where((t) => t.id.equals(id))).write(
        MealTableCompanion(
          name: Value(name),
          // time: time != null ? Value(time) : const Value.absent(),
        ),
      );

  Future<void> deleteMeal(String id) async =>
      await (_db.delete(_db.mealTable)..where((t) => t.id.equals(id))).go();

  // Meal Items CRUD Operations
  Future<void> createMealItem(
    String mealId,
    int ingredientId,
    double amount,
  ) async => await _db
      .into(_db.mealItemTable)
      .insert(
        MealItemTableCompanion.insert(
          id: _u.v7(),
          mealId: mealId,
          ingredientId: ingredientId,
          amount: amount,
        ),
      );

  Future<void> updateMealItem(String id, double amount) async =>
      await (_db.update(_db.mealItemTable)..where((t) => t.id.equals(id)))
          .write(MealItemTableCompanion(amount: Value(amount)));

  Future<void> deleteMealItem(String id) async =>
      await (_db.delete(_db.mealItemTable)..where((t) => t.id.equals(id))).go();

  // Log Items CRUD Operations
  Future<void> createLogItem(String mealId, double amount) async => await _db
      .into(_db.logItemTable)
      .insert(
        LogItemTableCompanion.insert(
          id: _u.v7(),
          mealId: mealId,
          amount: amount,
        ),
      );

  Future<void> updateLogItem(String id, double amount) async =>
      await (_db.update(_db.logItemTable)..where((t) => t.id.equals(id))).write(
        LogItemTableCompanion(amount: Value(amount)),
      );

  Future<void> deleteLogItem(String id) async =>
      await (_db.delete(_db.logItemTable)..where((t) => t.id.equals(id))).go();

  // ============================================================

  /// Senior Recommendation: Atomic, transaction-guarded, idempotent data seeder
  Future<void> seedMockDataIfEmpty() async {
    final existingPlans = await _db.select(_db.nutritionalPlanTable).get();

    // Guard Clause: Only seed if database contains no nutrition tracking profiles
    if (existingPlans.isNotEmpty) return;
    // if (existingPlans.length > 3) return;

    // Use an atomic transaction block to guarantee database integrity
    await _db.transaction(() async {
      // 1. Seed Global Ingredients Baseline Catalog
      // Adjust field companion layout matching your concrete Ingredient schema definitions
      // await _db.customStatement(
      //   'INSERT OR IGNORE INTO ingredient_table (id, name) VALUES (1, "Chicken Breast")',
      // );
      // await _db.customStatement(
      //   'INSERT OR IGNORE INTO ingredient_table (id, name) VALUES (2, "Basmati Rice")',
      // );
      // await _db.customStatement(
      //   'INSERT OR IGNORE INTO ingredient_table (id, name) VALUES (3, "Whey Isolate")',
      // );
      // await _db.customStatement(
      //   'INSERT OR IGNORE INTO ingredient_table (id, name) VALUES (4, "Rolled Oats")',
      // );

      // 2. Insert Lean Mass Building Plan
      final planId1 = _u.v7();
      await _db
          .into(_db.nutritionalPlanTable)
          .insert(
            NutritionalPlanTableCompanion.insert(
              id: planId1,
              description: 'Hypertrophy Lean Bulk',
              dailyKcal: 3100,
            ),
          );

      // 3. Insert Cutting Phase Plan
      final planId2 = _u.v7();
      await _db
          .into(_db.nutritionalPlanTable)
          .insert(
            NutritionalPlanTableCompanion.insert(
              id: planId2,
              description: 'Summer Shred Cutting',
              dailyKcal: 2000,
            ),
          );

      // 4. Populate Meals & Sub-items for Plan 1
      final mealId1 = _u.v7();
      await _db
          .into(_db.mealTable)
          .insert(
            MealTableCompanion.insert(
              id: mealId1,
              planId: planId1,
              name: 'Power Breakfast Oats',
              // time: '07:30',
            ),
          );
      await _db
          .into(_db.mealItemTable)
          .insert(
            MealItemTableCompanion.insert(
              id: _u.v7(),
              mealId: mealId1,
              ingredientId: 1,
              amount: 80.0,
            ), // Oats
          );
      await _db
          .into(_db.mealItemTable)
          .insert(
            MealItemTableCompanion.insert(
              id: _u.v7(),
              mealId: mealId1,
              ingredientId: 3,
              amount: 35.0,
            ), // Whey
          );

      final mealId2 = _u.v7();
      await _db
          .into(_db.mealTable)
          .insert(
            MealTableCompanion.insert(
              id: mealId2,
              planId: planId1,
              name: 'Post-Workout Fuel',
              // time: '13:00',
            ),
          );
      await _db
          .into(_db.mealItemTable)
          .insert(
            MealItemTableCompanion.insert(
              id: _u.v7(),
              mealId: mealId2,
              ingredientId: 1,
              amount: 200.0,
            ), // Chicken
          );
      await _db
          .into(_db.mealItemTable)
          .insert(
            MealItemTableCompanion.insert(
              id: _u.v7(),
              mealId: mealId2,
              ingredientId: 2,
              amount: 150.0,
            ), // Rice
          );

      // 5. Seed Initial Metric Execution Log Items
      await _db
          .into(_db.logItemTable)
          .insert(
            LogItemTableCompanion.insert(
              id: _u.v7(),
              mealId: mealId1,
              amount: 115.0,
            ),
          );
    });
  }

  // ============================================================
}
