// lib/models/nutrition/meal.dart
import 'package:realdrift/models/nutrition/meal_item.dart';

class Meal {
  final String id;
  final String planId; // Added to map cleanly with database relations
  final String name;
  // final String time;
  final List<MealItem> items;

  const Meal({
    required this.id,
    required this.planId,
    required this.name,
    // required this.time,
    this.items = const [],
  });

  Meal copyWith({
    String? id,
    String? planId,
    String? name,
    // String? time,
    List<MealItem>? items,
  }) {
    return Meal(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      name: name ?? this.name,
      // time: time ?? this.time,
      items: items ?? this.items,
    );
  }
}