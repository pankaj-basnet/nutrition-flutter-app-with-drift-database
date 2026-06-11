import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/models/nutrition/meal_item.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class MealItemRow extends ConsumerWidget {
  final MealItem item;
  const MealItemRow({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.grain, size: 16),
      title: Text('Component Entry Target #${item.ingredientId}'),
      subtitle: Text('Static Allotted Mass: ${item.amount.toStringAsFixed(0)}g'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.scale, size: 16),
            onPressed: () async {
              // Inline execution mutation choice by Senior Dev
              await ref.read(masterOpsProvider).updateMealItem(item.id, item.amount + 25.0);
            },
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline, size: 16, color: Colors.grey),
            onPressed: () => ref.read(masterOpsProvider).deleteMealItem(item.id),
          ),
        ],
      ),
    );
  }
}