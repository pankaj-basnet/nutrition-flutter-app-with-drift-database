import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/models/nutrition/meal.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class MealSummarySection extends ConsumerWidget {
  final Meal meal;
  final VoidCallback onAddIngredient;

  const MealSummarySection({super.key, required this.meal, required this.onAddIngredient});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Scheduled operational window'),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          onPressed: () => ref.read(masterOpsProvider).deleteMeal(meal.id),
        ),
        children: [
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: meal.items.length,
            itemBuilder: (context, index) {
              final item = meal.items[index];
              return ListTile(
                leading: const Icon(Icons.restaurant_menu, size: 18),
                title: Text('Ingredient item #${item.ingredientId}'),
                trailing: Text('${item.amount.toStringAsFixed(0)}g'),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add Ingredient'),
              onPressed: onAddIngredient,
            ),
          )
        ],
      ),
    );
  }
}