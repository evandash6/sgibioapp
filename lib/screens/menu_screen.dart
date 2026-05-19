import 'package:flutter/material.dart';
import 'package:sgibioapp/theme/app_theme.dart';
import 'package:sizer/sizer.dart';
import 'package:sgibioapp/widgets/widgets_all.dart';
import 'package:sgibioapp/core/ui/dialogs/app_dialogs.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (BuildContext p1, Orientation p2, ScreenType p3) {
        final double txtbotones = Adaptive.h(2.3);
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppTheme.background,
            toolbarHeight: Adaptive.h(10),
            title: Column(
              children: [
                SizedBox(height: Adaptive.h(5)),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // Centra las imágenes
                  children: [
                    Image.asset(
                      'assets/logo_conafor_.png',
                      height: Adaptive.h(4), // Ajusta el tamaño
                    ),
                    SizedBox(width: Adaptive.w(20)), // Espacio entre imágenes
                    Image.asset(
                      'assets/logo_sgibio_.png',
                      height: Adaptive.h(4.4),
                    ),
                  ],
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/forest.jpg'),
                  alignment: Alignment.bottomCenter,
                  fit: BoxFit.cover,
                  opacity: 0.8,
                ),
              ),
              height: double.infinity,
              width: double.infinity,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: Adaptive.w(5),
                  right: Adaptive.w(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: Adaptive.h(15)),
                    Text(
                      'MENU',
                      style: TextStyle(
                        fontSize: Adaptive.h(4),
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                      ),
                    ),
                    SizedBox(height: Adaptive.h(10)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Hola, --correo@mail.com--',
                          style: TextStyle(
                            color: AppTheme.indigo,
                            fontWeight: FontWeight.bold,
                            fontSize: Adaptive.h(2.3),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Adaptive.h(3)),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: AppButton(
                        text: 'Preparar app para salida a campo',
                        textsize: txtbotones,
                        color: AppTheme.teal,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(height: Adaptive.h(2)),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: AppButton(
                        text: 'Capturar monitoreo',
                        textsize: txtbotones,
                        color: AppTheme.teal,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(height: Adaptive.h(2)),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: AppButton(
                        text: 'Envío de monitoreo',
                        textsize: txtbotones,
                        color: AppTheme.teal,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(height: Adaptive.h(13)),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: AppButton(
                        text: 'Cerrar sesión',
                        textsize: txtbotones,
                        color: AppTheme.teal,
                        onPressed: () async {
                          final confirm = await AppDialogs.confirm(
                            context,
                            'Cerrar Sesión',
                            '¿Confirmas el cierre de sesión en este dispositvio?.\n\nRecuerda que no podras realizar captura de monitoreo sin acceso a internet o sin haber iniciado sesión antes del monitoreo',
                          );

                          if (!confirm) return;

                          Navigator.pushReplacementNamed(context, 'login');
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
