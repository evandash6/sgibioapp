import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:sgibioapp/app/theme.dart';

class CustomReactiveSwitch extends StatelessWidget {
  final String formControlName;
  final String label;
  final Map<String, String Function(Object)>? validationMessages;

  const CustomReactiveSwitch({
    super.key,
    required this.formControlName,
    required this.label,
    this.validationMessages,
  });

  @override
  Widget build(BuildContext context) {
    return ReactiveFormField<bool, bool>(
      formControlName: formControlName,
      validationMessages: validationMessages,
      builder: (field) {
        final value = field.value ?? false;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                field.didChange(!value);
              },
              child: Row(
                children: [
                  ReactiveSwitch(
                    formControlName: formControlName,
                    activeColor: AppTheme.blue,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: AppTheme.primary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (field.errorText != null)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 4),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
