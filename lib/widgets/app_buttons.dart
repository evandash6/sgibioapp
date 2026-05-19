import 'package:flutter/material.dart' hide Size;

enum AppButtonType { primary, secondary, danger, warning, success }

class AppButton extends StatelessWidget {
  final String text;
  final double? textsize;
  final VoidCallback? onPressed;
  final Color color;
  final bool loading;

  const AppButton({
    super.key,
    required this.text,
    this.textsize = 14,
    required this.onPressed,
    this.color = Colors.black,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: loading ? null : onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        textStyle: TextStyle(fontSize: textsize),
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
