import 'package:app_regista/screens/Home_screen.dart';
import 'package:app_regista/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Auths extends StatelessWidget {
  const Auths({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),

        builder: ((context, snapshot) {
          if (snapshot.hasData) {
            return Homescreen();
          } else {
            return LoginScreen();
          }
        }),
      ),
    );
  }
}
