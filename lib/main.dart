import 'package:flutter/material.dart';
import 'package:sgibioapp/screens/screens_all.dart';
import 'package:sgibioapp/theme/app_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      title: 'SGI-Biodiversidad',
      initialRoute: 'login',
      routes: {
        'login': (context) => LoginScreen(),
        'menu': (context) => MenuScreen(),
        'preparar': (context) => PrepararScreen(),
        'envios': (context) => EnviosScreen(),
        'salir': (context) => SalirScreen(),
      },
    );
  }
}
