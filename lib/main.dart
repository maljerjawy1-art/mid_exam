import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mid_exam/View/Widget/splash_Screen.dart';
import 'package:mid_exam/View/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
     home: SplashScreen(),
    );
  }
}



