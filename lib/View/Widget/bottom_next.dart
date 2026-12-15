import 'package:flutter/material.dart';
import 'package:mid_exam/Controller/students_controller.dart';
import 'add_student_dialog.dart';

class AddStudentButton extends StatelessWidget {
  final StudentsController controller;
  final Color color;

  const AddStudentButton({
    super.key,
    required this.controller,
    this.color = const Color(0xFF1F6E5C),
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            onPressed: () => AddStudentDialog.show(controller),
            child: const Text(
              'Add',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}