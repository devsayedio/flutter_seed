// toast_utility.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_seed/flutter_seed_app.dart';

import 'custom_toast.dart';
import 'debouncer.dart';

class ToastUtility {
  static final Debouncer _debouncer = Debouncer(milliseconds: 1300);

  static void showCustomToast({
    required String message,
    Duration duration = const Duration(seconds: 2),
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    double fontSize = 16.0,
    double xOffset = 0.0,
    double yOffset = 50.0,
  }) {
    _debouncer.run(() {
      final overlay = FlutterSeedApp.navigatorKey.currentState?.overlay;
      if (overlay == null || !overlay.mounted) return;

      late final OverlayEntry entry;
      entry = OverlayEntry(
        builder: (_) => CustomToast(
          message: message,
          duration: duration,
          xOffset: xOffset,
          yOffset: yOffset,
          onDismissed: () {
            entry.remove();
            entry.dispose();
          },
        ),
      );
      overlay.insert(entry);
    });
  }

  static void dispose() {
    _debouncer.dispose();
  }
}
