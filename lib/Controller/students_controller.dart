import 'package:get/get.dart';
import 'package:mid_exam/Model/student_model.dart';

class StudentsController extends GetxController {
  final RxList<StudentModel> students = <StudentModel>[
    StudentModel(name: 'Mohamed Ziyad', id: '12021', avg: '90%'),
    StudentModel(name: 'Ahmed Mouse', id: '12022', avg: '80%'),
    StudentModel(name: 'Ziyad Ali', id: '12023', avg: '96%'),
    StudentModel(name: 'Tareq Hamza', id: '12024', avg: '98%'),
    StudentModel(name: 'Mohamed Ziyad', id: '12021', avg: '90%'),
    StudentModel(name: 'Ahmed Mouse', id: '12022', avg: '80%'),
    StudentModel(name: 'Ziyad Ali', id: '12023', avg: '96%'),
    StudentModel(name: 'Tareq Hamza', id: '12024', avg: '98%'),
    StudentModel(name: 'Mohamed Ziyad', id: '12021', avg: '90%'),
    StudentModel(name: 'Ahmed Mouse', id: '12022', avg: '80%'),
    StudentModel(name: 'Ziyad Ali', id: '12023', avg: '96%'),
    StudentModel(name: 'Tareq Hamza', id: '12024', avg: '98%'),
  ].obs;

  void addStudent(String name, String id, String avg) {
    students.add(StudentModel(name: name, id: id, avg: avg));
    update();
  }

  void deleteStudent(int index) {
    students.removeAt(index);
    update();
  }
}