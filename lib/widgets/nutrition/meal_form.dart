import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realdrift/providers/nutrition_provider.dart';

class MealForm extends ConsumerStatefulWidget {
  final String planId;
  const MealForm({super.key, required this.planId});

  @override
  ConsumerState<MealForm> createState() => _MealFormState();
}

class _MealFormState extends ConsumerState<MealForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create New Meal Slot'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Meal Title (e.g. Lunch)'),
              validator: (v) => v == null || v.isEmpty ? 'Required field missing' : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            if (_formKey.currentState!.validate()) {
              // Standardized mutation method invocation parameters 
              await ref.read(masterOpsProvider).createMeal(widget.planId, _nameController.text);
              if (mounted) Navigator.pop(context);
            }
          },
          child: const Text('Save Entry'),
        ),
      ],
    );
  }
}