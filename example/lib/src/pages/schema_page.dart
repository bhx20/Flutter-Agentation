import 'package:flutter/material.dart';

import '../components/code_snippet_box.dart';
import '../components/flow_diagram_nodes.dart';
import '../components/inline_doc_link.dart';
import '../components/segmented_tab_bar.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Ordered subsections displayed in [SchemaPage] and the left sidebar sub-tree.
const List<DocSubSection> kSchemaSections = [
  DocSubSection(id: 'overview', title: AppStrings.schemaSecOverview),
  DocSubSection(id: 'what-this-unlocks', title: AppStrings.schemaSecWhatUnlocks),
  DocSubSection(id: 'annotation-object', title: AppStrings.schemaSecAnnotationObj),
  DocSubSection(id: 'dart-model', title: AppStrings.schemaSecDartModels),
  DocSubSection(id: 'enums', title: AppStrings.schemaSecEnums),
  DocSubSection(id: 'format-adapter', title: AppStrings.schemaSecFormatAdapter),
  DocSubSection(id: 'event-envelope', title: AppStrings.schemaSecEventEnvelope),
  DocSubSection(id: 'json-schema', title: AppStrings.schemaSecJsonSchema),
  DocSubSection(id: 'example', title: AppStrings.schemaSecExample),
  DocSubSection(id: 'layout-mode-example', title: AppStrings.schemaSecLayoutExample),
  DocSubSection(id: 'markdown-output', title: AppStrings.schemaSecMarkdownOutput),
  DocSubSection(id: 'implementations', title: AppStrings.schemaSecImplementations),
  DocSubSection(id: 'versioning', title: AppStrings.schemaSecVersioning),
];

