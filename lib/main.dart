// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';
import 'package:realdrift/widgets/nutrition/meal_list_section.dart';
import 'package:realdrift/widgets/nutrition/plan_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: RealDriftAppEngine(),
    ),
  );
}

class RealDriftAppEngine extends StatelessWidget {
  const RealDriftAppEngine({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RealDrift Performance Engine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A5C9E),
          brightness: Brightness.dark,
        ),
      ),
      // home: const RealDriftDashboardView(),
      home: const PlanListScreen(),
      routes: {
        // MealListSection.routeName : (context) => MealListSection(planId: '019eb18f-7827-729d-b287-e39aff3da924')
        MealListSection.routeName : (context) => MealListSection(planId: '019eb1f9-abb8-7a86-ae0d-9259150b16d5')
      },
    );
  }
}

// class RealDriftDashboardView extends ConsumerWidget {
//   const RealDriftDashboardView({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final plansAsync = ref.watch(plansStreamProvider);
//     final selectedPlanId = ref.watch(selectedPlanIdProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('💡 RealDrift Engine Dashboard'),
//         elevation: 2,
//       ),
//       body: plansAsync.when(
//         data: (plans) {
//           if (plans.isEmpty) {
//             return const Center(child: Text('No macro plans found. Seeding database...'));
//           }

//           // ref.read(masterOpsProvider).seedMockDataIfEmpty();

//           // Auto-select first seeded plan if none is active to ensure instant functionality
//           if (selectedPlanId == null && plans.isNotEmpty) {
//             WidgetsBinding.instance.addPostFrameCallback((_) {
//               ref.read(selectedPlanIdProvider.notifier).selectPlan(plans.first.id);
//             });
//           }

//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Padding(
//                 padding: EdgeInsets.all(16.0),
               
//                 child: Text('Select Nutritional Profile:',  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
//               ),
//               SizedBox(
//                 height: 95,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: plans.length,
//                   itemBuilder: (context, index) {
//                     final plan = plans[index];
//                     final isSelected = plan.id == selectedPlanId;
//                     return GestureDetector(
//                       // onTap: () => ref.read(selectedPlanIdProvider.notifier).selectPlan(plan.id),
//                       // onTap: () => ref.read(masterOpsProvider).seedMockDataIfEmpty(),
//                       child: Container(
//                         width: 220,
//                         margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: isSelected ? Theme.of(context).colorScheme.primaryContainer : Colors.black26,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade800,
//                             width: 2,
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               plan.description,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             const SizedBox(height: 4),
//                             Text('${plan.dailyKcal} kcal / day', style: const TextStyle(color: Colors.white70)),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               const Divider(height: 32),
//               Expanded(
//                 child: selectedPlanId == null
//                     ? const Center(child: CircularProgressIndicator())
//                     : _MealsListViewer(planId: selectedPlanId),
//               ),
//               Expanded(child: _MealsListViewer(planId: '019eb1f9-abb8-7a86-ae0d-9259150b16d5' ,))
//             ],
//           );
//         },
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (err, stack) => Center(child: Text('Pipeline Error: $err')),
//       ),
//     );
//   }
// }

// class _MealsListViewer extends ConsumerWidget {
//   final String planId;
//   const _MealsListViewer({required this.planId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final mealsAsync = ref.watch(mealsStreamProvider(planId));

//     return mealsAsync.when(
//       data: (meals) {
//         if (meals.isEmpty) {
//           return const Center(child: Text('No structural meals bound to this profile.'));
//         }
//         return ListView.builder(
//           itemCount: meals.length,
//           itemBuilder: (context, index) {
//             final meal = meals[index];
//             return Card(
//               margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: ExpansionTile(
//                 initiallyExpanded: true,
//                 leading: const Icon(Icons.restaurant_menu),
//                 title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
//                 // subtitle: Text('Scheduled Target: ${meal.time}'),
//                 subtitle: Text('Scheduled Target: ${meal.id}'),
//                 children: meal.items.isEmpty
//                     ? [const Padding(padding: EdgeInsets.all(12.0), child: Text('No macro elements added.'))]
//                     : meal.items.map((item) {
//                         return ListTile(
//                           dense: true,
//                           leading: const Icon(Icons.scale, size: 16),
//                           title: Text('Ingredient ID: #${item.ingredientId}'),
//                           trailing: Text('${item.amount.toStringAsFixed(0)} grams', style: const TextStyle(fontWeight: FontWeight.w600)),
//                         );
//                       }).toList(),
//               ),
//             );
//           },
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (err, stack) => Center(child: Text('Stream derivation error: $err')),
//     );
//   }
// }