import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:sgibioapp/app/theme.dart';
import 'package:sizer/sizer.dart';

enum AppAlertType { info, success, error, warning }

class AppAlerts {
  static Future<void> info(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return _showAlert(
      context,
      type: AppAlertType.info,
      title: title,
      message: message,
    );
  }

  static Future<void> success(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return _showAlert(
      context,
      type: AppAlertType.success,
      title: title,
      message: message,
    );
  }

  static Future<void> error(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return _showAlert(
      context,
      type: AppAlertType.error,
      title: title,
      message: message,
    );
  }

  static Future<void> warning(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return _showAlert(
      context,
      type: AppAlertType.warning,
      title: title,
      message: message,
    );
  }

  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Aceptar',
    String cancelText = 'Cancelar',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.help_outline, color: AppTheme.blue, size: 38),
              SizedBox(height: Adaptive.h(1)),
              Text(title, style: TextStyle(fontSize: 23)),
            ],
          ),
          content: Text(message),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondary,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(cancelText),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(confirmText),
                ),
              ],
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  static Future<void> _showAlert(
    BuildContext context, {
    required AppAlertType type,
    required String title,
    required String message,
  }) {
    final config = _getAlertConfig(type);

    return showDialog<void>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(config.icon, color: config.color, size: 38),
              SizedBox(height: Adaptive.h(1)),
              Text(title, style: TextStyle(fontSize: 23)),
            ],
          ),
          content: Text(message),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: config.color,
                foregroundColor: Colors.white,
              ),
              child: const Text('Aceptar'),
            ),
          ],
        ).elasticIn(duration: Duration(seconds: 2));
      },
    );
  }

  static _AppAlertConfig _getAlertConfig(AppAlertType type) {
    switch (type) {
      case AppAlertType.info:
        return _AppAlertConfig(icon: Icons.info_outline, color: AppTheme.info);
      case AppAlertType.success:
        return _AppAlertConfig(
          icon: Icons.check_circle_outline,
          color: AppTheme.success,
        );
      case AppAlertType.error:
        return _AppAlertConfig(
          icon: Icons.error_outline,
          color: AppTheme.danger,
        );
      case AppAlertType.warning:
        return _AppAlertConfig(
          icon: Icons.warning_amber_outlined,
          color: AppTheme.warning,
        );
    }
  }
}

class _AppAlertConfig {
  final IconData icon;
  final Color color;

  const _AppAlertConfig({required this.icon, required this.color});
}
