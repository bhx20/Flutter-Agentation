import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../components/annotation_modes_demo.dart';
import '../components/code_snippet_box.dart';
import '../components/computed_styles_demo.dart';
import '../components/smart_identification_demo.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Metadata for a navigable subsection within [FeaturesPage].
class FeatureSection {
  const FeatureSection({required this.id, required this.title});

  final String id;
  final String title;
}

/// Ordered subsections displayed both in [FeaturesPage] and the sidebar tree.
const List<FeatureSection> kFeatureSections = [
  FeatureSection(id: 'annotation-modes', title: 'Annotation Modes'),
  FeatureSection(id: 'toolbar-controls', title: 'Toolbar Controls'),
  FeatureSection(id: 'marker-types', title: 'Marker Types'),
  FeatureSection(id: 'smart-identification', title: 'Smart Identification'),
  FeatureSection(id: 'widget-bounds-context', title: 'Widget Bounds & Context'),
  FeatureSection(id: 'flutter-detection', title: 'Flutter Detection'),
  FeatureSection(id: 'components', title: 'Components'),
  FeatureSection(id: 'keyboard-shortcuts', title: 'Keyboard Shortcuts'),
  FeatureSection(id: 'agent-sync', title: 'Agent Sync'),
  FeatureSection(id: 'settings', title: 'Settings'),
  FeatureSection(id: 'fit-your-app', title: 'Fit Your App'),
];

/// Documentation page for every feature implemented in Flutter Agentation,
/// aligned with the upstream Agentation feature structure and verified against lib/.
class FeaturesPage extends StatelessWidget {
  const FeaturesPage({
    super.key,
    this.sectionKeys = const {},
  });

  final Map<String, GlobalKey> sectionKeys;

  static const String _smartTargetSnippet = '''AgentationTarget(
  id: 'checkout_submit_btn',
  child: ElevatedButton(
    key: const ValueKey('pay_now'),
    onPressed: _submitOrder,
    child: const Text('Pay Now'),
  ),
)''';

  static const String _agentSyncSnippet = '''MaterialApp(
  builder: FlutterAgentation.builder(
    endpoint: 'http://localhost:4747',
    sessionId: 'checkout-review',
    onSessionCreated: (id) {
      debugPrint('Synced session: \$id');
    },
  ),
  home: const CheckoutScreen(),
)''';

