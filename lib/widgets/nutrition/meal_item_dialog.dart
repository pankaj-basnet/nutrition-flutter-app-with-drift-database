import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class MealItemDialog extends ConsumerWidget {
  final String mealId;
  const MealItemDialog({super.key, required this.mealId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Select Local Storage Ingredient', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          FutureBuilder(
            future: ref.read(masterOpsProvider).fetchIngredients(),
            builder: (ctx, snapshot) {
              if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
              final ingredients = snapshot.data!;
              return ListView.builder(
                shrinkWrap: true,
                itemCount: ingredients.length,
                itemBuilder: (c, idx) {
                  final ing = ingredients[idx];
                  return ListTile(
                    title: Text(ing.name),
                    subtitle: Text('${ing.energy} kcal / 100g metric value'),
                    onTap: () async {
                      await ref.read(masterOpsProvider).createMealItem(mealId, ing.id, 100.0);
                      if (context.mounted) Navigator.pop(context);
                    },
                  );
                },
              );
            },
          )
        ],
      ),
    );
  }
}