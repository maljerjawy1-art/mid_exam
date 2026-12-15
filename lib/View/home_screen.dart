import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mid_exam/Controller/students_controller.dart';
import 'package:mid_exam/View/Widget/bottom_next.dart';
import 'package:mid_exam/View/Widget/list_student.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StudentsController());
    const themeColor = Color(0xFF1F6E5C);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        toolbarHeight: 72,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'UCAS',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Obx(
                  () => Text(
                '${controller.students.length} student',
                style: const TextStyle(fontSize: 15, color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const Expanded(child: StudentsListView()),
          AddStudentButton(controller: controller, color: themeColor),
        ],
      ),
    );
  }
}