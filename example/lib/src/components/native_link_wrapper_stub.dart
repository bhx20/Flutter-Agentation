import 'package:flutter/widgets.dart';

/// Builds a non-web clickable wrapper when `dart:js_interop` is unavailable.
Widget buildPlatformLink({
  required String url,
  required bool isBlank,
  required Widget child,
  VoidCallback? onTap,
  ValueNotifier<bool>? hoverNotifier,
}) {
  return GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: child,
  );
}
