import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/models/nutrition/nutritional_plan.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class PlanDialog extends ConsumerStatefulWidget {
  final NutritionalPlan? plan;
  const PlanDialog({super.key, this.plan});

  @override
  ConsumerState<PlanDialog> createState() => _PlanDialogState();
}

class _PlanDialogState extends ConsumerState<PlanDialog> {
  final _fKey = GlobalKey<FormState>();
  late TextEditingController _dCtrl;
  late TextEditingController _kCtrl;

  @override
  void initState() {
    super.initState();
    _dCtrl = TextEditingController(text: widget.plan?.description ?? '');
    _kCtrl = TextEditingController(text: widget.plan?.dailyKcal.toString() ?? '2000');
  }

  @override
  void dispose() {
    _dCtrl.dispose();
    _kCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.plan == null ? 'Initialize Plan' : 'Modify Parameters'),
      content: Form(
        key: _fKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _dCtrl,
              decoration: const InputDecoration(labelText: 'Plan Name'),
              validator: (v) => v!.isEmpty ? 'Name required' : null,
            ),
            TextFormField(
              controller: _kCtrl,
              decoration: const InputDecoration(labelText: ' Caloric Target'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Abort')),
        ElevatedButton(
          onPressed: () async {
            if (_fKey.currentState!.validate()) {
              final ops = ref.read(masterOpsProvider);
              if (widget.plan == null) {
                await ops.createPlan(_dCtrl.text, int.parse(_kCtrl.text));
              } else {
                await ops.updatePlan(widget.plan!.id, _dCtrl.text, int.parse(_kCtrl.text));
              }
              if (mounted) Navigator.pop(context);
            }
          },
          child: const Text('Commit Changes'),
        ),
      ],
    );
  }
}