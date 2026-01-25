import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

enum AppSnackBarType { success, error, warning }

SnackBar appSnackBar({
  required String message,
  AppSnackBarType type = AppSnackBarType.success,
}) {
  Color background;
  switch (type) {
    case AppSnackBarType.error:
      background = AppTokens.error;
      break;
    case AppSnackBarType.warning:
      background = AppTokens.warning;
      break;
    case AppSnackBarType.success:
      background = AppTokens.success;
      break;
  }

  return SnackBar(
    content: Text(message),
    backgroundColor: background,
    behavior: SnackBarBehavior.floating,
  );
}
