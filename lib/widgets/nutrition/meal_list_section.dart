import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';
import 'package:realdrift/widgets/nutrition/meal_dialog.dart';
import 'package:realdrift/widgets/nutrition/meal_item_row.dart';
import 'package:realdrift/widgets/nutrition/meal_item_dialog.dart';

class MealListSection extends ConsumerWidget {
  final String planId;
  const MealListSection({super.key, required this.planId});

  static const routeName = '/meallist';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mAsync = ref.watch(mealsStreamProvider(planId));

    return mAsync.when(
      loading: () => const BoxedProgressIndicator(),
      error: (e, s) => Center(child: Text('Context Mapping Fault: $e')),
      data: (meals) {
        if (meals.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24.0),
            child: Center(child: Text('No structural meal slots assigned.')),
          );
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: const ClampingScrollPhysics(),
          itemCount: meals.length,
          itemBuilder: (c, idx) {
            final meal = meals[idx];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ExpansionTile(
                title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.mode_edit_outline, size: 20),
                      onPressed: () => showDialog(
                        context: context, 
                        builder: (_) => MealDialog(planId: planId, meal: meal),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.deepOrange),
                      onPressed: () => ref.read(masterOpsProvider).deleteMeal(meal.id),
                    ),
                  ],
                ),
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: meal.items.length,
                    itemBuilder: (ctx, iIdx) => MealItemRow(item: meal.items[iIdx]),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Append Item Component'),
                      onPressed: () => showModalBottomSheet(
                        context: context, 
                        builder: (_) => MealItemDialog(mealId: meal.id),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class BoxedProgressIndicator extends StatelessWidget {
  const BoxedProgressIndicator({super.key});
  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.all(24), 
        child: Center(child: CircularProgressIndicator()),
      );
}