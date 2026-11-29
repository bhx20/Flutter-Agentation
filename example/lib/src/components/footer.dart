import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../theme/app_insets.dart';
import '../theme/app_typography.dart';
import '../theme/app_colors.dart';
import '../utils/breakpoints.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Breakpoints.isDesktop(context);

    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.borderMedium, width: AppDimensions.d1)),
      ),
      padding: isDesktop ? AppInsets.footerDesktop : AppInsets.footerMobile,
      child: const Text(
        'made by sanket kalathiya',
        style: AppTypography.legalLink,
      ),
    );
  }
}

typedef AppFooter = FooterSection;
