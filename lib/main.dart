import 'package:flutter/material.dart';
import 'package:tasky/screens/auth/views/login_screen.dart';
import 'package:tasky/screens/onboarding_screen.dart';
import 'package:tasky/screens/splash_screen.dart';

void main() {
  runApp(TaskyApp());
}

class TaskyApp extends StatelessWidget {
  const TaskyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboarrdingScreen(),
    );
  }
}
