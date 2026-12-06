import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../components/agent_sync_demo.dart';
import '../components/annotation_modes_demo.dart';
import '../components/code_snippet_box.dart';
import '../components/computed_styles_demo.dart';
import '../components/flutter_detection_demo.dart';
import '../components/inline_doc_link.dart';
import '../components/settings_demo.dart';
import '../components/smart_identification_demo.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Backwards-compatible alias for [DocSubSection].
typedef FeatureSection = DocSubSection;

/// Ordered subsections displayed both in [FeaturesPage] and the sidebar tree.
const List<DocSubSection> kFeatureSections = [
  DocSubSection(id: 'annotation-modes', title: AppStrings.featSecAnnotationModes),
  DocSubSection(id: 'toolbar-controls', title: AppStrings.featSecToolbarControls),
  DocSubSection(id: 'marker-types', title: AppStrings.featSecMarkerTypes),
  DocSubSection(id: 'smart-identification', title: AppStrings.featSecSmartIdentification),
  DocSubSection(id: 'widget-bounds-context', title: AppStrings.featSecWidgetBoundsContext),
  DocSubSection(id: 'flutter-detection', title: AppStrings.featSecFlutterDetection),
  DocSubSection(id: 'components', title: AppStrings.featSecComponents),
  DocSubSection(id: 'keyboard-shortcuts', title: AppStrings.featSecKeyboardShortcuts),
  DocSubSection(id: 'agent-sync', title: AppStrings.featSecAgentSync),
  DocSubSection(id: 'settings', title: AppStrings.featSecSettings),
  DocSubSection(id: 'fit-your-app', title: AppStrings.featSecFitYourApp),
];

/// Documentation page for every feature implemented in Flutter Agentation,
/// aligned with the upstream Agentation feature structure and verified against lib/.
class FeaturesPage extends StatelessWidget {
  const FeaturesPage({
    super.key,
    this.sectionKeys = const {},
    this.onNavigate,
  });

  final Map<String, GlobalKey> sectionKeys;
  final ValueChanged<String>? onNavigate;

