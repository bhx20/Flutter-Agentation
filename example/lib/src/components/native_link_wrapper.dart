import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'native_link_wrapper_stub.dart'
    if (dart.library.js_interop) 'native_link_wrapper_web.dart' as platform;

enum LinkTarget { blank, self }

class NativeLinkWrapper extends StatelessWidget {
  const NativeLinkWrapper({
    super.key,
    required this.url,
    required this.child,
    this.target = LinkTarget.blank,
    this.tooltip,
    this.onTap,
    this.hoverNotifier,
  });

  final String url;
  final Widget child;
  final LinkTarget target;
  final String? tooltip;
  final VoidCallback? onTap;
  final ValueNotifier<bool>? hoverNotifier;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return child;

    final isBlank = target == LinkTarget.blank;
    final Widget content = kIsWeb
        ? platform.buildPlatformLink(
            url: url,
            isBlank: isBlank,
            onTap: onTap,
            hoverNotifier: hoverNotifier,
            child: child,
          )
        : GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: child,
          );

    Widget result = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        hoverNotifier?.value = true;
      },
      onExit: (_) {
        hoverNotifier?.value = false;
      },
      child: content,
    );

    if (tooltip != null) {
      result = Tooltip(
        message: tooltip!,
        waitDuration: const Duration(milliseconds: 400),
        child: result,
      );
    }

    return SelectionContainer.disabled(child: result);
  }
}
