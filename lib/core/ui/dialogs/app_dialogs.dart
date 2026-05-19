import 'package:flutter/material.dart';
import 'package:sgibioapp/theme/app_theme.dart';

class AppDialogs {
  const AppDialogs._();

  static Future<void> success(
    BuildContext context,
    String titulo,
    String message, [
    String txtboton = 'Aceptar',
  ]) async => await showDialog(
    context: context,
    builder: (context) {
      return Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 80),

              const SizedBox(height: 12),

              Text(
                titulo,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.none,
                  color: AppTheme.textSecondary,
                ),
              ),

              SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  decoration: TextDecoration.none,
                  color: AppTheme.textSecondary,
                ),
              ),
              SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(txtboton, style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  static Future<void> error(
    BuildContext context,
    String titulo,
    String message, [
    String txtboton = 'Aceptar',
  ]) async => await showDialog(
    context: context,
    builder: (context) {
      return Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cancel, color: AppTheme.danger, size: 80),
              const SizedBox(height: 12),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: AppTheme.textSecondary,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(txtboton),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  static Future<void> warning(
    BuildContext context,
    String titulo,
    String message, [
    String txtboton = 'Aceptar',
  ]) async => await showDialog(
    context: context,
    builder: (context) {
      return Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_amber, color: Colors.orange, size: 80),
              const SizedBox(height: 12),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  decoration: TextDecoration.none,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(txtboton, style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  static Future<void> info(
    BuildContext context,
    String titulo,
    String message, [
    String txtboton = 'Aceptar',
  ]) async => await showDialog(
    context: context,
    builder: (context) {
      return Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info, color: Colors.lightBlue, size: 80),
              const SizedBox(height: 12),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  decoration: TextDecoration.none,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(txtboton, style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  static Future<bool> confirm(
    BuildContext context,
    String titulo,
    String message, [
    String txtSi = 'Sí',
    String txtNo = 'No',
  ]) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // const Icon(
                //   Icons.help_outline,
                //   color: AppTheme.secondary,
                //   size: 80,
                // ),
                SizedBox(
                  child: Text(
                    titulo,
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 16,
                      decoration: TextDecoration.none,
                      fontFamily: 'Arial',
                    ),
                  ),
                ),
                Divider(color: Colors.grey),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    decoration: TextDecoration.none,
                    color: AppTheme.textSecondary,
                    fontFamily: 'Arial',
                  ),
                ),
                const SizedBox(height: 26),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.warning,
                        ),
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(txtNo),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                        ),
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(txtSi),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    return result ?? false;
  }
}
