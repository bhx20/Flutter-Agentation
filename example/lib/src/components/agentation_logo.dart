import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_dimensions.dart';

/// Renders the Flutter Agentation brand logo from [AppStrings.logoAssetPath].
class AgentationLogo extends StatelessWidget {
  const AgentationLogo({
    super.key,
    this.height = AppDimensions.d24,
    this.alignment = Alignment.centerLeft,
  });

  /// Target height of the logo in logical pixels.
  final double height;

  /// Alignment of the logo inside its bounding box.
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: Image.asset(
        AppStrings.logoAssetPath,
        height: height,
        fit: BoxFit.contain,
        alignment: alignment,
        filterQuality: FilterQuality.high,
        isAntiAlias: true,
        semanticLabel: AppStrings.appTitle,
      ),
    );
  }
}