/// Data schema & serialization reference aligned strictly with `lib/src/domain/`,
/// `lib/src/output/`, and `lib/src/networking/mcp/` in `flutter_agentation`.
class SchemaPage extends StatelessWidget {
  const SchemaPage({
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
        // ── Header ──
        Text(
          AppStrings.schemaPageTitle,
          style: isMobile ? AppTypography.displayMobile : AppTypography.display,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.schemaPageLead,
          style: AppTypography.lead,
        ),
        AppDimensions.h40,

        // ── 1. Overview & Lifecycle Diagram ──
        Text(AppStrings.schemaOverviewHeading, key: _keyFor('overview'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaOverviewPara1,
          style: AppTypography.bodyMediumLoose,
        ),
        AppDimensions.h12,
        const Text(
          AppStrings.schemaOverviewPara2,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const SchemaLifecycleDiagram(),
        AppDimensions.h40,

        // ── 2. What This Unlocks ──
        Text(AppStrings.schemaUnlocksHeading, key: _keyFor('what-this-unlocks'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaUnlocksIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h10,
        for (final bullet in AppStrings.schemaUnlocksBullets)
          _SchemaBullet(title: bullet.title, body: bullet.body),
        AppDimensions.h40,

        // ── 3. Annotation Object Breakdown ──
        Text(AppStrings.schemaObjectHeading, key: _keyFor('annotation-object'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaObjectIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const _SchemaNote(AppStrings.schemaObjectNote),
        AppDimensions.h18,
        const Text(AppStrings.schemaReqFieldsHeading, style: AppTypography.cardTitleSmall),
        AppDimensions.h8,
        const CodeSnippetBox(
          label: AppStrings.schemaReqFieldsLabel,
          code: AppStrings.schemaRequiredFieldsSnippet,
          maxHeight: null,
        ),
        AppDimensions.h20,
        const Text(AppStrings.schemaOptContextHeading, style: AppTypography.cardTitleSmall),
        AppDimensions.h8,
        const CodeSnippetBox(
          label: AppStrings.schemaOptContextLabel,
          code: AppStrings.schemaOptionalContextSnippet,
          maxHeight: null,
        ),
        AppDimensions.h20,
        const Text(AppStrings.schemaDesignSketchHeading, style: AppTypography.cardTitleSmall),
        AppDimensions.h8,
        const CodeSnippetBox(
          label: AppStrings.schemaDesignSketchLabel,
          code: AppStrings.schemaLayoutAndSketchSnippet,
          maxHeight: null,
        ),
        AppDimensions.h20,
        const Text(AppStrings.schemaLifecycleHeading, style: AppTypography.cardTitleSmall),
        AppDimensions.h8,
        const CodeSnippetBox(
          label: AppStrings.schemaLifecycleLabel,
          code: AppStrings.schemaLifecycleAndSourceSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 4. Dart Models ──
        Text(AppStrings.schemaDartModelsHeading, key: _keyFor('dart-model'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaDartModelsIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.schemaDartModelsLabel,
          code: AppStrings.schemaDartModelSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 5. Enums & MCP Status Mapping ──
        Text(AppStrings.schemaEnumsHeading, key: _keyFor('enums'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaEnumsIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _EnumsTable(),
        AppDimensions.h40,

        // ── 6. AgentationFormatAdapter ──
        Text(AppStrings.schemaAdapterHeading, key: _keyFor('format-adapter'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaAdapterIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.schemaAdapterLabel,
          code: AppStrings.schemaAdapterSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 7. SSE Event Envelope ──
        Text(AppStrings.schemaEventEnvelopeHeading, key: _keyFor('event-envelope'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaEventEnvelopeIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.schemaEventEnvelopeLabel,
          code: AppStrings.schemaEventEnvelopeSnippet,
          maxHeight: null,
        ),
        AppDimensions.h10,
        _SchemaInlineLinkNote(
          prefix: AppStrings.schemaSeePrefix,
          linkLabel: AppStrings.schemaEventMcpLink,
          url: AppRouter.pathFor(AppRouter.mcp),
          suffix: AppStrings.schemaEventMcpSuffix,
          onTap: onNavigate == null ? null : () => onNavigate!(AppRouter.mcp),
        ),
        AppDimensions.h40,

        // ── 8. JSON Schema ──
        Text(AppStrings.schemaJsonSchemaHeading, key: _keyFor('json-schema'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaJsonSchemaIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.schemaJsonSchemaLabel,
          code: AppStrings.schemaJsonSchemaSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 9. Example Annotation ──
        Text(AppStrings.schemaExampleHeading, key: _keyFor('example'), style: AppTypography.h2),
        AppDimensions.h10,
        const CodeSnippetBox(
          label: AppStrings.schemaExampleLabel,
          code: AppStrings.schemaExampleAnnotationSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 10. Layout Mode Example ──
        Text(AppStrings.schemaLayoutExampleHeading, key: _keyFor('layout-mode-example'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaLayoutExampleIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.schemaLayoutExampleLabel,
          code: AppStrings.schemaLayoutExampleSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 11. Markdown Output ──
        Text(AppStrings.schemaMarkdownHeading, key: _keyFor('markdown-output'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaMarkdownIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.schemaMarkdownLabel,
          code: AppStrings.schemaMarkdownOutputSnippet,
          maxHeight: null,
        ),
        AppDimensions.h10,
        _SchemaInlineLinkNote(
          prefix: AppStrings.schemaSeePrefix,
          linkLabel: AppStrings.schemaMarkdownOutputLink,
          url: AppRouter.pathFor(AppRouter.output),
          suffix: AppStrings.schemaMarkdownOutputSuffix,
          onTap: onNavigate == null ? null : () => onNavigate!(AppRouter.output),
        ),
        AppDimensions.h40,

        // ── 12. Package Components ──
        Text(AppStrings.schemaImplHeading, key: _keyFor('implementations'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaImplIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _ImplementationsTable(),
        AppDimensions.h40,

        // ── 13. Versioning ──
        Text(AppStrings.schemaVersioningHeading, key: _keyFor('versioning'), style: AppTypography.h2),
        AppDimensions.h10,
        const Text(
          AppStrings.schemaVersioningDesc,
          style: AppTypography.bodySmallSecondary,
        ),
      ],
    );
  }
}

/// Interactive animated architecture flow diagram illustrating the [Annotation]
/// lifecycle across Reviewer, [AgentationController], [AnnotationStatus], and MCP Client,
/// sharing the same streaming visual primitives as MCP and Webhook diagrams.
class SchemaLifecycleDiagram extends StatefulWidget {
  const SchemaLifecycleDiagram({super.key});

  @override
  State<SchemaLifecycleDiagram> createState() => _SchemaLifecycleDiagramState();
}

class _SchemaLifecycleDiagramState extends State<SchemaLifecycleDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _streamController;
  final ValueNotifier<int> _flowModeNotifier = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _streamController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _streamController.dispose();
    _flowModeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720.0),
        child: ValueListenableBuilder<int>(
          valueListenable: _flowModeNotifier,
          builder: (context, flowMode, _) {
            final bool showCaptureRead = flowMode == 0 || flowMode == 1;
            final bool showStatusSync = flowMode == 0 || flowMode == 2;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: SegmentedTabBar(
                        tabs: const ['All', 'Create / Read', 'Status / Sync'],
                        selectedIndex: flowMode,
                        onSelected: (idx) => _flowModeNotifier.value = idx,
                      ),
                    ),
                  ],
                ),
                AppDimensions.h24,
                LayoutBuilder(
                  builder: (context, constraints) {
                    final double totalWidth = constraints.maxWidth;
                    if (totalWidth < 600.0) {
                      return _buildMobileBridge(
                        showCaptureRead: showCaptureRead,
                        showStatusSync: showStatusSync,
                      );
                    }
                    return _buildDesktopBridge(
                      width: totalWidth,
                      showCaptureRead: showCaptureRead,
                      showStatusSync: showStatusSync,
                    );
                  },
                ),
                AppDimensions.h20,
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d16,
                  runSpacing: AppDimensions.d6,
                  children: [
                    FlowLegendItem(
                      color: showCaptureRead
                          ? AppColors.accentBlue
                          : AppColors.borderMedium,
                      label: AppStrings.schemaDiagLegendCreate,
                    ),
                    FlowLegendItem(
                      color: showStatusSync
                          ? AppColors.textPrimary
                          : AppColors.borderMedium,
                      label: AppStrings.schemaDiagLegendResolve,
                    ),
                    const FlowLegendItem(
                      color: AppColors.slateMuted,
                      label: AppStrings.schemaDiagLegendStore,
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildDesktopBridge({
    required double width,
    required bool showCaptureRead,
    required bool showStatusSync,
  }) {
    final double cardW = (width * 0.17).clamp(104.0, 122.0);
    final double centerW = (width * 0.34).clamp(216.0, 248.0);
    final double connW = (width - 2.0 * cardW - centerW) / 2.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: cardW,
          height: 60.0,
          child: FlowNodeBox(
            title: AppStrings.schemaDiagHumanTitle,
            subtitle: AppStrings.schemaDiagHumanSub,
            icon: Icons.person_outline,
            animation: _streamController,
            borderColor: showCaptureRead
                ? AppColors.accentBlue.withValues(alpha: 0.7)
                : AppColors.slateMuted.withValues(alpha: 0.55),
            radius: 8.0,
          ),
        ),
        HorizontalFlowConnector(
          width: connW,
          height: 60.0,
          topLabel: AppStrings.schemaDiagAddLabel,
          bottomLabel: AppStrings.schemaDiagUpdatedLabel,
          animation: _streamController,
          showInbound: showCaptureRead,
          showOutbound: showStatusSync,
        ),
        SizedBox(
          width: centerW,
          child: _buildModelZone(
            width: centerW,
            showCaptureRead: showCaptureRead,
            showStatusSync: showStatusSync,
          ),
        ),
        HorizontalFlowConnector(
          width: connW,
          height: 60.0,
          topLabel: AppStrings.schemaDiagGetPendingLabel,
          bottomLabel: AppStrings.schemaDiagAckResolveLabel,
          animation: _streamController,
          showInbound: showCaptureRead,
          showOutbound: showStatusSync,
        ),
        SizedBox(
          width: cardW,
          height: 60.0,
          child: FlowNodeBox(
            title: AppStrings.schemaDiagAgentTitle,
            subtitle: AppStrings.schemaDiagAgentSub,
            icon: Icons.auto_awesome_outlined,
            animation: _streamController,
            borderColor: showStatusSync
                ? AppColors.textPrimary.withValues(alpha: 0.65)
                : AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
            reverseBorder: showStatusSync && !showCaptureRead,
          ),
        ),
      ],
    );
  }

  Widget _buildModelZone({
    required double width,
    required bool showCaptureRead,
    required bool showStatusSync,
  }) {
    const double gap = 22.0;
    final double subCardW = (width - gap) / 2.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            SizedBox(
              width: subCardW,
              height: 60.0,
              child: FlowNodeBox(
                title: AppStrings.schemaDiagAnnTitle,
                subtitle: AppStrings.schemaDiagAnnSub,
                icon: Icons.data_object_outlined,
                animation: _streamController,
                borderColor: AppColors.slateMuted.withValues(alpha: 0.55),
                fillColor: AppColors.surfaceMuted,
                radius: 8.0,
              ),
            ),
            AppDimensions.w22,
            SizedBox(
              width: subCardW,
              height: 60.0,
              child: FlowNodeBox(
                title: AppStrings.schemaDiagCtrlTitle,
                subtitle: AppStrings.schemaDiagCtrlSub,
                icon: Icons.sync_alt_outlined,
                animation: _streamController,
                borderColor: AppColors.slateMuted.withValues(alpha: 0.55),
                fillColor: AppColors.surfaceMuted,
                radius: 8.0,
              ),
            ),
          ],
        ),
        DualVerticalStoreConnector(
          width: width,
          height: 48.0,
          animation: _streamController,
          leftCenterX: subCardW / 2.0,
          rightCenterX: subCardW + gap + subCardW / 2.0,
          showInbound: showCaptureRead,
          showOutbound: showStatusSync,
        ),
        SizedBox(
          width: width,
          height: 46.0,
          child: FlowNodeBox(
            title: AppStrings.schemaDiagStoreTitle,
            subtitle: AppStrings.schemaDiagStoreSub,
            animation: _streamController,
            borderColor: AppColors.accentBlue.withValues(alpha: 0.55),
            fillColor: AppColors.accentBlueSubtle,
            radius: 8.0,
            compact: true,
          ),
        ),
      ],
    );
  }

  Widget _buildMobileBridge({
    required bool showCaptureRead,
    required bool showStatusSync,
  }) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: FlowNodeBox(
            title: AppStrings.schemaDiagHumanTitle,
            subtitle: AppStrings.schemaDiagHumanSub,
            icon: Icons.person_outline,
            animation: _streamController,
            borderColor: AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
          ),
        ),
        MobileVerticalFlowConnector(
          leftLabel: AppStrings.schemaDiagAddLabel,
          rightLabel: AppStrings.schemaDiagUpdatedLabel,
          animation: _streamController,
          showInbound: showCaptureRead,
          showOutbound: showStatusSync,
        ),
        LayoutBuilder(
          builder: (context, constraints) => _buildModelZone(
            width: constraints.maxWidth,
            showCaptureRead: showCaptureRead,
            showStatusSync: showStatusSync,
          ),
        ),
        MobileVerticalFlowConnector(
          leftLabel: AppStrings.schemaDiagGetPendingLabel,
          rightLabel: AppStrings.schemaDiagAckResolveLabel,
          animation: _streamController,
          showInbound: showCaptureRead,
          showOutbound: showStatusSync,
        ),
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: FlowNodeBox(
            title: AppStrings.schemaDiagAgentTitle,
            subtitle: AppStrings.schemaDiagAgentSub,
            icon: Icons.auto_awesome_outlined,
            animation: _streamController,
            borderColor: AppColors.textPrimary.withValues(alpha: 0.65),
            radius: 8.0,
          ),
        ),
      ],
    );
  }
}

class _SchemaBullet extends StatelessWidget {
  const _SchemaBullet({required this.title, required this.body});
  final String title;
  final String body;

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
            child: Text.rich(
              TextSpan(
                style: AppTypography.bodySmallSecondary.copyWith(height: 1.5),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: AppTypography.bodySmallSecondary.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextSpan(text: body),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SchemaNote extends StatelessWidget {
  const _SchemaNote(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppInsets.docNote,
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.borderLight, width: 2.0)),
      ),
      child: Text(text, style: AppTypography.bodySmallMuted.copyWith(height: 1.5)),
    );
  }
}

class _SchemaInlineLinkNote extends StatelessWidget {
  const _SchemaInlineLinkNote({
    required this.prefix,
    required this.linkLabel,
    required this.url,
    required this.suffix,
    this.onTap,
  });

  final String prefix;
  final String linkLabel;
  final String url;
  final String suffix;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppInsets.docNote,
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.borderLight, width: 2.0)),
      ),
      child: Text.rich(
        TextSpan(
          style: AppTypography.bodySmallMuted.copyWith(height: 1.5),
          children: [
            TextSpan(text: prefix),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: InlineDocLink(
                label: linkLabel,
                url: url,
                baseStyle: AppTypography.bodySmall,
                onTap: onTap,
              ),
            ),
            TextSpan(text: suffix),
          ],
        ),
      ),
    );
  }
}

class _EnumsTable extends StatelessWidget {
  const _EnumsTable();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 500.0;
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
                        SizedBox(width: 156.0, child: Text(AppStrings.schemaEnumCol1, style: AppTypography.overlineMiniMuted)),
                        AppDimensions.w12,
                        Expanded(flex: 2, child: Text(AppStrings.schemaEnumCol2, style: AppTypography.overlineMiniMuted)),
                        AppDimensions.w12,
                        Expanded(flex: 2, child: Text(AppStrings.schemaEnumCol3, style: AppTypography.overlineMiniMuted)),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.schemaEnumRows.length, (i) {
                  final row = AppStrings.schemaEnumRows[i];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(row.name, style: AppTypography.codeMediumDarkBold),
                                  AppDimensions.h4,
                                  Text(row.values, style: AppTypography.codeMediumBlue),
                                  AppDimensions.h4,
                                  Text(row.notes, style: AppTypography.bodySmallSecondary),
                                ],
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(width: 156.0, child: Text(row.name, style: AppTypography.codeMediumDarkBold)),
                                  AppDimensions.w12,
                                  Expanded(flex: 2, child: Text(row.values, style: AppTypography.codeMediumBlue)),
                                  AppDimensions.w12,
                                  Expanded(flex: 2, child: Text(row.notes, style: AppTypography.bodySmallSecondary.copyWith(height: 1.45))),
                                ],
                              ),
                      ),
                      if (i < AppStrings.schemaEnumRows.length - 1)
                        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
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
}

class _ImplementationsTable extends StatelessWidget {
  const _ImplementationsTable();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 500.0;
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
                          width: 210.0,
                          child: Text(AppStrings.schemaImplCol1, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        Expanded(
                          child: Text(AppStrings.schemaImplCol2, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.schemaImplRows.length, (i) {
                  final row = AppStrings.schemaImplRows[i];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(row.project, style: AppTypography.codeMediumDarkBold),
                                  AppDimensions.h4,
                                  Text(
                                    row.description,
                                    style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
                                  ),
                                ],
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 210.0,
                                    child: Text(row.project, style: AppTypography.codeMediumDarkBold),
                                  ),
                                  AppDimensions.w12,
                                  Expanded(
                                    child: Text(
                                      row.description,
                                      style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                      if (i < AppStrings.schemaImplRows.length - 1)
                        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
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
}
