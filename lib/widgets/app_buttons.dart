import 'dart:ffi';

import 'package:flutter/material.dart' hide Size;
import 'package:sgibioapp/theme/app_theme.dart';

enum AppButtonType { primary, secondary, danger, warning }

class AppButton extends StatelessWidget {
  final String text;
  final Double? textsize;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool loading;

  const AppButton({
    super.key,
    required this.text,
    this.textsize,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.loading = false,
  });

  Color getBackgroundColor() {
    switch (type) {
      case AppButtonType.primary:
        return AppTheme.primary;

      case AppButtonType.secondary:
        return Colors.grey;

      case AppButtonType.danger:
        return Colors.red;

      case AppButtonType.warning:
        return AppTheme.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: loading ? null : onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: getBackgroundColor(),
        textStyle: TextStyle(fontSize: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      child: loading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(text),
    );
  }
}
