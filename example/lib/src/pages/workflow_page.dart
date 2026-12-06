import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../components/app_text.dart';
import '../components/inline_doc_link.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../theme/app_colors.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

class WorkflowPage extends StatelessWidget {
  const WorkflowPage({super.key, this.onNavigate});

  final ValueChanged<String>? onNavigate;

  void _handleMcpTap(BuildContext context) {
    if (onNavigate != null) {
      onNavigate!('mcp');
    } else {
      Navigator.of(context).pushNamed(AppRouter.mcp);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── "How you use it" Header with trailing rule ──
        Row(
          children: [
            const AppText(
              AppStrings.workflowHeader,
              style: AppTypography.cardTitle,
            ),
            AppDimensions.w16,
            const Expanded(
              child: Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            ),
          ],
        ),
        AppDimensions.h20,

        // ── 6 Numbered Steps List ──
        _buildStepRow(
          number: '1.',
          title: AppStrings.workflowStep1Title,
          description: AppStrings.workflowStep1Desc,
          descriptionWidget: Text.rich(
            TextSpan(
              style: AppTypography.bodyMedium,
              children: [
                const TextSpan(text: AppStrings.workflowStep1Click),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Padding(
                    padding: AppInsets.h2,
                    child: _buildMatchedLauncherIcon(),
                  ),
                ),
                const TextSpan(text: AppStrings.workflowStep1Suffix),
              ],
            ),
          ),
        ),
        AppDimensions.h12,
        _buildStepRow(
          number: '2.',
          title: AppStrings.workflowStep2Title,
          description: AppStrings.workflowStep2Desc,
        ),
        AppDimensions.h12,
        _buildStepRow(
          number: '3.',
          title: AppStrings.workflowStep3Title,
          description: AppStrings.workflowStep3Desc,
        ),
        AppDimensions.h12,
        _buildStepRow(
          number: '4.',
          title: AppStrings.workflowStep4Title,
          description: AppStrings.workflowStep4Desc,
        ),
        AppDimensions.h12,
        _buildStepRow(
          number: '5.',
          title: AppStrings.workflowStep5Title,
          description: AppStrings.workflowStep5Desc,
          descriptionWidget: Text.rich(
            TextSpan(
              style: AppTypography.bodyMedium,
              children: [
                const TextSpan(text: AppStrings.workflowStep5Click),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Padding(
                    padding: AppInsets.h2,
                    child: _buildMatchedCopyIcon(),
                  ),
                ),
                const TextSpan(text: AppStrings.workflowStep5Suffix),
              ],
            ),
          ),
        ),
        AppDimensions.h12,
        _buildStepRow(
          number: '6.',
          title: AppStrings.workflowStep6Title,
          description: AppStrings.workflowStep6Desc,
        ),
        AppDimensions.h28,

        // ── MCP Direct Quote / Callout Block ──
        Container(
          padding: AppInsets.tagRow,
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: AppColors.borderLight, width: AppDimensions.d2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  style: AppTypography.bodyMediumLoose,
                  children: [
                    const TextSpan(text: AppStrings.workflowMcpCalloutPrefix),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: InlineDocLink(
                        label: AppStrings.workflowMcpCalloutHighlight,
                        url: AppRouter.pathFor(AppRouter.mcp),
                        baseStyle: AppTypography.bodyMediumLooseAccent,
                        onTap: () => _handleMcpTap(context),
                      ),
                    ),
                    const TextSpan(
                      text: AppStrings.workflowMcpCalloutSuffix,
                    ),
                  ],
                ),
              ),
              AppDimensions.h6,
              Container(
                padding: AppInsets.h8v3,
                decoration: BoxDecoration(
                  color: AppColors.cardBackgroundAlt,
                  borderRadius: AppRadii.rounded4,
                ),
                child: const AppText(
                  AppStrings.workflowZeroCopy,
                  style: AppTypography.caption,
                ),
              ),
            ],
          ),
        ),
        AppDimensions.h48,

        // ── Autonomous Agent Execution Header with trailing rule ──
        Row(
          children: [
            const AppText(
              AppStrings.workflowAgentsHeader,
              style: AppTypography.cardTitle,
            ),
            AppDimensions.w16,
            const Expanded(
              child: Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            ),
          ],
        ),
        AppDimensions.h16,

        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppDimensions.d860),
          child: const AppText(
            AppStrings.workflowAgentsDesc,
            style: AppTypography.bodyMediumLoose,
          ),
        ),
      ],
    );
  }

  Widget _buildStepRow({
    required String number,
    required String title,
    required String description,
    Widget? descriptionWidget,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: AppDimensions.d24,
          child: AppText(
            number,
            style: AppTypography.bodyMuted,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                title,
                style: AppTypography.sectionItemTitlePrimary,
              ),
              if (descriptionWidget != null) ...[
                AppDimensions.h4,
                descriptionWidget,
              ] else if (description.isNotEmpty) ...[
                AppDimensions.h2,
                AppText(
                  description,
                  style: AppTypography.bodyMedium,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMatchedLauncherIcon() {
    return AgentationIcons.listSparkle(
      size: 14.0,
      color: AppColors.textSecondary,
    );
  }

  Widget _buildMatchedCopyIcon() {
    return AgentationIcons.copy(
      size: 13.0,
      color: AppColors.textSecondary,
    );
  }
}

typedef WorkflowSection = WorkflowPage;
