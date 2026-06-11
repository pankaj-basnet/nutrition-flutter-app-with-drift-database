import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/models/nutrition/meal.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class MealDialog extends ConsumerStatefulWidget {
  final String planId;
  final Meal? meal;
  const MealDialog({super.key, required this.planId, this.meal});

  @override
  ConsumerState<MealDialog> createState() => _MealDialogState();
}

class _MealDialogState extends ConsumerState<MealDialog> {
  final _fKey = GlobalKey<FormState>();
  late TextEditingController _nCtrl;

  @override
  void initState() {
    super.initState();
    _nCtrl = TextEditingController(text: widget.meal?.name ?? '');
  }

  @override
  void dispose() {
    _nCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.meal == null ? 'Structure Structural Meal Block' : 'Rename Block'),
      content: Form(
        key: _fKey,
        child: TextFormField(
          controller: _nCtrl,
          decoration: const InputDecoration(labelText: 'Structural Group Name (e.g., Breakfast Option)'),
          validator: (v) => v!.isEmpty ? 'Invalid string metric' : null,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            if (_fKey.currentState!.validate()) {
              final ops = ref.read(masterOpsProvider);
              if (widget.meal == null) {
                await ops.createMeal(widget.planId, _nCtrl.text);
              } else {
                await ops.updateMeal(widget.meal!.id, _nCtrl.text);
              }
              if (mounted) Navigator.pop(context);
            }
          },
          child: const Text('Confirm Layout'),
        ),
      ],
    );
  }
}