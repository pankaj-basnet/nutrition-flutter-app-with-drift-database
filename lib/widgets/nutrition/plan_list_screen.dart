import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';
import 'package:realdrift/widgets/nutrition/forms.dart';
import 'package:realdrift/widgets/nutrition/plan_dialog.dart';

class PlanListScreen extends ConsumerWidget {
  const PlanListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plansAsync = ref.watch(plansStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Nutritional Plans')),
      body: plansAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error context: $err')),
        data: (plans) => ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: plans.length,
          itemBuilder: (context, idx) {
            final plan = plans[idx];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                title: Text(plan.description),
                subtitle: Text('Target: ${plan.dailyKcal} kcal'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => showDialog(
                        context: context,
                        builder: (_) => PlanDialog(plan: plan),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
                      onPressed: () => ref.read(masterOpsProvider).deletePlan(plan.id),
                    ),
                  ],
                ),
                onTap: () {
                  // Commit selection state to provider and push to active dashboard
                  // ref.read(selectedPlanIdProvider.notifier).state = plan.id;
                  ref.read(selectedPlanIdProvider.notifier).selectPlan(plan.id);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RealDriftMasterDashboard()),
                  );
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDialog(context: context, builder: (_) => const PlanDialog()),
        label: const Text('New Plan'),
        icon: const Icon(Icons.add_moderator),
      ),
    );
  }
}