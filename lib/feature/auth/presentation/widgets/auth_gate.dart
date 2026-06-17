import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter/feature/task/presentation/pages/home_page.dart';
import 'package:firebase_flutter/feature/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        // print("Inside stream buider \n");
        if (asyncSnapshot.data != null) {
          // print("Inside stream buider if\n");
          return const MyHomePage();
        }
        // return const SignUpPage();
        return const LoginPage();
      },
    );
  }
}
