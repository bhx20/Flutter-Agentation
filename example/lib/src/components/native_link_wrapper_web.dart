import 'dart:js_interop';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
// ignore: depend_on_referenced_packages
import 'package:web/web.dart' as web;

/// Builds a transparent native HTML `<a>` overlay for browser URL previews
/// and native link semantics on Flutter Web.
Widget buildPlatformLink({
  required String url,
  required bool isBlank,
  required Widget child,
  VoidCallback? onTap,
  ValueNotifier<bool>? hoverNotifier,
}) {
  return Stack(
    fit: StackFit.passthrough,
    children: [
      child,
      Positioned.fill(
        child: HtmlElementView.fromTagName(
          key: ValueKey('native-link-$url-${isBlank ? 'blank' : 'self'}'),
          tagName: 'a',
          hitTestBehavior: PlatformViewHitTestBehavior.opaque,
          onElementCreated: (Object element) {
            try {
              final anchor = element as web.HTMLAnchorElement;
              anchor.href = url;
              if (isBlank) {
                anchor.target = '_blank';
                anchor.rel = 'noopener noreferrer';
              } else {
                anchor.target = '_self';
              }
              anchor.style
                ..display = 'block'
                ..width = '100%'
                ..height = '100%'
                ..cursor = 'pointer'
                ..opacity = '0';

              anchor.addEventListener(
                'click',
                (web.MouseEvent event) {
                  if (!isBlank) {
                    event.preventDefault();
                  }
                  onTap?.call();
                }.toJS,
              );

              anchor.addEventListener(
                'mouseenter',
                (web.MouseEvent event) {
                  hoverNotifier?.value = true;
                }.toJS,
              );

              anchor.addEventListener(
                'mouseleave',
                (web.MouseEvent event) {
                  hoverNotifier?.value = false;
                }.toJS,
              );
            } catch (_) {}
          },
        ),
      ),
    ],
  );
}
