// lib/widgets/nutrition/forms.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';
import 'package:realdrift/widgets/nutrition/meal_list_section.dart';
import 'package:realdrift/widgets/nutrition/meal_dialog.dart';
import 'package:realdrift/widgets/nutrition/log_history_screen.dart';

class RealDriftMasterDashboard extends ConsumerWidget {
  const RealDriftMasterDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activePlanId = ref.watch(selectedPlanIdProvider);

    if (activePlanId == null) {
      return const Scaffold(
        body: Center(child: Text('No Active Strategy Profile Selected.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Operational Strategy View'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
                  ref.read(selectedPlanIdProvider.notifier).selectPlan(null);

            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.assignment_ind_outlined),
            onPressed: () => Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => const LogHistoryScreen()),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Active Strategy Profile Token: $activePlanId', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 12),
            // Component optimized to run seamlessly inside dashboards
            MealListSection(planId: activePlanId),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(context: context, builder: (_) => MealDialog(planId: activePlanId)),
        child: const Icon(Icons.playlist_add),
      ),
    );
  }
}