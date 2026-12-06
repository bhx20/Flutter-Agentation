import 'package:flutter/material.dart';

import '../components/app_icons.dart';
import '../components/code_snippet_box.dart';
import '../components/native_link_wrapper.dart';
import '../components/segmented_tab_bar.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Documentation page covering the actual Flutter Agentation output formats:
/// CopyFormat.feedback (FeedbackContextBuilder), CopyFormat.markdown
/// (AnnotationMarkdownEncoder), CopyFormat.json / agentationJson, OutputDetailLevel,
/// Flutter widget ancestry, AST source detection, and ClipboardExporter.
class OutputPage extends StatefulWidget {
  const OutputPage({
    super.key,
    this.onNavigateSection,
  });

  final void Function(String routeKey, String sectionId)? onNavigateSection;

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
  final ValueNotifier<int> _selectedDetailNotifier = ValueNotifier<int>(3);

  @override
  void dispose() {
    _selectedDetailNotifier.dispose();
    super.dispose();
  }

  String _getPreviewText(int detailIndex) {
    switch (detailIndex) {
      case 0:
        return AppStrings.outFeedbackCompact;
      case 1:
        return AppStrings.outFeedbackStandard;
      case 2:
        return AppStrings.outFeedbackDetailed;
      case 3:
      default:
        return AppStrings.outFeedbackForensic;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── 1. Page Header ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.outPageTitle,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: const Text(
                AppStrings.outPageSubtitle,
                style: AppTypography.bodyMediumLoose,
              ),
            ),
          ],
        ),
        AppDimensions.h24,

        // ── 2. Interactive Output Preview (OutputDetailLevel) ──
        ValueListenableBuilder<int>(
          valueListenable: _selectedDetailNotifier,
          builder: (context, detailIdx, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedTabBar(
                  tabs: AppStrings.outDetailTabs,
                  selectedIndex: detailIdx,
                  onSelected: (i) => _selectedDetailNotifier.value = i,
                ),
                AppDimensions.h16,
                CodeSnippetBox(
                  code: _getPreviewText(detailIdx),
                  maxHeight: null,
                ),
              ],
            );
          },
        ),
        AppDimensions.h48,

        // ── 3. When to Use Each Detail Level ──
        const Text(AppStrings.outWhenToUseTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.outWhenToUseDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _OutputDetailTable(),
        AppDimensions.h48,

        // ── 4. Flutter Widget Tree & Placements ──
        const Text(AppStrings.outWidgetTreeTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.outWidgetTreeDesc1,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const Text(
          AppStrings.outWidgetTreeDesc2,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h36,

        // ── 5. Dart Source File Detection ──
        const Text(AppStrings.outSourceDetectionTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.outSourceDetectionDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h36,

        // ── 6. Why Structured Output? ──
        const Text(AppStrings.outWhyStructuredTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.outWhyStructuredDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h36,

        // ── 7. Customizing Output & Toolbar Actions ──
        const Text(AppStrings.outCustomizingTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.outCustomizingDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h10,
        for (final bullet in AppStrings.outCustomizingBullets)
          _OutputBullet(bullet),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: AppStrings.outProgrammaticExportLabel,
          code: AppStrings.outExportSnippet,
        ),
        AppDimensions.h48,

        // ── 8. Copy Just What You Need ──
        const Text(AppStrings.outCopyWhatYouNeedTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.outCopyWhatYouNeedDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: AppStrings.installStep2File,
          code: AppStrings.outCopyFormatSnippet,
        ),
        AppDimensions.h20,
        const _CopyFormatTable(),
        AppDimensions.h10,
        const Text(
          AppStrings.outClipboardFootnote,
          style: AppTypography.captionMuted,
        ),
        AppDimensions.h16,
        _ConfigureCopyFormatsLink(
          onTap: () => widget.onNavigateSection?.call(AppRouter.api, 'copy-formats'),
        ),
      ],
    );
  }
}

class _ConfigureCopyFormatsLink extends StatefulWidget {
  const _ConfigureCopyFormatsLink({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_ConfigureCopyFormatsLink> createState() => _ConfigureCopyFormatsLinkState();
}

class _ConfigureCopyFormatsLinkState extends State<_ConfigureCopyFormatsLink> {
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NativeLinkWrapper(
      url: '${AppRouter.pathFor(AppRouter.api)}#copy-formats',
      target: LinkTarget.self,
      hoverNotifier: _hovered,
      onTap: widget.onTap,
      child: ValueListenableBuilder<bool>(
        valueListenable: _hovered,
        builder: (context, hovered, _) {
          final color = hovered ? AppColors.primaryButtonHover : AppColors.accentBlue;
          return Padding(
            padding: AppInsets.v2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                    style: AppTypography.bodySmall.copyWith(
                      color: color,
                      fontWeight: FontWeight.w500,
                    ),
                    child: const Text(AppStrings.outConfigureCopyFormatsLink),
                  ),
                ),
                AppDimensions.w8,
                AnimatedSlide(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                  offset: hovered ? const Offset(0.35, 0) : Offset.zero,
                  child: AppIcons.arrowRight(
                    size: AppDimensions.d13,
                    color: color,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _OutputBullet extends StatelessWidget {
  const _OutputBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppInsets.docStep,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: AppInsets.t6r10,
            width: AppDimensions.d5,
            height: AppDimensions.d5,
            decoration: const BoxDecoration(
              color: AppColors.textTertiary,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTypography.bodySmallSecondary.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

typedef _OutputDetailSpec = ({String level, String treeMode, String description});

class _OutputDetailTable extends StatelessWidget {
  const _OutputDetailTable();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 520.0;

        return Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: ClipRRect(
            borderRadius: AppRadii.rounded8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!isNarrow) ...[
                  Container(
                    color: AppColors.surfaceLight,
                    padding: AppInsets.h16v10,
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 112.0,
                          child: Text(AppStrings.outDetailCol1, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        SizedBox(
                          width: 100.0,
                          child: Text(AppStrings.outDetailCol2, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        Expanded(
                          child: Text(AppStrings.outDetailCol3, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.outDetailLevels.length, (idx) {
                  final item = AppStrings.outDetailLevels[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < AppStrings.outDetailLevels.length - 1)
                        const Divider(
                          color: AppColors.borderSubtle,
                          height: AppDimensions.d1,
                        ),
                    ],
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopRow(_OutputDetailSpec item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 112.0,
          child: Text(item.level, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w14,
        SizedBox(
          width: 100.0,
          child: Text(
            item.treeMode,
            style: AppTypography.tableMonoCell.copyWith(
              fontSize: 11.0,
              height: 1.45,
              fontWeight: FontWeight.w600,
              color: AppColors.accentBlueDark,
            ),
          ),
        ),
        AppDimensions.w14,
        Expanded(
          child: Text(
            item.description,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_OutputDetailSpec item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10.0,
          runSpacing: 4.0,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(item.level, style: AppTypography.codeMediumDarkBold),
            Text(
              item.treeMode,
              style: AppTypography.tableMonoCell.copyWith(
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                color: AppColors.accentBlueDark,
              ),
            ),
          ],
        ),
        AppDimensions.h6,
        Text(
          item.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

typedef _CopyFormatSpec = ({String format, String encoder, String description});

class _CopyFormatTable extends StatelessWidget {
  const _CopyFormatTable();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 520.0;

        return Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: ClipRRect(
            borderRadius: AppRadii.rounded8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!isNarrow) ...[
                  Container(
                    color: AppColors.surfaceLight,
                    padding: AppInsets.h16v10,
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 186.0,
                          child: Text(AppStrings.outCopyCol1, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        SizedBox(
                          width: 162.0,
                          child: Text(AppStrings.outCopyCol2, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        Expanded(
                          child: Text(AppStrings.outCopyCol3, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.outCopyFormats.length, (idx) {
                  final item = AppStrings.outCopyFormats[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < AppStrings.outCopyFormats.length - 1)
                        const Divider(
                          color: AppColors.borderSubtle,
                          height: AppDimensions.d1,
                        ),
                    ],
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopRow(_CopyFormatSpec item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 186.0,
          child: Text(item.format, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w12,
        SizedBox(
          width: 162.0,
          child: Text(
            item.encoder,
            style: AppTypography.tableMonoCell.copyWith(height: 1.45),
          ),
        ),
        AppDimensions.w12,
        Expanded(
          child: Text(
            item.description,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_CopyFormatSpec item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.format, style: AppTypography.codeMediumDarkBold),
        AppDimensions.h4,
        Text(item.encoder, style: AppTypography.tableMonoCell),
        AppDimensions.h6,
        Text(
          item.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}
