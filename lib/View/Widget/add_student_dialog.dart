import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mid_exam/Controller/students_controller.dart';

class AddStudentDialog extends StatefulWidget {
  final StudentsController controller;

  const AddStudentDialog({super.key, required this.controller});

  static void show(StudentsController controller) {
    Get.dialog(AddStudentDialog(controller: controller));
  }

  @override
  State<AddStudentDialog> createState() => _AddStudentDialogState();
}

class _AddStudentDialogState extends State<AddStudentDialog> {
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _avg = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _id.dispose();
    _avg.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _name.text.trim();
    final id = _id.text.trim();
    final avg = _avg.text.trim();

    if (name.isNotEmpty && id.isNotEmpty && avg.isNotEmpty) {
      widget.controller.addStudent(name, id, avg);
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Student'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          TextField(
            controller: _id,
            decoration: const InputDecoration(labelText: 'ID'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _avg,
            decoration: const InputDecoration(labelText: 'Avg'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Add'),
        ),
      ],
    );
  }
}