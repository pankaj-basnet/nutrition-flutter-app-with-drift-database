import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class LogEntryDialog extends ConsumerStatefulWidget {
  final String mealId;
  const LogEntryDialog({super.key, required this.mealId});

  @override
  ConsumerState<LogEntryDialog> createState() => _LogEntryDialogState();
}

class _LogEntryDialogState extends ConsumerState<LogEntryDialog> {
  final _ctrl = TextEditingController(text: '150.0');

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Commit Consumption Frame'),
      content: TextField(
        controller: _ctrl,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: const InputDecoration(labelText: 'Consumed Mass Parameter (grams)'),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Abort')),
        ElevatedButton(
          onPressed: () async {
            final amount = double.tryParse(_ctrl.text) ?? 100.0;
            await ref.read(masterOpsProvider).createLogItem(widget.mealId, amount);
            if (mounted) Navigator.pop(context);
          },
          child: const Text('Commit Ledger Entry'),
        ),
      ],
    );
  }
}