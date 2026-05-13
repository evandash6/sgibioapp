import 'package:flutter/material.dart';
import 'package:sgibio_appv1/theme/app_theme.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(
    //     title: const Text('Menu'),
    //     centerTitle: true,
    //     backgroundColor: AppTheme.primary,
    //   ),
    //   body: const Center(child: Text('Contenido del screen')),
    // );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        toolbarHeight: 130,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centra las imágenes
          children: [
            Image.asset(
              'assets/logo_conafor.png',
              height: 33, // Ajusta el tamaño
            ),
            SizedBox(width: 80), // Espacio entre imágenes
            Image.asset('assets/logo_sgibio.png', height: 35),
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
