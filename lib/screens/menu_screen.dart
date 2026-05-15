import 'package:flutter/material.dart';
import 'package:sgibioapp/theme/app_theme.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        toolbarHeight: 130,
        title: Column(
          children: [
            SizedBox(height: 40),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center, // Centra las imágenes
              children: [
                Image.asset(
                  'assets/logo_conafor.png',
                  height: 40, // Ajusta el tamaño
                ),
                SizedBox(width: 80), // Espacio entre imágenes
                Image.asset('assets/logo_sgibio.png', height: 43),
              ],
            ),
            SizedBox(height: 30),
            Text('Manuel', style: TextStyle(color: AppTheme.primary)),
          ],
        ),
      ),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(left: 25, right: 20),
            child: Row(),
          ),
        ),
      ),
    );
  }
}
