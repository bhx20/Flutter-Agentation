import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../constants/app_strings.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import 'package:flutter_agentation/flutter_agentation.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import 'try_it_section.dart';

class CodeMappingPage extends StatelessWidget {
  const CodeMappingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── 1. Spatial Telemetry & Deterministic Resolution Header ──
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: AppDimensions.d16,
          runSpacing: AppDimensions.d8,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.codeMappingOverline,
                  style: AppTypography.overline,
                ),
                AppDimensions.h6,
                Text(
                  AppStrings.codeMappingTitle,
                  style: isMobile ? AppTypography.h3 : AppTypography.h2,
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d480),
              child: const Text(
                AppStrings.codeMappingSubtitle,
                style: AppTypography.bodyMedium,
              ),
            ),
          ],
        ),
        AppDimensions.h24,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h28,

        // ── 2. Feature Bullets (Clean & Uncongested, No Card Boxes) ──
        _buildFeatureBullets(),
        AppDimensions.h32,

        // ── 3. Direct Comparison (WITHOUT vs WITH Flutter Agentation, Single Column) ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWithoutAgentation(),
            AppDimensions.h24,
            const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            AppDimensions.h24,
            _buildWithAgentation(),
          ],
        ),
        AppDimensions.h48,

        // ── 4. Try It & Animation Pause Demo (Placed ABOVE Bidirectional Agent Dialogue) ──
        const TryItSection(),
        AppDimensions.h48,

        // ── 5. Bidirectional Agent Dialogue Header ──
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: AppDimensions.d16,
          runSpacing: AppDimensions.d8,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.codeMappingLoopOverline,
                  style: AppTypography.overline,
                ),
                AppDimensions.h6,
                Text(
                  AppStrings.codeMappingLoopTitle,
                  style: isMobile ? AppTypography.h3 : AppTypography.h2,
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d440),
              child: const Text(
                AppStrings.codeMappingLoopSubtitle,
                style: AppTypography.bodyMedium,
              ),
            ),
          ],
        ),
        AppDimensions.h24,

        // ── 6. 4-Step Vertical Process Flow ──
        _buildLoopStep(1, AppStrings.codeMappingLoop1Label, AppStrings.codeMappingLoop1Title, AppStrings.codeMappingLoop1Desc, isLast: false),
        _buildLoopStep(2, AppStrings.codeMappingLoop2Label, AppStrings.codeMappingLoop2Title, AppStrings.codeMappingLoop2Desc, isLast: false),
        _buildLoopStep(3, AppStrings.codeMappingLoop3Label, AppStrings.codeMappingLoop3Title, AppStrings.codeMappingLoop3Desc, isLast: false),
        _buildLoopStep(4, AppStrings.codeMappingLoop4Label, AppStrings.codeMappingLoop4Title, AppStrings.codeMappingLoop4Desc, isLast: true),
        AppDimensions.h16,

        // ── 7. Bottom Info Note ──
        Row(
          children: [
            AgentationIcons.help(size: AppDimensions.d15, color: AppColors.textTertiary),
            AppDimensions.w8,
            const Flexible(
              child: Text(
                AppStrings.codeMappingNote,
                style: AppTypography.bodySmallTertiary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureBullets() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFeatureBullet(
          title: AppStrings.codeMappingFeature1Title,
          description: AppStrings.codeMappingFeature1Desc,
        ),
        AppDimensions.h12,
        _buildFeatureBullet(
          title: AppStrings.codeMappingFeature2Title,
          description: AppStrings.codeMappingFeature2Desc,
        ),
        AppDimensions.h12,
        _buildFeatureBullet(
          title: AppStrings.codeMappingFeature3Title,
          description: AppStrings.codeMappingFeature3Desc,
        ),
        AppDimensions.h12,
        _buildFeatureBullet(
          title: AppStrings.codeMappingFeature4Title,
          description: AppStrings.codeMappingFeature4Desc,
        ),
      ],
    );
  }

  Widget _buildFeatureBullet({
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 7, right: 10),
          width: AppDimensions.d6,
          height: AppDimensions.d6,
          decoration: const BoxDecoration(
            color: AppColors.accentBlue,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTypography.bodyMedium.copyWith(
                height: 1.5,
                fontSize: 13.5,
              ),
              children: [
                TextSpan(
                  text: '$title: ',
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                  ),
                ),
                TextSpan(
                  text: description,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWithoutAgentation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppDimensions.d8,
          runSpacing: AppDimensions.d4,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppDimensions.d7,
                  height: AppDimensions.d7,
                  decoration: const BoxDecoration(
                    color: AppColors.accentRedMedium,
                    shape: BoxShape.circle,
                  ),
                ),
                AppDimensions.w8,
                const Flexible(
                  child: Text(
                    AppStrings.codeMappingWithoutTitle,
                    style: AppTypography.badgeSmallRed,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Text(
              AppStrings.codeMappingWithoutPromptBadge,
              style: AppTypography.captionMuted,
            ),
          ],
        ),
        AppDimensions.h12,
        const Text(
          AppStrings.codeMappingWithoutBody,
          style: AppTypography.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildWithAgentation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppDimensions.d8,
          runSpacing: AppDimensions.d4,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppDimensions.d7,
                  height: AppDimensions.d7,
                  decoration: const BoxDecoration(
                    color: AppColors.accentBlue,
                    shape: BoxShape.circle,
                  ),
                ),
                AppDimensions.w8,
                const Flexible(
                  child: Text(
                    AppStrings.codeMappingWithTitle,
                    style: AppTypography.badgeSmallSpaced,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Text(
              AppStrings.codeMappingWithSourceBadge,
              style: AppTypography.badgeSmallSemiBold,
            ),
          ],
        ),
        AppDimensions.h12,
        RichText(
          text: TextSpan(
            style: AppTypography.bodyMedium,
            children: [
              const TextSpan(text: AppStrings.codeMappingWithBodyPrefix),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Container(
                  padding: AppInsets.h5v2,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackgroundAlt,
                    borderRadius: AppRadii.rounded4,
                    border: Border.all(color: AppColors.borderSubtle),
                  ),
                  child: const Text(
                    AppStrings.codeMappingWithBodyTag,
                    style: AppTypography.codeSmallDarkBold,
                  ),
                ),
              ),
              const TextSpan(text: AppStrings.codeMappingWithBodySuffix),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLoopStep(int number, String label, String title, String desc, {required bool isLast}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: number circle + connector line
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderSubtle),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$number',
                    style: AppTypography.overlineMini.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      color: AppColors.borderSubtle,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Right: label + title + desc
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(label, style: AppTypography.overlineMini),
                  const SizedBox(height: 6),
                  Text(title, style: AppTypography.cardTitleSmall),
                  const SizedBox(height: 4),
                  Text(desc, style: AppTypography.bodySmallTertiary.copyWith(height: 1.4)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

typedef CodeMappingSection = CodeMappingPage;
