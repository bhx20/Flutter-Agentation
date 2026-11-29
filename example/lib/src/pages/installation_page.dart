import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../constants/app_strings.dart';
import '../theme/app_insets.dart';
import '../theme/app_colors.dart';
import 'package:flutter_agentation/flutter_agentation.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import '../components/code_snippet_box.dart';

class InstallationPage extends StatelessWidget {
  const InstallationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header (Official Agentation Style)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.installTitle,
              style: isMobile ? AppTypography.displayMobile : AppTypography.display,
            ),
            AppDimensions.h10,
            Text(
              AppStrings.installHeadline,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h12,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: Text(
                AppStrings.installLead,
                style: isMobile ? AppTypography.body : AppTypography.lead,
              ),
            ),
          ],
        ),
        AppDimensions.h28,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),

        // Single Column Flow for Installation Steps & Security Notes
        Padding(
          padding: AppInsets.v24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCard1(context),
              AppDimensions.h32,
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              AppDimensions.h32,
              _buildCard2(context),
              AppDimensions.h32,
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              AppDimensions.h32,
              _buildCard3(context),
              AppDimensions.h32,
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              AppDimensions.h32,
              _buildCard4(context),
              AppDimensions.h32,
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              AppDimensions.h32,
              _buildRequirementsSection(),
              AppDimensions.h32,
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              AppDimensions.h32,
              _buildSecuritySection(),
            ],
          ),
        ),
        // Removed duplicate bottom divider (handled cleanly by parent/footer)
      ],
    );
  }

  Widget _buildCard1(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.installStep1Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep1Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,

        _buildSnippet(
          context,
          label: AppStrings.installStep1CliLabel,
          code: AppStrings.installStep1CliCode,
        ),
        AppDimensions.h12,
        _buildSnippet(
          context,
          label: AppStrings.installStep1YamlLabel,
          code: AppStrings.installStep1YamlCode,
        ),
      ],
    );
  }

  Widget _buildCard2(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.installStep2Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep2Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,

        _buildSnippet(
          context,
          label: AppStrings.installStep2File,
          code: AppStrings.installStep2Snippet,
        ),
        AppDimensions.h10,

        // Note text without outer box or bullet
        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: RichText(
            text: TextSpan(
              style: AppTypography.captionSecondaryLoose,
              children: [
                TextSpan(
                  text: '${AppStrings.installStep2NoteLabel} ',
                  style: AppTypography.captionSecondaryLoose.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const TextSpan(
                  text: AppStrings.installStep2NoteBody,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard3(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.installStep3Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep3Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h24,

        // 1. Register the MCP server
        const Text(AppStrings.installStep3Sub1Title, style: AppTypography.sectionItemTitle),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep3Sub1Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          context,
          label: AppStrings.installStep3Sub1CliLabel,
          code: AppStrings.installStep3Sub1CliCode,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.installStep3Sub1Note,
          style: AppTypography.captionTertiary,
        ),
        AppDimensions.h24,

        // 2. Verify setup
        const Text(AppStrings.installStep3Sub2Title, style: AppTypography.sectionItemTitle),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep3Sub2Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          context,
          label: AppStrings.installStep3Sub2CliLabel,
          code: AppStrings.installStep3Sub2CliCode,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.installStep3Sub2Note,
          style: AppTypography.captionTertiary,
        ),
        AppDimensions.h24,

        // 3. Connect the component
        const Text(AppStrings.installStep3Sub3Title, style: AppTypography.sectionItemTitle),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep3Sub3Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          context,
          label: 'lib/main.dart',
          code: AppStrings.installStep3Sub3Code,
        ),
        AppDimensions.h10,
        const Text(
          AppStrings.installStep3Sub3SyncNote,
          style: AppTypography.captionSecondaryLoose,
        ),
        AppDimensions.h16,

        // Protocol synchronization characteristics
        _buildCleanScaffoldItem(
          AppStrings.installFeatureLocalFirstTitle,
          AppStrings.installFeatureLocalFirstDesc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installFeatureSessionTitle,
          AppStrings.installFeatureSessionDesc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installFeatureNoDupesTitle,
          AppStrings.installFeatureNoDupesDesc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installFeatureAuthorityTitle,
          AppStrings.installFeatureAuthorityDesc,
        ),
      ],
    );
  }

  Widget _buildCard4(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.installStep4Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.installStep4Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,

        _buildSnippet(
          context,
          label: AppStrings.installStep4CliLabel,
          code: AppStrings.installStep4CliCode,
        ),
        AppDimensions.h14,

        const Text(
          AppStrings.installStep4ToolbarDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,

        // Shortcut info without outer box
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: AgentationIcons.listSparkle(
                  size: AppDimensions.d16,
                  color: AppColors.textSecondary,
                ),
              ),
              AppDimensions.w10,
              const Expanded(
                child: Text(
                  AppStrings.installStep4ShortcutText,
                  style: AppTypography.captionDark,
                ),
              ),
            ],
          ),
        ),
        AppDimensions.h20,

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
                    color: AppColors.accentGreen,
                    shape: BoxShape.circle,
                  ),
                ),
                AppDimensions.w7,
                const Text(
                  AppStrings.quickstartStep4LiveSse,
                  style: AppTypography.captionTertiary,
                ),
              ],
            ),
            const Text(
              AppStrings.quickstartStep4Localhost,
              style: AppTypography.codeSmallTertiary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRequirementsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.installRequirementsHeader, style: AppTypography.h3),
        AppDimensions.h14,
        _buildCleanScaffoldItem(
          AppStrings.installReq1Title,
          AppStrings.installReq1Desc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installReq2Title,
          AppStrings.installReq2Desc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installReq3Title,
          AppStrings.installReq3Desc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installReq4Title,
          AppStrings.installReq4Desc,
        ),
      ],
    );
  }

  Widget _buildSecuritySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.installSecurityHeader, style: AppTypography.h3),
        AppDimensions.h8,
        const Text(
          AppStrings.installSecurityIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        _buildCleanScaffoldItem(
          AppStrings.installSec1Title,
          AppStrings.installSec1Desc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installSec2Title,
          AppStrings.installSec2Desc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installSec3Title,
          AppStrings.installSec3Desc,
        ),
        _buildCleanScaffoldItem(
          AppStrings.installSec4Title,
          AppStrings.installSec4Desc,
        ),
      ],
    );
  }

  Widget _buildCleanScaffoldItem(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 7.0, right: 10.0),
            width: AppDimensions.d5,
            height: AppDimensions.d5,
            decoration: const BoxDecoration(
              color: AppColors.textTertiary,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.bodySmallSecondary.copyWith(height: 1.5),
                children: [
                  TextSpan(
                    text: title,
                    style: AppTypography.codeSmallDarkBold,
                  ),
                  const TextSpan(text: '  —  '),
                  TextSpan(
                    text: desc,
                    style: AppTypography.bodySmallSecondary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSnippet(BuildContext context, {required String label, required String code}) {
    return CodeSnippetBox(
      label: label,
      code: code,
    );
  }
}

typedef QuickstartSection = InstallationPage;
