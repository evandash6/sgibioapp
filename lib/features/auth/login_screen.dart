import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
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
  bool showLoginForm = false;

  final form = FormGroup({
    'email': FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    'password': FormControl<String>(
      validators: [Validators.required, Validators.minLength(6)],
    ),
    'recordarme': FormControl<bool>(value: false),
  });

  @override
  void initState() {
    super.initState();
    // checkInternet();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    return Sizer(
      builder: (BuildContext p1, Orientation p2, ScreenType p3) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/fondo.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                //NUBES
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/nubes.png',
                  ).fadeIn(duration: const Duration(seconds: 2)),
                ),
                //LOGO CONAFOR
                Positioned(
                  top: Adaptive.h(10),
                  left: Adaptive.w(11),
                  width: Adaptive.w(80),
                  child: Image.asset('assets/logo_conafor.png').fadeInUp(
                    delay: const Duration(seconds: 1),
                    duration: const Duration(seconds: 2),
                  ),
                ),
                //LOGO SGIBIO
                Positioned(
                  top: Adaptive.h(23),
                  left: Adaptive.w(14),
                  width: Adaptive.w(80),
                  child: Image.asset('assets/logo_sgibio.png').fadeInUp(
                    delay: const Duration(milliseconds: 1500),
                    duration: const Duration(seconds: 2),
                  ),
                ),

                AnimatedPositioned(
                  duration: const Duration(seconds: 1),
                  curve: Curves.easeOutCubic,
                  top: showLoginForm
                      ? isKeyboardOpen
                            ? Adaptive.h(3)
                            : Adaptive.h(35)
                      : Adaptive.h(60),
                  left: 0,
                  right: 0,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/bottom.png',
                        width: Adaptive.w(100),
                        fit: BoxFit.cover,
                      ),

                      Positioned(
                        top: Adaptive.h(13),
                        left: 25,
                        right: 25,
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  showLoginForm = !showLoginForm;
                                });
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    showLoginForm ? 'CREDENCIALES' : 'INGRESAR',
                                    style: TextStyle(
                                      color: AppTheme.warning,
                                      fontSize: 20,
                                    ),
                                  ),
                                  Icon(
                                    showLoginForm
                                        ? Icons.arrow_drop_down
                                        : Icons.arrow_drop_up,
                                    color: AppTheme.primary,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 550),
                              switchInCurve: Curves.easeOut,
                              switchOutCurve: Curves.easeIn,
                              child: showLoginForm
                                  ? FadeInDown(
                                      key: const ValueKey('login-form'),
                                      duration: const Duration(
                                        milliseconds: 350,
                                      ),
                                      from: 20,
                                      child: ReactiveForm(
                                        formGroup: form,
                                        child: Column(
                                          children: [
                                            CustomReactiveTextField(
                                              formControlName: 'email',
                                              label: 'Correo',
                                              icon: Icons.email_outlined,
                                              keyboardType:
                                                  TextInputType.emailAddress,
                                              colorfill: AppTheme.backgroundT50,
                                              validationMessages: {
                                                ValidationMessage
                                                    .required: (_) =>
                                                    'El correo es obligatorio',
                                                ValidationMessage.email: (_) =>
                                                    'Correo inválido',
                                              },
                                            ),

                                            SizedBox(height: Adaptive.h(2.5)),

                                            CustomReactiveTextField(
                                              formControlName: 'password',
                                              label: 'Contraseña',
                                              icon: Icons.lock_outline,
                                              obscureText: true,
                                              colorfill: AppTheme.backgroundT50,
                                              validationMessages: {
                                                ValidationMessage
                                                    .required: (_) =>
                                                    'La contraseña es obligatoria',
                                                ValidationMessage
                                                    .minLength: (_) =>
                                                    'La contraseña debe tener al menos 6 caracteres',
                                              },
                                            ),

                                            CustomReactiveSwitch(
                                              formControlName: 'recordarme',
                                              label: 'Recordar usuario',
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : const SizedBox(
                                      key: ValueKey('empty-form'),
                                      height: 0,
                                    ),
                            ),

                            const SizedBox(height: 20),

                            AppButton(
                              text: showLoginForm ? 'Iniciar sesión' : 'Entrar',
                              textSize: 18,
                              onPressed: () {
                                if (!showLoginForm) {
                                  setState(() {
                                    showLoginForm = true;
                                  });
                                } else {
                                  form.markAllAsTouched();

                                  if (form.invalid) {
                                    return;
                                  }

                                  final email =
                                      form.control('email').value as String;
                                  final password =
                                      form.control('password').value as String;
                                  final recordarme =
                                      form.control('recordarme').value
                                          as bool? ??
                                      false;

                                  debugPrint(email);
                                  debugPrint(password);
                                  debugPrint(recordarme.toString());
                                }
                              },
                              type: showLoginForm
                                  ? AppButtonType.warning
                                  : AppButtonType.primary,
                            ),

                            const SizedBox(height: 20),

                            Text(
                              showLoginForm
                                  ? ''
                                  : 'Recuerda ingresar sesion al menos una vez, antes de salir a campo.',
                              textAlign: TextAlign.start,
                              style: TextStyle(color: AppTheme.primary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
