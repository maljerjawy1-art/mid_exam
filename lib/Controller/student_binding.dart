import 'package:get/get.dart';
import 'package:mid_exam/Controller/students_controller.dart';

class StudentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentsController>(() => StudentsController());
  }
}
