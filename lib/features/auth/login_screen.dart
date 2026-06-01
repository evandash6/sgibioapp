import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:sgibioapp/app/theme.dart';
import 'package:sizer/sizer.dart';
import '../../shared/widgets/widgets_all.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isOnline = true;

  @override
  void initState() {
    super.initState();
    // checkInternet();
  }

  // Future<void> checkInternet() async {
  //   final result = await NetworkService.hasInternet();
  //   if (!mounted) return;
  //   setState(() {
  //     isOnline = result;
  //   });
  // }
  // late String texto = (!isOnline) ? 'Sin internet' : 'Inicia sesión';

  final form = FormGroup({
    'email': FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    'password': FormControl<String>(
      validators: [Validators.required, Validators.minLength(6)],
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Text('Login');
    // return Sizer(
    //   builder: (BuildContext p1, Orientation p2, ScreenType p3) {
    //     return Scaffold(
    //       body: SafeArea(
    //         child: Container(
    //           width: double.infinity,
    //           height: double.infinity,
    //           decoration: BoxDecoration(
    //             image: DecorationImage(
    //               image: AssetImage('assets/fondo.png'),
    //               fit: BoxFit.cover,
    //               opacity: 0.5,
    //             ),
    //           ),
    //           child: SingleChildScrollView(
    //             padding: EdgeInsets.only(
    //               left: Adaptive.w(5),
    //               right: Adaptive.w(5),
    //             ),
    //             child: Column(
    //               children: [
    //                 SizedBox(height: Adaptive.h(8)),
    //                 Image.asset(
    //                   'assets/logo_conafor.png',
    //                   height: Adaptive.h(9),
    //                 ),
    //                 SizedBox(height: Adaptive.h(.4)),
    //                 Image.asset(
    //                   'assets/logo_sgibio.png',
    //                   height: Adaptive.h(10),
    //                 ),
    //                 SizedBox(height: Adaptive.h(25)),
    //                 ReactiveForm(
    //                   formGroup: form,
    //                   child: Column(
    //                     children: [
    //                       CustomReactiveTextField(
    //                         formControlName: 'email',
    //                         label: 'Correo',
    //                         icon: Icons.email_outlined,
    //                         keyboardType: TextInputType.emailAddress,
    //                         colorfill: AppTheme.backgroundT50,
    //                         validationMessages: {
    //                           ValidationMessage.required: (_) =>
    //                               'El correo es obligatorio',
    //                           ValidationMessage.email: (_) => 'Correo inválido',
    //                         },
    //                       ),

    //                       SizedBox(height: Adaptive.h(2.5)),

    //                       CustomReactiveTextField(
    //                         formControlName: 'password',
    //                         label: 'Contraseña',
    //                         icon: Icons.lock_outline,
    //                         obscureText: true,
    //                         colorfill: AppTheme.backgroundT50,
    //                         validationMessages: {
    //                           ValidationMessage.required: (_) =>
    //                               'La contraseña es obligatoria',
    //                         },
    //                       ),

    //                       SizedBox(height: Adaptive.h(7)),

    //                       SizedBox(
    //                         width: double.infinity,
    //                         height: 50,
    //                         child: AppButton(
    //                           text: 'Iniciar',
    //                           type: AppButtonType.warning,
    //                           onPressed: () {},
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //                 SizedBox(height: Adaptive.h(1.5)),
    //                 Text(
    //                   'Recuerda iniciar sesión en un lugar donde cuentes con conexión a internet, antes de salir a campo',
    //                   textAlign: TextAlign.center,
    //                   style: TextStyle(
    //                     fontSize: Adaptive.h(1.9),
    //                     color: AppTheme.primary,
    //                   ),
    //                 ),
    //                 SizedBox(height: Adaptive.h(5)),
    //               ],
    //             ).fadeInDown(),
    //           ),
    //         ),
    //       ),
    //     );
    //   },
    // );
  }
}