  static const String _fitYourAppSnippet = '''MaterialApp(
  builder: FlutterAgentation.builder(
    appName: 'Checkout Preview',
    initialToolbarAlignment: Alignment.bottomRight,
    initialToolbarMinimized: true,
    debugOnly: true,
    highlightStyle: HighlightStyle(
      strokeColor: Color(0xFF2563EB),
      strokeWidth: 1.5,
      borderRadius: 6.0,
    ),
    onOpenSource: (sourceFile) => openInIde(sourceFile),
  ),
  home: const HomeScreen(),
)''';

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
              'Features',
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: const Text(
                'Everything Flutter Agentation can do — inspect live widget trees, capture text or regions, place wireframe components via ComponentPalette, and sync directly with AI coding agents.',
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
          'Annotation modes',
          key: _keyFor('annotation-modes'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'Click the tabs below to see examples of each annotation mode:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const AnnotationModesDemo(),
        AppDimensions.h48,

        // ── 2. Toolbar Controls ──
        Text(
          'Toolbar controls',
          key: _keyFor('toolbar-controls'),
          style: AppTypography.h2,
        ),
        AppDimensions.h12,
        _ToolbarControlItem(
          icon: AgentationIcons.pause(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Pause animations',
          description: 'Freeze animations and tickers (P) via FreezeOverlay to annotate moving UI states',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.component(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Component',
          description: 'Open ComponentPalette to place wireframe skeletons or drag sections in Design mode (L)',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.eye(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Hide / Show markers',
          description: 'Toggle annotation marker pins on or off (H) while keeping inspection active',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.copy(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Copy feedback',
          description: 'Copy structured [Flutter UI Feedback], Markdown, or JSON (C) to clipboard',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.send(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Send Annotations*',
          description: 'Dispatch unsentAnnotations via MCP, onSubmit, and webhookUrl (S)',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.trash(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Clear all',
          description: 'Remove all active annotations (X) from controller state and local storage',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.gear(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Settings',
          description: 'Open SettingsPanel for Output Detail, Marker Color, Block Interactions, Theme, and MCP Server',
        ),
        _ToolbarControlItem(
          icon: AgentationIcons.close(size: AppDimensions.d16, color: AppColors.textPrimary),
          title: 'Exit / Toggle',
          description: 'Collapse toolbar to a 44px launcher pill with count badge (Esc) or reopen with Ctrl+Shift+F',
        ),
        AppDimensions.h12,
        const _DocNote(
          'Drag the toolbar pill anywhere on screen — releasing snaps to the left or right edge anchor. Hover a marker to preview via AnnotationHoverPreviewCard, or click to open AnnotationDetailCard and edit, delete, or reply.',
        ),
        AppDimensions.h8,
        const Text(
          '* Send Annotations is visible when mcpEnabled is true and autoSendMcp is false (AgentationController.canSend).',
          style: AppTypography.captionMuted,
        ),
        AppDimensions.h48,

        // ── 3. Marker Types ──
        Text(
          'Marker types',
          key: _keyFor('marker-types'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'Different annotation modes use different marker styles.',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _MarkerTypesOverview(),
        AppDimensions.h48,

        // ── 4. Smart Identification ──
        Text(
          'Smart identification',
          key: _keyFor('smart-identification'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'WidgetIdentityResolver automatically names widgets in a way that helps AI agents grep your codebase, filtering internal Ink/GlobalKeys and prioritizing explicit targets:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const SmartIdentificationDemo(),
        AppDimensions.h16,
        ...const [
          _FeatureBullet('1. AgentationTarget(id: ...): highest-priority explicit identifier wrapped around a widget or ancestor.'),
          _FeatureBullet('2. Explicit Key / ValueKey: captures readable developer Keys while ignoring internal framework keys.'),
          _FeatureBullet('3. Runtime widget class & path: uses the Dart class name (e.g. ElevatedButton) plus WidgetPathResolver ancestry.'),
        ],
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'Explicit Target Identity',
          code: _smartTargetSnippet,
          maxHeight: null,
        ),
        AppDimensions.h48,

        // ── 5. Widget Bounds & Context ──
        Text(
          'Widget bounds & context',
          key: _keyFor('widget-bounds-context'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'Instead of browser DOM CSS styles, BoundsResolver and WidgetContext attach live Flutter geometry, scroll state, navigation route, and accessibility Semantics directly to every annotation:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const ComputedStylesDemo(),
        AppDimensions.h20,
        const _FeatureSpecTable(
          col1Header: 'MODEL / FIELD',
          col2Header: 'RESOLVER',
          col3Header: 'CAPTURED DATA',
          col1Width: 158.0,
          col2Width: 146.0,
          rows: [
            _FeatureRow(
              col1: 'WidgetBounds',
              col2: 'BoundsResolver',
              col3: 'Global logical x, y, width, height, rect edges, and center offset.',
            ),
            _FeatureRow(
              col1: 'semanticsLabel',
              col2: 'SemanticsResolver',
              col3: 'Screen-reader label and hint surfaced in Accessibility fields.',
            ),
            _FeatureRow(
              col1: 'route',
              col2: 'RouteResolver',
              col3: 'Active Navigator/Router route name when the pin is created.',
            ),
            _FeatureRow(
              col1: 'isFixed / scrollOffset',
              col2: 'WidgetContext',
              col3: 'Scroll axis, viewportBounds, scrollOffset, and sticky header status.',
            ),
            _FeatureRow(
              col1: 'selectedText / text',
              col2: 'TextResolver',
              col3: 'Selected or nearby widget text captured alongside the target.',
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 6. Flutter Detection ──
        Text(
          'Flutter component detection',
          key: _keyFor('flutter-detection'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'ElementInspector resolves owning Elements from RenderObjects and filters framework boilerplate (such as internal Focus, Semantics, and ink helpers) to expose meaningful developer widgets and AST file:line source locations (--track-widget-creation). Widget tree verbosity adapts via outputToFlutterMode:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        ...const [
          _FeatureBullet('Compact (off): Omits Flutter component ancestry so output stays minimal.'),
          _FeatureBullet('Standard (filtered): Outputs clean user widget ancestry with internal wrappers hidden.'),
          _FeatureBullet('Detailed (smart): Adds hierarchy paths, RenderBox bounds, Key, and Flutter Components.'),
          _FeatureBullet('Forensic (all): Outputs Full Hierarchy Path, Viewport, Semantics, Severity, and Status.'),
        ],
        AppDimensions.h48,

        // ── 7. Components ──
        Text(
          'Components',
          key: _keyFor('components'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'Press L (or tap the Component icon in the toolbar) to open ComponentPalette with SkeletonTemplates you can place on the canvas or use with RearrangeController and SpatialGuidePainter:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        ...const [
          _FeatureBullet('Elements & Blocks palette: choose from SkeletonTemplates (Text Block, Button, Icon Button, Card, Input Field, Avatar, Chip, and layout blocks).'),
          _FeatureBullet('Place components: tap or drop wireframe components onto any container, rendered live via PlacedComponentPreview.'),
          _FeatureBullet('Rearrange widgets: drag existing widgets into a new position using RearrangeController.'),
          _FeatureBullet('Spatial guides & Sync: SpatialGuidePainter shows insertion index, direction, and bounds, serialized as AnnotationKind.placement or AnnotationKind.rearrange.'),
        ],
        AppDimensions.h12,
        const _DocNote(
          'Component placements act as spatial hints for AI agents, attaching componentType, target container, insertion index, and logical bounds so the agent writes matching Flutter widgets.',
        ),
        AppDimensions.h48,

        // ── 8. Keyboard Shortcuts ──
        Text(
          'Keyboard shortcuts',
          key: _keyFor('keyboard-shortcuts'),
          style: AppTypography.h2,
        ),
        AppDimensions.h16,
        const _FeatureSpecTable(
          col1Header: 'KEY',
          col2Header: 'INTENT',
          col3Header: 'ACTION',
          col1Width: 148.0,
          col2Width: 168.0,
          rows: [
            _FeatureRow(
              col1: 'Cmd/Ctrl+Shift+F',
              col2: 'ToggleFeedbackMode',
              col3: 'Expand or minimize the inspection toolbar.',
            ),
            _FeatureRow(
              col1: 'Esc',
              col2: 'CloseAnnotation',
              col3: 'Close active popups, menus, or exit inspection mode.',
            ),
            _FeatureRow(
              col1: 'L',
              col2: 'ToggleComponentPalette',
              col3: 'Open or close the ComponentPalette.',
            ),
            _FeatureRow(
              col1: 'P',
              col2: 'PauseAnimations',
              col3: 'Pause or resume Flutter animations via FreezeOverlay.',
            ),
            _FeatureRow(
              col1: 'H / Alt+V',
              col2: 'ToggleComments',
              col3: 'Hide or show annotation markers on screen.',
            ),
            _FeatureRow(
              col1: 'C / S / X',
              col2: 'Copy / Send / Clear',
              col3: 'Copy feedback (C), send annotations (S), clear all pins (X).',
            ),
            _FeatureRow(
              col1: 'Cmd/Ctrl+Z',
              col2: 'Undo / Redo',
              col3: 'Undo or redo (Cmd/Ctrl+Shift+Z or Ctrl+Y) annotations.',
            ),
            _FeatureRow(
              col1: 'Del / Backspace',
              col2: 'DeleteAnnotation',
              col3: 'Delete the currently selected annotation pin.',
            ),
          ],
        ),
        AppDimensions.h12,
        const _DocNote(
          'Single-key shortcuts work while the toolbar is open and automatically suspend while typing inside a text field. Cmd/Ctrl+Shift+F and Esc also work when minimized.',
        ),
        AppDimensions.h48,

        // ── 9. Agent Sync ──
        Text(
          'Agent sync',
          key: _keyFor('agent-sync'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'With MCP integration and AgentSyncClient, annotations become a two-way conversation. Agents can acknowledge, post thread replies, resolve with summaries, or dismiss with reasons:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _AgentConversationPreview(),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'lib/main.dart',
          code: _agentSyncSnippet,
          maxHeight: null,
        ),
        AppDimensions.h12,
        const _DocNote(
          'Agents call agentation_acknowledge, agentation_reply, agentation_resolve, and agentation_dismiss over JSON-RPC 2.0 (see MCP Server for all 11 tools).',
        ),
        AppDimensions.h48,

        // ── 10. Settings ──
        Text(
          'Settings',
          key: _keyFor('settings'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'Tap the Settings icon in the toolbar to configure ToolbarSettings preferences:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _FeatureSpecTable(
          col1Header: 'SETTING',
          col2Header: 'PROPERTY',
          col3Header: 'EFFECT',
          col1Width: 162.0,
          col2Width: 146.0,
          rows: [
            _FeatureRow(
              col1: 'Output Detail',
              col2: 'outputDetail',
              col3: 'Cycles Compact, Standard, Detailed, and Forensic output levels.',
            ),
            _FeatureRow(
              col1: 'Hide Until Restart',
              col2: 'hideUntilRestart',
              col3: 'Collapses and hides the floating overlay until next restart.',
            ),
            _FeatureRow(
              col1: 'Marker Color',
              col2: 'markerColorId',
              col3: 'Sets marker accent across 7 MarkerColor swatches.',
            ),
            _FeatureRow(
              col1: 'Clear on copy/send',
              col2: 'autoClearAfterCopy',
              col3: 'Clears stored annotations after Copy or Send completes.',
            ),
            _FeatureRow(
              col1: 'Block interactions',
              col2: 'blockInteractions',
              col3: 'Controls whether overlay intercepts app gestures while inspecting.',
            ),
            _FeatureRow(
              col1: 'MCP & Webhooks',
              col2: 'McpWebhooksPanel',
              col3: 'Toggle local MCP server, set webhookUrl, and send test.ping.',
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 11. Fit Your App ──
        Text(
          'Fit your app',
          key: _keyFor('fit-your-app'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          'Pass appName, copyFormat, initialDetailLevel, HighlightStyle, and callbacks like onOpenSource directly on FlutterAgentation.builder():',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'lib/main.dart',
          code: _fitYourAppSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── Limitations Callout (matching upstream DocAside) ──
        Container(
          width: double.infinity,
          padding: AppInsets.all20,
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Limitations & Platform Scope', style: AppTypography.sectionItemTitleBold),
              AppDimensions.h10,
              _FeatureBullet('MCP daemon requires IO runtime: Overlay & HTTP client work across Web, Mobile, and Desktop; the embedded HttpServer runs on dart:io platforms while Web connects over HTTP/SSE.'),
              _FeatureBullet('Source paths require debug/profile mode: Dart file:line resolution depends on --track-widget-creation (unavailable in stripped release builds).'),
              _FeatureBullet('Text & telemetry output: Exports structured feedback, Markdown, JSON, source paths, and RenderBox bounds rather than raster screenshots.'),
              _FeatureBullet('Animation pause scope: FreezeOverlay pauses AnimationControllers and TickerMode descendants within the wrapped subtree.'),
            ],
          ),
        ),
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
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1.0, right: 10.0),
            child: icon,
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
                children: [
                  TextSpan(
                    text: title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const TextSpan(
                    text: '  ·  ',
                    style: TextStyle(color: AppColors.textMuted),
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 11.0),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: AppRadii.rounded6,
        border: const Border(
          left: BorderSide(color: AppColors.borderStrong, width: 2.5),
        ),
      ),
      child: Text(
        text,
        style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
      ),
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
              color: Color(0xFF3C82F7),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x33000000),
                  blurRadius: 6.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Text(
              '1',
              style: TextStyle(
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          label: 'Single element or text selection',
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
            decoration: BoxDecoration(
              color: const Color(0xFF34C759),
              borderRadius: BorderRadius.circular(5.0),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33000000),
                  blurRadius: 6.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Text(
              '1',
              style: TextStyle(
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          label: 'Multi-select or area (always green)',
        ),
      ],
    );
  }

  Widget _buildRow({required Widget marker, required String label}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          SizedBox(width: 26.0, child: Center(child: marker)),
          const SizedBox(width: 10.0),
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
      ..color = Colors.black.withValues(alpha: 0.1)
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

class _AgentConversationPreview extends StatelessWidget {
  const _AgentConversationPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppInsets.all16,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadii.rounded8,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _ChatBubble(
            role: 'DEVELOPER',
            text: 'Pin #1: Button padding feels too tight on mobile checkout.',
            isAgent: false,
          ),
          AppDimensions.h10,
          _ChatBubble(
            role: 'AI AGENT (agentation_acknowledge + reply)',
            text:
                'Acknowledged. Updated EdgeInsets.symmetric(horizontal: 20) in checkout_button.dart:42. Marking resolved.',
            isAgent: true,
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.role,
    required this.text,
    required this.isAgent,
  });

  final String role;
  final String text;
  final bool isAgent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          role,
          style: TextStyle(
            fontFamily: 'SF Mono',
            fontSize: 9.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
            color: isAgent ? AppColors.accentBlueDark : AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 4.0),
        Container(
          width: double.infinity,
          padding: AppInsets.h12v8,
          decoration: BoxDecoration(
            color: isAgent ? AppColors.accentBlueSubtle : AppColors.surfaceLight,
            borderRadius: AppRadii.rounded6,
            border: Border.all(
              color: isAgent ? AppColors.accentBlueBorder : AppColors.borderSubtle,
            ),
          ),
          child: Text(
            text,
            style: AppTypography.bodySmallSecondary.copyWith(
              height: 1.45,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _FeatureBullet extends StatelessWidget {
  const _FeatureBullet(this.text);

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

class _FeatureRow {
  const _FeatureRow({
    required this.col1,
    required this.col2,
    required this.col3,
  });

  final String col1;
  final String col2;
  final String col3;
}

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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 10.0,
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: col1Width,
                          child: Text(col1Header, style: AppTypography.overlineMiniMuted),
                        ),
                        const SizedBox(width: 12.0),
                        SizedBox(
                          width: col2Width,
                          child: Text(col2Header, style: AppTypography.overlineMiniMuted),
                        ),
                        const SizedBox(width: 12.0),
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
        const SizedBox(width: 12.0),
        SizedBox(
          width: col2Width,
          child: Text(
            row.col2,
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
        const SizedBox(height: 4.0),
        Text(
          row.col2,
          style: const TextStyle(
            fontFamily: 'SF Mono',
            fontSize: 10.5,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6.0),
        Text(
          row.col3,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}
