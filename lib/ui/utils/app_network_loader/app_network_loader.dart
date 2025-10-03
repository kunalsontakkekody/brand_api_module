import 'package:brand_module_assignment/ui/utils/screen_routes/screen_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class AppNetworkLoader {
  static bool _isDialogVisible = false;

  static Future<void> showAppNetworkLoader() async {
    final BuildContext? context = ScreenRoutes.navKey.currentContext;
    if (context == null) {
      return;
    }
    _isDialogVisible = true;
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return const Center(child: CircularProgressIndicator());
      },
    );
    _isDialogVisible = false;
  }

  static void removeLoader() {
    if (_isDialogVisible) {
      ScreenRoutes.navKey.currentState?.pop();
    }
  }
}