  Key? _keyFor(String id) => sectionKeys[id];

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Page Header (matching upstream DocHeader) ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.featPageTitle,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: const Text(
                AppStrings.featPageSubtitle,
                style: AppTypography.bodyMediumLoose,
              ),
            ),
          ],
        ),
        AppDimensions.h28,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h28,

        // ── 1. Annotation Modes ──
        Text(
          AppStrings.featAnnotationModesTitle,
          key: _keyFor('annotation-modes'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featAnnotationModesDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const AnnotationModesDemo(),
        AppDimensions.h48,

        // ── 2. Toolbar Controls ──
        Text(
          AppStrings.featToolbarControlsTitle,
          key: _keyFor('toolbar-controls'),
          style: AppTypography.h2,
        ),
        AppDimensions.h12,
        _ToolbarControlItem(
          icon: AgentationIcons.pause(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlPauseTitle,
          description: AppStrings.featCtrlPauseDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.component(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlComponentTitle,
          description: AppStrings.featCtrlComponentDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.eye(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlHideTitle,
          description: AppStrings.featCtrlHideDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.copy(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlCopyTitle,
          description: AppStrings.featCtrlCopyDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.send(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlSendTitle,
          description: AppStrings.featCtrlSendDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.trash(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlClearTitle,
          description: AppStrings.featCtrlClearDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.gear(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlSettingsTitle,
          description: AppStrings.featCtrlSettingsDesc,
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.close(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: AppStrings.featCtrlExitTitle,
          description: AppStrings.featCtrlExitDesc,
        ),
        AppDimensions.h12,
        const _DocNote(AppStrings.featToolbarNote),
        AppDimensions.h8,
        const Text(
          AppStrings.featToolbarSendFootnote,
          style: AppTypography.captionMuted,
        ),
        AppDimensions.h48,

        // ── 3. Marker Types ──
        Text(
          AppStrings.featMarkerTypesTitle,
          key: _keyFor('marker-types'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featMarkerTypesDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _MarkerTypesOverview(),
        AppDimensions.h48,

        // ── 4. Smart Identification ──
        Text(
          AppStrings.featSmartIdTitle,
          key: _keyFor('smart-identification'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featSmartIdDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const SmartIdentificationDemo(),
        AppDimensions.h16,
        for (final bullet in AppStrings.featSmartIdBullets) _FeatureBullet(bullet),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: AppStrings.featSmartTargetSnippetLabel,
          code: AppStrings.featSmartTargetSnippet,
          maxHeight: null,
        ),
        AppDimensions.h48,

        // ── 5. Widget Bounds & Context ──
        Text(
          AppStrings.featBoundsTitle,
          key: _keyFor('widget-bounds-context'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featBoundsDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const ComputedStylesDemo(),
        AppDimensions.h20,
        const _FeatureSpecTable(
          col1Header: AppStrings.featBoundsCol1,
          col2Header: AppStrings.featBoundsCol2,
          col3Header: AppStrings.featBoundsCol3,
          col1Width: 158.0,
          col2Width: 146.0,
          rows: AppStrings.featBoundsRows,
        ),
        AppDimensions.h48,

        // ── 6. Flutter Detection ──
        Text(
          AppStrings.featFlutterDetectionTitle,
          key: _keyFor('flutter-detection'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featFlutterDetectionDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const FlutterDetectionDemo(),
        AppDimensions.h16,
        const Text(
          AppStrings.featFlutterDetectionToggleDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        for (final bullet in AppStrings.featFlutterDetectionBullets)
          _FeatureBullet(bullet),
        AppDimensions.h48,

        // ── 7. Components ──
        Text(
          AppStrings.featComponentsTitle,
          key: _keyFor('components'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featComponentsDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        for (final bullet in AppStrings.featComponentsBullets)
          _FeatureBullet(bullet),
        AppDimensions.h12,
        const _DocNote(AppStrings.featComponentsNote),
        AppDimensions.h48,

        // ── 8. Keyboard Shortcuts ──
        Text(
          AppStrings.featShortcutsTitle,
          key: _keyFor('keyboard-shortcuts'),
          style: AppTypography.h2,
        ),
        AppDimensions.h16,
        const _FeatureSpecTable(
          col1Header: AppStrings.featShortcutsCol1,
          col2Header: AppStrings.featShortcutsCol2,
          col3Header: AppStrings.featShortcutsCol3,
          col1Width: 148.0,
          col2Width: 168.0,
          rows: AppStrings.featShortcutRows,
        ),
        AppDimensions.h12,
        const _DocNote(AppStrings.featShortcutsNote),
        AppDimensions.h48,

        // ── 9. Agent Sync ──
        Text(
          AppStrings.featAgentSyncTitle,
          key: _keyFor('agent-sync'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        Text.rich(
          TextSpan(
            style: AppTypography.bodySmallSecondary,
            children: [
              const TextSpan(text: AppStrings.featAgentSyncPrefix),
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: InlineDocLink(
                  label: AppStrings.featAgentSyncMcpLink,
                  url: AppRouter.pathFor(AppRouter.mcp),
                  onTap: onNavigate == null
                      ? null
                      : () => onNavigate!(AppRouter.mcp),
                ),
              ),
              const TextSpan(text: AppStrings.featAgentSyncMid),
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: InlineDocLink(
                  label: AppStrings.featAgentSyncSchemaLink,
                  url: AppRouter.pathFor(AppRouter.schema),
                  onTap: onNavigate == null
                      ? null
                      : () => onNavigate!(AppRouter.schema),
                ),
              ),
              const TextSpan(text: AppStrings.featAgentSyncSuffix),
            ],
          ),
        ),
        AppDimensions.h16,
        const AgentSyncDemo(),
        AppDimensions.h12,
        const _DocNote(AppStrings.featAgentSyncNote),
        AppDimensions.h48,

        // ── 10. Settings ──
        Text(
          AppStrings.featSettingsTitle,
          key: _keyFor('settings'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        Text.rich(
          TextSpan(
            style: AppTypography.bodySmallSecondary,
            children: [
              const TextSpan(text: AppStrings.featSettingsPrefix),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: AppInsets.h2,
                  child: AgentationIcons.gear(
                    size: 16.0,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const TextSpan(text: AppStrings.featSettingsSuffix),
            ],
          ),
        ),
        AppDimensions.h16,
        const SettingsDemo(),
        AppDimensions.h20,
        const _FeatureSpecTable(
          col1Header: AppStrings.featSettingsCol1,
          col2Header: AppStrings.featSettingsCol2,
          col3Header: AppStrings.featSettingsCol3,
          col1Width: 162.0,
          col2Width: 146.0,
          rows: AppStrings.featSettingsRows,
        ),
        AppDimensions.h48,

        // ── 11. Fit Your App ──
        Text(
          AppStrings.featFitTitle,
          key: _keyFor('fit-your-app'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.featFitDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: AppStrings.installStep2File,
          code: AppStrings.featFitYourAppSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── Limitations & Platform Scope ──
        const Text(
          AppStrings.featLimitationsTitle,
          style: AppTypography.sectionItemTitleBold,
        ),
        AppDimensions.h10,
        for (final bullet in AppStrings.featLimitationsBullets)
          _FeatureBullet(bullet),
      ],
    );
  }
}

class _ToolbarControlItem extends StatelessWidget {
  const _ToolbarControlItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final Widget icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppInsets.v5,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: AppInsets.t1r10,
            child: icon,
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
                children: [
                  TextSpan(
                    text: title,
                    style: AppTypography.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextSpan(
                    text: AppStrings.featCtrlBulletSep,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DocNote extends StatelessWidget {
  const _DocNote(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.bodySmallSecondary.copyWith(height: 1.5),
    );
  }
}

class _MarkerTypesOverview extends StatelessWidget {
  const _MarkerTypesOverview();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRow(
          marker: Container(
            width: 22.0,
            height: 22.0,
            decoration: const BoxDecoration(
              color: AppColors.demoSkyBlue,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black20,
                  blurRadius: 6.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              AppStrings.demoPinOne,
              style: AppTypography.demoMiniSans.copyWith(
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
          ),
          label: AppStrings.featMarkerSingleLabel,
        ),
        SizedBox(
          width: double.infinity,
          height: 1.0,
          child: CustomPaint(painter: _DashedDividerPainter()),
        ),
        _buildRow(
          marker: Container(
            width: 22.0,
            height: 22.0,
            decoration: const BoxDecoration(
              color: AppColors.demoAppleGreen,
              borderRadius: AppRadii.rounded5,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black20,
                  blurRadius: 6.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              AppStrings.demoPinOne,
              style: AppTypography.demoMiniSans.copyWith(
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
          ),
          label: AppStrings.featMarkerMultiLabel,
        ),
      ],
    );
  }

  Widget _buildRow({required Widget marker, required String label}) {
    return Padding(
      padding: AppInsets.v10,
      child: Row(
        children: [
          SizedBox(width: 26.0, child: Center(child: marker)),
          AppDimensions.w10,
          Flexible(
            child: Text(
              label,
              style: AppTypography.bodySmallSecondary.copyWith(
                fontSize: 13.5,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedDividerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.black.withValues(alpha: 0.1)
      ..strokeWidth = 1.0;
    const double dashWidth = 3.0;
    const double dashSpace = 3.0;
    double x = 0.0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, 0.5),
        Offset(x + dashWidth > size.width ? size.width : x + dashWidth, 0.5),
        paint,
      );
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FeatureBullet extends StatelessWidget {
  const _FeatureBullet(this.text);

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

typedef _FeatureRow = ({String col1, String col2, String col3});

class _FeatureSpecTable extends StatelessWidget {
  const _FeatureSpecTable({
    required this.col1Header,
    required this.col2Header,
    required this.col3Header,
    required this.rows,
    this.col1Width = 112.0,
    this.col2Width = 156.0,
  });

  final String col1Header;
  final String col2Header;
  final String col3Header;
  final List<_FeatureRow> rows;
  final double col1Width;
  final double col2Width;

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
                    child: Row(
                      children: [
                        SizedBox(
                          width: col1Width,
                          child: Text(col1Header, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        SizedBox(
                          width: col2Width,
                          child: Text(col2Header, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        Expanded(
                          child: Text(col3Header, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(rows.length, (idx) {
                  final row = rows[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow ? _buildMobileRow(row) : _buildDesktopRow(row),
                      ),
                      if (idx < rows.length - 1)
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

  Widget _buildDesktopRow(_FeatureRow row) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: col1Width,
          child: Text(row.col1, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w12,
        SizedBox(
          width: col2Width,
          child: Text(
            row.col2,
            style: AppTypography.tableMonoCell.copyWith(height: 1.45),
          ),
        ),
        AppDimensions.w12,
        Expanded(
          child: Text(
            row.col3,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_FeatureRow row) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(row.col1, style: AppTypography.codeMediumDarkBold),
        AppDimensions.h4,
        Text(row.col2, style: AppTypography.tableMonoCell),
        AppDimensions.h6,
        Text(
          row.col3,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}
