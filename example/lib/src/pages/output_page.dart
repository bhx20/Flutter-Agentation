import 'package:flutter/material.dart';

import '../components/code_snippet_box.dart';
import '../components/segmented_tab_bar.dart';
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
  const OutputPage({super.key});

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

  static const List<String> _detailTabs = [
    'Compact',
    'Standard',
    'Detailed',
    'Forensic',
  ];

  // ── CopyFormat.feedback (Default) via FeedbackContextBuilder ──
  static const String _feedbackCompact = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945

1.
Widget: ElevatedButton (lib/views/form_actions.dart:42)
Comment: Button text should say "Save" not "Submit"

2.
Widget: Text (lib/views/sidebar.dart:28)
Comment: Typo - should be "Settings"''';

  static const String _feedbackStandard = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945

1.
Widget: ElevatedButton
File: form_actions.dart
Location: lib/views/form_actions.dart
Line: 42
Comment: Button text should say "Save" not "Submit"

2.
Widget: Text
File: sidebar.dart
Location: lib/views/sidebar.dart
Line: 28
Comment: Typo - should be "Settings"''';

  static const String _feedbackDetailed = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945

Widget: ElevatedButton
Hierarchy: App > FormView > ElevatedButton
File: form_actions.dart
Location: lib/views/form_actions.dart
Line: 42
Position: x:450, y:320 (120x40px)
Key: submit_btn
Flutter Components: App > Dashboard > FormActions
Selected Text: "Submit"
Comment: Button text should say "Save" not "Submit"''';

  static const String _feedbackForensic = '''[Flutter UI Feedback]
Platform: Web
Screen Size: 1920x945
Viewport: 1920x945
Detail Level: forensic

Widget: ElevatedButton
Full Hierarchy Path: App > FormView > ElevatedButton
File: form_actions.dart
Location: lib/views/form_actions.dart
Line: 42
Position: x:450, y:320 (120x40px)
Key: submit_btn
Accessibility: Save changes button
Flutter Components: App > Dashboard > FormActions
Severity: medium
Status: pending
Comment: Button text should say "Save" not "Submit"''';

  static const String _copyFormatSnippet = '''FlutterAgentation.builder(
  appName: 'Checkout preview',
  copyFormat: CopyFormat.source,
  initialDetailLevel: OutputDetailLevel.detailed,
)''';

  static const String _exportSnippet = '''// Export explicitly in code using AgentationController
