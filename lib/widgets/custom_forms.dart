import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:sgibioapp/theme/app_theme.dart';

class CustomReactiveTextField extends StatelessWidget {
  final String formControlName;
  final String label;
  final IconData icon;
  final TextInputType keyboardType;
  final Map<String, String Function(Object)>? validationMessages;
  final bool obscureText;
  final Color? colorfill;

  const CustomReactiveTextField({
    super.key,
    required this.formControlName,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.validationMessages,
    this.obscureText = false,
    this.colorfill = AppTheme.background_5,
  });

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<String>(
      formControlName: formControlName,
      keyboardType: keyboardType,
      obscureText: obscureText,

      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: colorfill,
        border: UnderlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(vertical: 11),
        prefixIcon: Icon(icon),
      ),

      validationMessages: validationMessages,
    );
  }
}
