import 'package:flutter/material.dart';

import '../../../app/theme/theme.dart';
import '../buttons/app_button.dart';

class AppDialog {
  AppDialog._();

  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,

    String confirmText = 'OK',
    String? cancelText,

    VoidCallback? onConfirm,
    VoidCallback? onCancel,

    bool barrierDismissible = true,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) {
        return AlertDialog(
          title: Text(title),

          content: Text(message),

          actionsPadding: AppInsets.dialog,

          actions: [
            if (cancelText != null)
              AppButton.text(
                text: cancelText,
                isExpanded: false,
                onPressed: () {
                  Navigator.pop(context, false);
                  onCancel?.call();
                },
              ),

            AppButton.filled(
              text: confirmText,
              isExpanded: false,
              onPressed: () {
                Navigator.pop(context, true);
                onConfirm?.call();
              },
            ),
          ],
        );
      },
    );
  }
}