import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'native_link_wrapper.dart';

/// Shared inline documentation link with hover underline decoration (without
/// altering font weight), native browser URL preview, and client-side routing.
class InlineDocLink extends StatefulWidget {
  const InlineDocLink({
    super.key,
    required this.label,
    required this.url,
    this.onTap,
    this.baseStyle,
    this.target = LinkTarget.self,
  });

  final String label;
  final String url;
  final VoidCallback? onTap;
  final TextStyle? baseStyle;
  final LinkTarget target;

  @override
  State<InlineDocLink> createState() => _InlineDocLinkState();
}

class _InlineDocLinkState extends State<InlineDocLink> {
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveBase = widget.baseStyle ?? AppTypography.bodySmallSecondary;

    return NativeLinkWrapper(
      url: widget.url,
      target: widget.target,
      hoverNotifier: _hovered,
      onTap: widget.onTap,
      child: ValueListenableBuilder<bool>(
        valueListenable: _hovered,
        builder: (context, hovered, _) {
          return Text(
            widget.label,
            style: effectiveBase.copyWith(
              color: AppColors.accentBlue,
              decoration: hovered ? TextDecoration.underline : TextDecoration.none,
              decorationColor: AppColors.accentBlue,
            ),
          );
        },
      ),
    );
  }
}
