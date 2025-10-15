import 'package:flutter/material.dart';
import 'package:task_project/UI/Screens/splash_screen.dart';
class TaskManaggerApp extends StatelessWidget {
  const TaskManaggerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(

      )
    );
  }
}
