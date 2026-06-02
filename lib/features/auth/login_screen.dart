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
    return Sizer(
      builder: (BuildContext p1, Orientation p2, ScreenType p3) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset('assets/fondo.png', fit: BoxFit.cover),
              ),

              SafeArea(
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Image.asset('assets/nubes.png'),
                    ),

                    Positioned(
                      top: Adaptive.h(10),
                      left: Adaptive.w(11),
                      width: Adaptive.w(80),
                      child: Image.asset('assets/logo_conafor.png'),
                    ),

                    Positioned(
                      top: Adaptive.h(23),
                      left: Adaptive.w(14),
                      width: Adaptive.w(80),
                      child: Image.asset('assets/logo_sgibio.png'),
                    ),

                    AnimatedPositioned(
                      duration: const Duration(seconds: 2),
                      curve: Curves.easeOutCubic,
                      top: showLoginForm ? Adaptive.h(28) : Adaptive.h(55),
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
                                        showLoginForm
                                            ? 'CREDENCIALES'
                                            : 'INGRESAR',
                                        style: TextStyle(
                                          color: AppTheme.warning,
                                          fontSize: 20,
                                        ),
                                      ),
                                      Icon(
                                        showLoginForm
                                            ? Icons.arrow_drop_up
                                            : Icons.arrow_drop_down,
                                        color: AppTheme.primary,
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 20),

                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 250),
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
                                                  keyboardType: TextInputType
                                                      .emailAddress,
                                                  colorfill:
                                                      AppTheme.backgroundT50,
                                                  validationMessages: {
                                                    ValidationMessage
                                                        .required: (_) =>
                                                        'El correo es obligatorio',
                                                    ValidationMessage.email:
                                                        (_) =>
                                                            'Correo inválido',
                                                  },
                                                ),

                                                SizedBox(
                                                  height: Adaptive.h(2.5),
                                                ),

                                                CustomReactiveTextField(
                                                  formControlName: 'password',
                                                  label: 'Contraseña',
                                                  icon: Icons.lock_outline,
                                                  obscureText: true,
                                                  colorfill:
                                                      AppTheme.backgroundT50,
                                                  validationMessages: {
                                                    ValidationMessage
                                                        .required: (_) =>
                                                        'La contraseña es obligatoria',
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
                                  text: showLoginForm
                                      ? 'Iniciar sesión'
                                      : 'Entrar',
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
            ],
          ),
        );
      },
    );
  }
}
