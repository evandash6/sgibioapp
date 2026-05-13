import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:sgibio_appv1/theme/app_theme.dart';
import 'package:sgibio_appv1/services/network_service.dart';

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
    checkInternet();
  }

  Future<void> checkInternet() async {
    final result = await NetworkService.hasInternet();
    if (!mounted) return;
    setState(() {
      isOnline = result;
    });
  }

  late String texto = (!isOnline) ? 'Sin internet' : 'Entrar';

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
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/fondo.png'),
              fit: BoxFit.cover,
              alignment: Alignment.bottomLeft,
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(left: 25, right: 20),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Image.asset('assets/logo_conafor.png', height: 46),
                const SizedBox(height: 20),
                Image.asset('assets/logo_sgibio.png', height: 65),
                const SizedBox(height: 50),
                const Text(
                  'SGIBIO Móvil',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Times',
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 100),
                const Text(
                  'Ingresa tu correo electrónico y contraseña para iniciar sesión',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: AppTheme.textPrimary),
                ),
                const SizedBox(height: 30),
                ReactiveForm(
                  formGroup: form,
                  child: Column(
                    children: [
                      ReactiveTextField<String>(
                        formControlName: 'email',
                        decoration: InputDecoration(
                          labelText: 'Correo',
                          filled: true,
                          fillColor: AppTheme.background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          prefixIcon: Icon(Icons.email_outlined),
                        ),

                        validationMessages: {
                          ValidationMessage.required: (_) =>
                              'El correo es obligatorio',
                          ValidationMessage.email: (_) => 'Correo inválido',
                        },
                      ),

                      const SizedBox(height: 20),

                      ReactiveTextField<String>(
                        formControlName: 'password',
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          filled: true,
                          fillColor: AppTheme.background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                        validationMessages: {
                          ValidationMessage.required: (_) =>
                              'La contraseña es obligatoria',
                          ValidationMessage.minLength: (_) =>
                              'Mínimo 6 caracteres',
                        },
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.warning,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          onPressed: () {
                            if (form.valid) {
                              print(form.value);
                            } else {
                              form.markAllAsTouched();
                            }
                          },

                          child: Text(
                            texto,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50),
                const Text(
                  'Recuerda iniciar sesión en un lugar donde cuentes con conexión a internet, antes de salir a campo',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 70),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
