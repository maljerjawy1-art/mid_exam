import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mid_exam/View/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(HomeScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF1F6E5C),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(Icons.add_reaction_outlined, size: 120, color: Colors.white),
            SizedBox(
              height: 10,
            ),
            Text(
              'شكر خاص للمهندس دمت طيبا'
                  ,style: TextStyle(
                color: Colors.white
            ),
            )
          ],
        ),

      ),
    );
  }
}
