import 'package:app_regista/auth.dart';
import 'package:app_regista/screens/Home_screen.dart';
import 'package:app_regista/screens/login_screen.dart';
import 'package:app_regista/screens/sgin_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: Colors.blue),

      // home: Auths(),
      routes: {
        '/': (context) => Auths(),
        'homescreen': (context) => Homescreen(),
        'signupscreen': (context) => SginUpScreen(),
        'loginScreen': (context) => LoginScreen(),
      },
    );
  }
}
