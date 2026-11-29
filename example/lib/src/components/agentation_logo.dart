import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Renders the official Flutter Agentation brand logo using the project's
/// native JetBrains Mono monospace font with refined semi-bold typography.
class AgentationLogo extends StatelessWidget {
  const AgentationLogo({
    super.key,
    this.height = 18.0,
    this.fontSize,
  });

  /// Height reference of the logo in logical pixels.
  final double height;

  /// Optional explicit font size override in logical pixels.
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final effectiveFontSize = fontSize ?? (height * 0.95);

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text.rich(
        TextSpan(
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontFamilyFallback: AppTypography.fontMonoFallback,
            fontSize: effectiveFontSize,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
            height: 1.15,
          ),
          children: const [
            TextSpan(
              text: 'Flutter',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textHeadingDark,
              ),
            ),
            TextSpan(
              text: ' ',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: 'Agentation',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.accentBlue,
              ),
            ),
          ],
        ),
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.visible,
        semanticsLabel: 'Flutter Agentation',
      ),
    );
  }
}
