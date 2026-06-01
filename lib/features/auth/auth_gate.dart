import 'package:flutter/material.dart';
import 'login_screen.dart';
// import 'package:sgibioapp/features/home/home_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // const bool isLoggedIn = false;
    // if (isLoggedIn) {
    //   return HomeScreen();
    // }

    return const LoginScreen();
  }
}
