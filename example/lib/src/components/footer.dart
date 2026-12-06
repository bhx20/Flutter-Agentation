import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import 'inline_doc_link.dart';
import 'native_link_wrapper.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Breakpoints.isDesktop(context);

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColors.borderMedium,
            width: AppDimensions.d1,
          ),
        ),
      ),
      padding: isDesktop ? AppInsets.footerDesktop : AppInsets.footerMobile,
      child: Text.rich(
        TextSpan(
          style: AppTypography.legalLink,
          children: [
            const TextSpan(text: AppStrings.footerDevelopedByPrefix),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: InlineDocLink(
                label: AppStrings.demoProfileName,
                url: AppStrings.demoProfileUrl,
                baseStyle: AppTypography.legalLink,
                target: LinkTarget.blank,
              ),
            ),
            const TextSpan(text: AppStrings.footerInspiredByMiddle),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: InlineDocLink(
                label: AppStrings.agentationWebsiteLabel,
                url: AppStrings.agentationWebsiteUrl,
                baseStyle: AppTypography.legalLink,
                target: LinkTarget.blank,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef AppFooter = FooterSection;
