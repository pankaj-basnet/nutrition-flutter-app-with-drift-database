import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class LogHistoryScreen extends ConsumerWidget {
  const LogHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(logItemsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Offline Ledger Analytics')),
      body: logsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, s) => Center(child: Text('Fault Context: $err')),
        data: (logs) => ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: logs.length,
          itemBuilder: (context, idx) {
            final log = logs[idx];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.history_toggle_off),
                title: Text('Logged Meal Context Node: ${log.mealId}'),
                subtitle: Text('Recorded Mass Value: ${log.amount}g'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.blueGrey),
                  onPressed: () => ref.read(masterOpsProvider).deleteLogItem(log.id),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}