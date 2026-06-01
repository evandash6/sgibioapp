import 'package:flutter/material.dart';
import 'package:sgibioapp/app/theme.dart';
import 'package:sgibioapp/features/auth/auth_gate.dart';

class SgibioApp extends StatelessWidget {
  const SgibioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SGIBio App',
      theme: AppTheme.lightTheme,
      home: const AuthGate(),
    );
  }
}