final text = await controller.exportAnnotations(
  format: ExportFormat.markdown,
  detailLevel: OutputDetailLevel.forensic,
);''';

  String _getPreviewText(int detailIndex) {
    switch (detailIndex) {
      case 0:
        return _feedbackCompact;
      case 1:
        return _feedbackStandard;
      case 2:
        return _feedbackDetailed;
      case 3:
      default:
        return _feedbackForensic;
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
              'How Agentation structures feedback for AI agents',
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: const Text(
                'When you tap Copy in the toolbar, FeedbackContextBuilder defaults to structured [Flutter UI Feedback] text. Switching CopyFormat or tapping Send uses AnnotationMarkdownEncoder or JSON adapters across four OutputDetailLevel tiers:',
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
                  tabs: _detailTabs,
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
        const Text('When to use each format', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'Cycle Output Detail in Settings (Compact, Standard, Detailed, Forensic) or configure initialDetailLevel on FlutterAgentation:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _OutputDetailTable(),
        AppDimensions.h48,

        // ── 4. Flutter Widget Tree & Placements ──
        const Text('Flutter widget tree & placements', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'AgentationController records the inspected element ancestry in flutterComponents and path metadata (for example, App > Dashboard > FormActions). outputToFlutterMode maps detail levels cleanly across off, filtered, smart, and all, while ToolbarSettings.flutterComponentsEnabled toggles widget tree output.',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const Text(
          'Component placement (AnnotationKind.placement) and rearrange annotations automatically switch to placement-specific fields: Action (Place Component), Component Type, Target Container, Placement breadcrumb, Direction, Insertion Index, and Bounds.',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h36,

        // ── 5. Dart Source File Detection ──
        const Text('Source file detection', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'In debug and profile runs with --track-widget-creation enabled (default in flutter run), SourceLocationResolver reads WidgetInspectorService creation locations to populate file, location, line, and sourceFile (such as lib/views/form_actions.dart:42) so agents jump directly to the Dart widget file.',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h36,

        // ── 6. Why Structured Output? ──
        const Text('Why structured output?', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'Explicit Widget types, Developer Keys, RenderBox bounds, Semantics accessibility labels, and Dart file:line coordinates let coding agents locate exact build methods instead of guessing from screenshots.',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h36,

        // ── 7. Customizing Output & Toolbar Actions ──
        const Text('Customizing output', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'Copied output is plain text or Markdown you can adjust before pasting, or control directly in the toolbar:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h10,
        ...const [
          _OutputBullet('Add context: prepend the screen or feature task above [Flutter UI Feedback]'),
          _OutputBullet('Prioritize: reorder numbered items by severity (critical, high, medium, low)'),
          _OutputBullet('Clear on copy/send: toggle autoClearAfterCopy in Settings to reset pins after export'),
          _OutputBullet('Export programmatically: call controller.exportAnnotations(format: ..., detailLevel: ...)'),
        ],
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'Programmatic Export',
          code: _exportSnippet,
        ),
        AppDimensions.h48,

        // ── 8. Copy Just What You Need ──
        const Text('Copy just what you need', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'Configure copyFormat on FlutterAgentation to pick any ExportFormat for the Copy button. CopyFormat.source and CopyFormat.attributes extract deduplicated source paths or Keys one per line, while Send always dispatches Markdown and structured annotations:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'lib/main.dart',
          code: _copyFormatSnippet,
        ),
        AppDimensions.h20,
        const _CopyFormatTable(),
        AppDimensions.h10,
        const Text(
          'ClipboardExporter deduplicates source and attribute lines via Set formatting, ignores empty values safely, and submitAnnotations() always exports ExportFormat.markdown to onSubmit and webhooks.',
          style: AppTypography.captionMuted,
        ),
      ],
    );
  }
}

class _OutputBullet extends StatelessWidget {
  const _OutputBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6.0, right: 10.0),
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

class _OutputDetailSpec {
  const _OutputDetailSpec({
    required this.level,
    required this.treeMode,
    required this.description,
  });

  final String level;
  final String treeMode;
  final String description;
}

class _OutputDetailTable extends StatelessWidget {
  const _OutputDetailTable();

  static const List<_OutputDetailSpec> _levels = [
    _OutputDetailSpec(
      level: 'Compact',
      treeMode: 'off',
      description: 'Concise single-block feedback: Widget name, file:line, and comment.',
    ),
    _OutputDetailSpec(
      level: 'Standard',
      treeMode: 'filtered',
      description: 'Default level. Outputs Widget, File, Location, Line, and Comment.',
    ),
    _OutputDetailSpec(
      level: 'Detailed',
      treeMode: 'smart',
      description: 'Adds Hierarchy, RenderBox Position (x, y, width x height), Key, and Flutter Components.',
    ),
    _OutputDetailSpec(
      level: 'Forensic',
      treeMode: 'all',
      description: 'Maximum telemetry: Viewport, Full Hierarchy Path, Accessibility, Severity, and Status.',
    ),
  ];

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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 10.0,
                    ),
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 112.0,
                          child: Text('DETAIL', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        SizedBox(
                          width: 100.0,
                          child: Text('TREE MODE', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        Expanded(
                          child: Text('INCLUDED OUTPUT', style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(_levels.length, (idx) {
                  final item = _levels[idx];
                  return Column(
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < _levels.length - 1)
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
        const SizedBox(width: 14.0),
        SizedBox(
          width: 100.0,
          child: Text(
            item.treeMode,
            style: const TextStyle(
              fontFamily: 'SF Mono',
              fontSize: 11.0,
              height: 1.45,
              fontWeight: FontWeight.w600,
              color: AppColors.accentBlueDark,
            ),
          ),
        ),
        const SizedBox(width: 14.0),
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
        Row(
          children: [
            Text(item.level, style: AppTypography.codeMediumDarkBold),
            const SizedBox(width: 10.0),
            Text(
              item.treeMode,
              style: const TextStyle(
                fontFamily: 'SF Mono',
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                color: AppColors.accentBlueDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6.0),
        Text(
          item.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

class _CopyFormatSpec {
  const _CopyFormatSpec({
    required this.format,
    required this.encoder,
    required this.description,
  });

  final String format;
  final String encoder;
  final String description;
}

class _CopyFormatTable extends StatelessWidget {
  const _CopyFormatTable();

  static const List<_CopyFormatSpec> _formats = [
    _CopyFormatSpec(
      format: 'CopyFormat.feedback',
      encoder: 'FeedbackContextBuilder',
      description: 'Default toolbar Copy format outputting structured [Flutter UI Feedback] blocks.',
    ),
    _CopyFormatSpec(
      format: 'CopyFormat.markdown',
      encoder: 'AnnotationMarkdownEncoder',
      description: 'Rich Markdown report used by Send and submitAnnotations() callbacks.',
    ),
    _CopyFormatSpec(
      format: 'CopyFormat.json',
      encoder: 'AnnotationJsonEncoder',
      description: 'JSON array of serialized Annotation domain objects.',
    ),
    _CopyFormatSpec(
      format: 'CopyFormat.agentationJson',
      encoder: 'AgentationFormatAdapter',
      description: 'Canonical AFS 1.0 JSON envelope with platform, screenSize, and count.',
    ),
    _CopyFormatSpec(
      format: 'CopyFormat.source',
      encoder: 'ClipboardExporter',
      description: 'Unique AST source file:line paths, one per line.',
    ),
    _CopyFormatSpec(
      format: 'CopyFormat.attributes',
      encoder: 'ClipboardExporter',
      description: 'Unique widget Key strings or target IDs, one per line.',
    ),
  ];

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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 10.0,
                    ),
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 186.0,
                          child: Text('COPY FORMAT', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 12.0),
                        SizedBox(
                          width: 162.0,
                          child: Text('ENCODER', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 12.0),
                        Expanded(
                          child: Text('OUTPUT', style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(_formats.length, (idx) {
                  final item = _formats[idx];
                  return Column(
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < _formats.length - 1)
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
        const SizedBox(width: 12.0),
        SizedBox(
          width: 162.0,
          child: Text(
            item.encoder,
            style: const TextStyle(
              fontFamily: 'SF Mono',
              fontSize: 10.5,
              height: 1.45,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(width: 12.0),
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
        const SizedBox(height: 4.0),
        Text(
          item.encoder,
          style: const TextStyle(
            fontFamily: 'SF Mono',
            fontSize: 10.5,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6.0),
        Text(
          item.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}
