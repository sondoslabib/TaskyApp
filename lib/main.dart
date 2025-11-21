import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tasky/screens/auth/views/login_screen.dart';
import 'package:tasky/screens/auth/views/register_screen.dart';
import 'package:tasky/screens/home/views/home_screen.dart';
import 'package:tasky/screens/intro/onboarding_screen.dart';
import 'package:tasky/screens/intro/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tasky/screens/home/views/detailed_task_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(TaskyApp());
}

class TaskyApp extends StatelessWidget {
  const TaskyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: FirebaseAuth.instance.currentUser?.uid == null
          ? SplashScreen.routeName
          : HomeScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => SplashScreen(),
        OnboarrdingScreen.routeName: (context) => OnboarrdingScreen(),
        RegisterScreen.routeName: (context) => RegisterScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
        //DetailedTaskScreen.routeName: (context) => DetailedTaskScreen(),
      },
    );
  }
}
