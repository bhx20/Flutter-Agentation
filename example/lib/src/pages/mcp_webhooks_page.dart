import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../constants/app_strings.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_colors.dart';
import 'package:flutter_agentation/flutter_agentation.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import '../components/code_snippet_box.dart';
import '../components/segmented_tab_bar.dart';

class McpWebhooksPage extends StatelessWidget {
  const McpWebhooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── 1. Page Header (Official Agentation Style) ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.mcpHeadline,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.mcpOverviewBody1,
                    style: AppTypography.bodyMediumLoose,
                  ),
                  AppDimensions.h10,
                  const Text(
                    AppStrings.mcpOverviewBody2,
                    style: AppTypography.bodyMediumLoose,
                  ),
                ],
              ),
            ),
          ],
        ),
        AppDimensions.h28,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h28,

        // ── 2. Visual Architecture Sequence Flow ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppDimensions.d10,
              runSpacing: AppDimensions.d4,
              children: [
                AgentationIcons.layout(size: AppDimensions.d18, color: AppColors.textDark),
                const Text(
                  AppStrings.mcpArchTitle,
                  style: AppTypography.sectionItemTitleBold,
                ),
                const Text(
                  AppStrings.mcpArchSubtitle,
                  style: AppTypography.bodySmallTertiary,
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(top: 16.0),
              child: McpSequenceDiagram(),
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 3. Quick Start Section (Matching Official Agentation) ──
        const Text(AppStrings.mcpQuickStartTitle, style: AppTypography.h2),
        AppDimensions.h20,

        // Step 1: Add to your agent
        const Text(AppStrings.mcpStep1Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.mcpStep1Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          label: 'CLI Command',
          code: AppStrings.mcpStep1Code,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpStep1Note,
          style: AppTypography.captionTertiary,
        ),
        AppDimensions.h28,

        // Step 2: Verify your setup
        const Text(AppStrings.mcpStep2Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.mcpStep2Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          label: 'CLI Command',
          code: AppStrings.mcpStep2Code,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpStep2Note,
          style: AppTypography.captionTertiary,
        ),
        AppDimensions.h28,

        // Step 3: Connect the browser toolbar
        const Text(AppStrings.mcpStep3Title, style: AppTypography.h3),
        AppDimensions.h6,
        const Text(
          AppStrings.mcpStep3Desc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          label: 'lib/main.dart',
          code: AppStrings.mcpStep3Code,
        ),
        AppDimensions.h10,
        const Text(
          AppStrings.mcpStep3Note,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpStep3DoctorCallout,
          style: AppTypography.captionTertiary,
        ),
        AppDimensions.h40,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h40,

        // ── 4. CLI Commands & Server Options ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(AppStrings.mcpCliCommandsTitle, style: AppTypography.h3),
                AppDimensions.h12,
                _buildSnippet(
                  label: 'CLI Terminal',
                  code: '''${AppStrings.mcpCliCommand1}\n\n${AppStrings.mcpCliCommand2}\n\n${AppStrings.mcpCliCommand3}\n\n${AppStrings.mcpCliCommand4}''',
                ),
              ],
            ),
            AppDimensions.h28,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(AppStrings.mcpServerOptionsTitle, style: AppTypography.h3),
                AppDimensions.h12,
                _buildSnippet(
                  label: 'CLI Flags',
                  code: '''${AppStrings.mcpServerOpt1}\n\n${AppStrings.mcpServerOpt2}''',
                ),
              ],
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 5. MCP Tools Catalog (11 Primary JSON-RPC Tools) ──
        const Text(AppStrings.mcpToolsTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpToolsSubtitle,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _McpToolsCatalog(),
        AppDimensions.h48,

        // ── 7. HTTP Endpoints Table ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppStrings.mcpServerEndpoints, style: AppTypography.h3),
            AppDimensions.h6,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d680),
              child: RichText(
                text: TextSpan(
                  style: AppTypography.bodySmallSecondary,
                  children: [
                    const TextSpan(text: AppStrings.mcpDaemonBindPrefix),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Container(
                        padding: AppInsets.h4v1,
                        decoration: BoxDecoration(
                          color: AppColors.cardBackgroundAlt,
                          borderRadius: AppRadii.rounded4,
                        ),
                        child: const Text(AppStrings.mcpIpAll, style: AppTypography.codeSmall),
                      ),
                    ),
                    const TextSpan(text: AppStrings.mcpDaemonBindWith),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Container(
                        padding: AppInsets.h4v1,
                        decoration: BoxDecoration(
                          color: AppColors.cardBackgroundAlt,
                          borderRadius: AppRadii.rounded4,
                        ),
                        child: const Text(AppStrings.mcpIpLocal, style: AppTypography.codeSmall),
                      ),
                    ),
                    const TextSpan(text: AppStrings.mcpDaemonBindSuffix),
                  ],
                ),
              ),
            ),
          ],
        ),
        AppDimensions.h20,

        const _McpEndpointsTable(),
        AppDimensions.h48,

        // ── 8. Agent Execution Modes (Official Agentation Adapted) ──
        const Text(AppStrings.mcpModesTitle, style: AppTypography.h2),
        AppDimensions.h24,

        // Hands-Free Watch Mode
        _buildModeCard(
          title: AppStrings.mcpModeHandsFreeTitle,
          desc: AppStrings.mcpModeHandsFreeDesc,
          steps: [
            AppStrings.mcpModeHandsFreeStep1,
            AppStrings.mcpModeHandsFreeStep2,
            AppStrings.mcpModeHandsFreeStep3,
            AppStrings.mcpModeHandsFreeStep4,
            AppStrings.mcpModeHandsFreeStep5,
          ],
          exampleTitle: AppStrings.mcpModeHandsFreeExampleTitle,
          exampleSnippet: AppStrings.mcpModeHandsFreeExample,
          exampleMinHeight: 160.0,
        ),
        AppDimensions.h32,

        // On-Demand Triage & Pinning
        _buildModeCard(
          title: AppStrings.mcpModeTriageTitle,
          desc: AppStrings.mcpModeTriageDesc,
          steps: [
            AppStrings.mcpModeTriageStep1,
            AppStrings.mcpModeTriageStep2,
            AppStrings.mcpModeTriageStep3,
            AppStrings.mcpModeTriageStep4,
          ],
        ),
        AppDimensions.h48,

        // ── 9. Dart Types & Schemas ──
        const Text(AppStrings.mcpTypesTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpTypesDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        _buildSnippet(
          label: 'lib/src/domain/annotation.dart',
          code: AppStrings.mcpTypesCodeSnippet,
          minHeight: 420.0,
          maxHeight: 680.0,
        ),
      ],
    );
  }

  Widget _buildModeCard({
    required String title,
    required String desc,
    required List<String> steps,
    String? exampleTitle,
    String? exampleSnippet,
    double? exampleMinHeight,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.h3),
        AppDimensions.h8,
        Text(desc, style: AppTypography.bodySmallSecondary),
        AppDimensions.h12,
        ...List.generate(steps.length, (idx) {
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
                    steps[idx],
                    style: AppTypography.bodySmallSecondary.copyWith(height: 1.5),
                  ),
                ),
              ],
            ),
          );
        }),
        if (exampleTitle != null && exampleSnippet != null) ...[
          AppDimensions.h14,
          Text(exampleTitle, style: AppTypography.sectionItemTitle),
          AppDimensions.h8,
          _buildSnippet(
            label: 'CLAUDE.md / AGENTS.md',
            code: exampleSnippet,
            minHeight: exampleMinHeight,
          ),
        ],
      ],
    );
  }

  Widget _buildSnippet({
    required String label,
    required String code,
    double? minHeight,
    double? maxHeight = 320.0,
  }) {
    return CodeSnippetBox(
      label: label,
      code: code,
      minHeight: minHeight,
      maxHeight: maxHeight,
    );
  }
}



class McpSequenceDiagram extends StatefulWidget {
  const McpSequenceDiagram({super.key});

  @override
  State<McpSequenceDiagram> createState() => _McpSequenceDiagramState();
}

class _McpSequenceDiagramState extends State<McpSequenceDiagram>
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
            final bool showInbound = flowMode == 0 || flowMode == 1;
            final bool showOutbound = flowMode == 0 || flowMode == 2;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── 1. Filter Toggle ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SegmentedTabBar(
                      tabs: const ['All', 'Inbound', 'Outbound'],
                      selectedIndex: flowMode,
                      onSelected: (idx) => _flowModeNotifier.value = idx,
                    ),
                  ],
                ),
                AppDimensions.h24,

                // ── 2. 3-Zone Runtime Bridge Topology ──
                LayoutBuilder(
                  builder: (context, constraints) {
                    final double totalWidth = constraints.maxWidth;
                    if (totalWidth < 600.0) {
                      return _buildMobileBridge(
                        showInbound: showInbound,
                        showOutbound: showOutbound,
                      );
                    }
                    return _buildDesktopBridge(
                      width: totalWidth,
                      showInbound: showInbound,
                      showOutbound: showOutbound,
                    );
                  },
                ),
                AppDimensions.h20,

                // ── 3. Clean Minimal Legend ──
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d16,
                  runSpacing: AppDimensions.d6,
                  children: [
                    _buildLegendItem(
                      color: showInbound ? AppColors.accentBlue : AppColors.borderMedium,
                      label: '→  Inbound (App to Agent)',
                    ),
                    _buildLegendItem(
                      color: showOutbound ? AppColors.textPrimary : AppColors.borderMedium,
                      label: '←  Outbound (Agent to App)',
                    ),
                    _buildLegendItem(
                      color: AppColors.slateMuted,
                      label: '↕  Shared Store',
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

  Widget _buildLegendItem({required Color color, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 2,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
        AppDimensions.w6,
        Text(
          label,
          style: AppTypography.captionTertiary.copyWith(fontSize: 11.0),
        ),
      ],
    );
  }

  Widget _buildDesktopBridge({
    required double width,
    required bool showInbound,
    required bool showOutbound,
  }) {
    final double cardW = (width * 0.17).clamp(104.0, 122.0);
    final double serverW = (width * 0.34).clamp(216.0, 248.0);
    final double connW = (width - 2.0 * cardW - serverW) / 2.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Left Zone: Flutter App Client ──
        SizedBox(
          width: cardW,
          height: 60.0,
          child: _MinimalNodeBox(
            title: 'Flutter App',
            subtitle: 'Toolbar :3000',
            icon: Icons.widgets_outlined,
            animation: _streamController,
            borderColor: showInbound
                ? AppColors.accentBlue.withValues(alpha: 0.7)
                : AppColors.slateMuted.withValues(alpha: 0.55),
            radius: 8.0,
          ),
        ),

        // ── Connector 1: Client ↔ HTTP ──
        _HorizontalBridgeConnector(
          width: connW,
          height: 60.0,
          topLabel: 'POST /annotations',
          bottomLabel: 'SSE /events',
          animation: _streamController,
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),

        // ── Center Zone: HTTP, MCP & Shared Store ──
        SizedBox(
          width: serverW,
          child: _buildServerZone(
            width: serverW,
            showInbound: showInbound,
            showOutbound: showOutbound,
          ),
        ),

        // ── Connector 2: MCP ↔ Agent ──
        _HorizontalBridgeConnector(
          width: connW,
          height: 60.0,
          topLabel: 'get_pending',
          bottomLabel: 'resolve',
          animation: _streamController,
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),

        // ── Right Zone: AI Agent ──
        SizedBox(
          width: cardW,
          height: 60.0,
          child: _MinimalNodeBox(
            title: 'AI Agent',
            subtitle: 'Claude / Cursor',
            icon: Icons.auto_awesome_outlined,
            animation: _streamController,
            borderColor: showOutbound
                ? AppColors.textPrimary.withValues(alpha: 0.65)
                : AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
            reverseBorder: showOutbound && !showInbound,
          ),
        ),
      ],
    );
  }

  Widget _buildServerZone({
    required double width,
    required bool showInbound,
    required bool showOutbound,
  }) {
    const double gap = 22.0;
    final double subCardW = (width - gap) / 2.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // HTTP & MCP Server Cards (Filled inner boxes)
        Row(
          children: [
            SizedBox(
              width: subCardW,
              height: 60.0,
              child: _MinimalNodeBox(
                title: 'HTTP',
                subtitle: ':4747',
                icon: Icons.dns_outlined,
                animation: _streamController,
                borderColor: AppColors.slateMuted.withValues(alpha: 0.55),
                fillColor: AppColors.surfaceMuted,
                radius: 8.0,
              ),
            ),
            const SizedBox(width: gap),
            SizedBox(
              width: subCardW,
              height: 60.0,
              child: _MinimalNodeBox(
                title: 'MCP',
                subtitle: 'stdio / sse',
                icon: Icons.hub_outlined,
                animation: _streamController,
                borderColor: AppColors.slateMuted.withValues(alpha: 0.55),
                fillColor: AppColors.surfaceMuted,
                radius: 8.0,
              ),
            ),
          ],
        ),

        // Vertical Dual-Stream Connectors to Shared Store
        SizedBox(
          width: width,
          height: 48.0,
          child: RepaintBoundary(
            child: CustomPaint(
              size: Size(width, 48.0),
              painter: _ServerStoreVerticalPainter(
                animation: _streamController,
                leftCenterX: subCardW / 2.0,
                rightCenterX: subCardW + gap + subCardW / 2.0,
                showInbound: showInbound,
                showOutbound: showOutbound,
              ),
            ),
          ),
        ),

        // Unified Shared Session Store (Filled inner box)
        SizedBox(
          width: width,
          height: 46.0,
          child: _MinimalNodeBox(
            title: 'Shared Session Store',
            subtitle: 'Annotations · AST · Status',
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
    required bool showInbound,
    required bool showOutbound,
  }) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: _MinimalNodeBox(
            title: 'Flutter App',
            subtitle: 'Toolbar :3000',
            icon: Icons.widgets_outlined,
            animation: _streamController,
            borderColor: AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
          ),
        ),
        _MobileVerticalConnector(
          leftLabel: 'POST /annotations',
          rightLabel: 'SSE /events',
          animation: _streamController,
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),
        LayoutBuilder(
          builder: (context, constraints) => _buildServerZone(
            width: constraints.maxWidth,
            showInbound: showInbound,
            showOutbound: showOutbound,
          ),
        ),
        _MobileVerticalConnector(
          leftLabel: 'get_pending',
          rightLabel: 'resolve',
          animation: _streamController,
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: _MinimalNodeBox(
            title: 'AI Agent',
            subtitle: 'Claude / Cursor',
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

class _MinimalNodeBox extends StatelessWidget {
  const _MinimalNodeBox({
    required this.title,
    required this.subtitle,
    required this.animation,
    required this.borderColor,
    required this.radius,
    this.fillColor = AppColors.cardBackground,
    this.icon,
    this.compact = false,
    this.reverseBorder = false,
  });

  final String title;
  final String subtitle;
  final IconData? icon;
  final Animation<double> animation;
  final Color borderColor;
  final Color fillColor;
  final double radius;
  final bool compact;
  final bool reverseBorder;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        foregroundPainter: _FastCornerDottedBorderPainter(
          animation: animation,
          color: borderColor,
          baseBorderColor: AppColors.borderSubtle,
          radius: radius,
          strokeWidth: 1.25,
          reverse: reverseBorder,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(radius),
          ),
          padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: compact ? 4.0 : 6.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 13.0, color: AppColors.textPrimary),
                    const SizedBox(width: 5.0),
                  ],
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: compact ? 11.0 : 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2.0),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'SF Mono',
                  fontSize: compact ? 9.0 : 9.5,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HorizontalBridgeConnector extends StatelessWidget {
  const _HorizontalBridgeConnector({
    required this.width,
    required this.height,
    required this.topLabel,
    required this.bottomLabel,
    required this.animation,
    required this.showInbound,
    required this.showOutbound,
  });

  final double width;
  final double height;
  final String topLabel;
  final String bottomLabel;
  final Animation<double> animation;
  final bool showInbound;
  final bool showOutbound;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(
                size: Size(width, height),
                painter: _HorizontalDualArrowPainter(
                  animation: animation,
                  showInbound: showInbound,
                  showOutbound: showOutbound,
                ),
              ),
            ),
          ),
          Positioned(
            top: 3.0,
            left: 2.0,
            right: 2.0,
            child: Text(
              topLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'SF Mono',
                fontSize: 9.0,
                fontWeight: showInbound ? FontWeight.w600 : FontWeight.w400,
                color: showInbound ? AppColors.accentBlue : AppColors.textMuted,
              ),
            ),
          ),
          Positioned(
            bottom: 3.0,
            left: 2.0,
            right: 2.0,
            child: Text(
              bottomLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'SF Mono',
                fontSize: 9.0,
                fontWeight: showOutbound ? FontWeight.w600 : FontWeight.w400,
                color: showOutbound ? AppColors.textPrimary : AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileVerticalConnector extends StatelessWidget {
  const _MobileVerticalConnector({
    required this.leftLabel,
    required this.rightLabel,
    required this.animation,
    required this.showInbound,
    required this.showOutbound,
  });

  final String leftLabel;
  final String rightLabel;
  final Animation<double> animation;
  final bool showInbound;
  final bool showOutbound;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 18.0,
            height: 60.0,
            child: RepaintBoundary(
              child: CustomPaint(
                size: const Size(18.0, 60.0),
                painter: _SingleVerticalArrowPainter(
                  animation: animation,
                  isDown: true,
                  isActive: showInbound,
                  color: showInbound ? AppColors.accentBlue : AppColors.borderSubtle,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6.0),
          Flexible(
            child: Text(
              leftLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'SF Mono',
                fontSize: 9.5,
                color: showInbound ? AppColors.accentBlue : AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(width: 28.0),
          Flexible(
            child: Text(
              rightLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'SF Mono',
                fontSize: 9.5,
                color: showOutbound ? AppColors.textPrimary : AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(width: 6.0),
          SizedBox(
            width: 18.0,
            height: 60.0,
            child: RepaintBoundary(
              child: CustomPaint(
                size: const Size(18.0, 60.0),
                painter: _SingleVerticalArrowPainter(
                  animation: animation,
                  isDown: false,
                  isActive: showOutbound,
                  color: showOutbound ? AppColors.textPrimary : AppColors.borderSubtle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalDualArrowPainter extends CustomPainter {
  final Animation<double> animation;
  final bool showInbound;
  final bool showOutbound;

  _HorizontalDualArrowPainter({
    required this.animation,
    required this.showInbound,
    required this.showOutbound,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const double pattern = 9.0;
    const double dash = 4.5;
    final double offset = (animation.value * 3.0 * pattern) % pattern;

    final Color inColor = showInbound ? AppColors.accentBlue : AppColors.borderSubtle;
    final Color outColor = showOutbound ? AppColors.textPrimary : AppColors.borderSubtle;

    final double topY = size.height * 0.34;
    final double botY = size.height * 0.66;
    const double padX = 6.0;

    // Top Inbound Arrow (Left → Right)
    _drawStreamingHorizontalArrow(
      canvas: canvas,
      fromX: padX,
      toX: size.width - padX,
      y: topY,
      isRight: true,
      streamOffset: showInbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: inColor,
      strokeWidth: showInbound ? 1.8 : 1.1,
    );

    // Bottom Outbound Arrow (Right → Left)
    _drawStreamingHorizontalArrow(
      canvas: canvas,
      fromX: size.width - padX,
      toX: padX,
      y: botY,
      isRight: false,
      streamOffset: showOutbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: outColor,
      strokeWidth: showOutbound ? 1.8 : 1.1,
    );
  }

  void _drawStreamingHorizontalArrow({
    required Canvas canvas,
    required double fromX,
    required double toX,
    required double y,
    required bool isRight,
    required double streamOffset,
    required double pattern,
    required double dash,
    required Color color,
    required double strokeWidth,
  }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const double headMargin = 6.5;
    if (isRight) {
      final double limitX = toX - headMargin;
      double x = fromX + streamOffset - pattern;
      while (x < limitX) {
        final double s = math.max(fromX, x);
        final double e = math.min(limitX, x + dash);
        if (e > s) canvas.drawLine(Offset(s, y), Offset(e, y), paint);
        x += pattern;
      }
      final head = Path()
        ..moveTo(toX, y)
        ..lineTo(toX - 6.0, y - 4.0)
        ..lineTo(toX - 6.0, y + 4.0)
        ..close();
      canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
    } else {
      final double limitX = toX + headMargin;
      double x = fromX - streamOffset + pattern;
      while (x > limitX) {
        final double s = math.min(fromX, x);
        final double e = math.max(limitX, x - dash);
        if (s > e) canvas.drawLine(Offset(s, y), Offset(e, y), paint);
        x -= pattern;
      }
      final head = Path()
        ..moveTo(toX, y)
        ..lineTo(toX + 6.0, y - 4.0)
        ..lineTo(toX + 6.0, y + 4.0)
        ..close();
      canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
    }
  }

  @override
  bool shouldRepaint(covariant _HorizontalDualArrowPainter oldDelegate) {
    return oldDelegate.showInbound != showInbound || oldDelegate.showOutbound != showOutbound;
  }
}

void _drawVerticalDottedArrow({
  required Canvas canvas,
  required double x,
  required double startY,
  required double endY,
  required bool isDown,
  required double streamOffset,
  required double pattern,
  required double dash,
  required Color color,
  required double strokeWidth,
}) {
  final paint = Paint()
    ..color = color
    ..strokeWidth = strokeWidth
    ..strokeCap = StrokeCap.round;

  const double headMargin = 6.5;
  if (isDown) {
    final double limitY = endY - headMargin;
    double y = startY + streamOffset - pattern;
    while (y < limitY) {
      final double s = math.max(startY, y);
      final double e = math.min(limitY, y + dash);
      if (e > s) canvas.drawLine(Offset(x, s), Offset(x, e), paint);
      y += pattern;
    }
    final head = Path()
      ..moveTo(x, endY)
      ..lineTo(x - 4.2, endY - 6.0)
      ..lineTo(x + 4.2, endY - 6.0)
      ..close();
    canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
  } else {
    final double limitY = startY + headMargin;
    double y = endY - streamOffset + pattern;
    while (y > limitY) {
      final double s = math.min(endY, y);
      final double e = math.max(limitY, y - dash);
      if (s > e) canvas.drawLine(Offset(x, s), Offset(x, e), paint);
      y -= pattern;
    }
    final head = Path()
      ..moveTo(x, startY)
      ..lineTo(x - 4.2, startY + 6.0)
      ..lineTo(x + 4.2, startY + 6.0)
      ..close();
    canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
  }
}

class _SingleVerticalArrowPainter extends CustomPainter {
  final Animation<double> animation;
  final bool isDown;
  final bool isActive;
  final Color color;

  _SingleVerticalArrowPainter({
    required this.animation,
    required this.isDown,
    required this.isActive,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const double pattern = 9.0;
    const double dash = 4.5;
    final double offset = isActive ? (animation.value * 3.0 * pattern) % pattern : 0.0;

    _drawVerticalDottedArrow(
      canvas: canvas,
      x: size.width / 2.0,
      startY: 6.0,
      endY: size.height - 6.0,
      isDown: isDown,
      streamOffset: offset,
      pattern: pattern,
      dash: dash,
      color: color,
      strokeWidth: isActive ? 1.8 : 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _SingleVerticalArrowPainter oldDelegate) {
    return oldDelegate.isDown != isDown ||
        oldDelegate.isActive != isActive ||
        oldDelegate.color != color;
  }
}

class _ServerStoreVerticalPainter extends CustomPainter {
  final Animation<double> animation;
  final double leftCenterX;
  final double rightCenterX;
  final bool showInbound;
  final bool showOutbound;

  _ServerStoreVerticalPainter({
    required this.animation,
    required this.leftCenterX,
    required this.rightCenterX,
    required this.showInbound,
    required this.showOutbound,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const double pattern = 9.0;
    const double dash = 4.5;
    final double offset = (animation.value * 3.0 * pattern) % pattern;

    final Color inColor = showInbound ? AppColors.accentBlue : AppColors.borderSubtle;
    final Color outColor = showOutbound ? AppColors.textPrimary : AppColors.borderSubtle;

    const double padY = 6.0;
    final double startY = padY;
    final double endY = size.height - padY;

    // Left pair under HTTP: left sub-track ↓ (inbound write), right sub-track ↑ (outbound notify)
    _drawVerticalDottedArrow(
      canvas: canvas,
      x: leftCenterX - 11.0,
      startY: startY,
      endY: endY,
      isDown: true,
      streamOffset: showInbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: inColor,
      strokeWidth: showInbound ? 1.7 : 1.1,
    );
    _drawVerticalDottedArrow(
      canvas: canvas,
      x: leftCenterX + 11.0,
      startY: startY,
      endY: endY,
      isDown: false,
      streamOffset: showOutbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: outColor,
      strokeWidth: showOutbound ? 1.7 : 1.1,
    );

    // Right pair under MCP: left sub-track ↑ (inbound watch), right sub-track ↓ (outbound resolve)
    _drawVerticalDottedArrow(
      canvas: canvas,
      x: rightCenterX - 11.0,
      startY: startY,
      endY: endY,
      isDown: false,
      streamOffset: showInbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: inColor,
      strokeWidth: showInbound ? 1.7 : 1.1,
    );
    _drawVerticalDottedArrow(
      canvas: canvas,
      x: rightCenterX + 11.0,
      startY: startY,
      endY: endY,
      isDown: true,
      streamOffset: showOutbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: outColor,
      strokeWidth: showOutbound ? 1.7 : 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _ServerStoreVerticalPainter oldDelegate) {
    return oldDelegate.showInbound != showInbound ||
        oldDelegate.showOutbound != showOutbound ||
        oldDelegate.leftCenterX != leftCenterX ||
        oldDelegate.rightCenterX != rightCenterX;
  }
}

/// Zero-allocation streaming dotted border painter that renders continuous
/// edges AND complete rounded box corners seamlessly.
class _FastCornerDottedBorderPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;
  final Color baseBorderColor;
  final double radius;
  final double strokeWidth;
  final bool reverse;

  _FastCornerDottedBorderPainter({
    required this.animation,
    required this.color,
    required this.baseBorderColor,
    this.radius = 8.0,
    this.strokeWidth = 1.25,
    this.reverse = false,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    if (w <= 0 || h <= 0) return;

    final double r = radius.clamp(0.0, math.min(w, h) / 2.0);
    final rrect = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(r));

    // Crisp hairline cornered box base so box corners are always sharp
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = baseBorderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.85,
    );

    final double topLen = math.max(0.0, w - 2.0 * r);
    final double sideLen = math.max(0.0, h - 2.0 * r);
    final double arcLen = (math.pi / 2.0) * r;
    final double total = 2.0 * topLen + 2.0 * sideLen + 4.0 * arcLen;
    if (total <= 0) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final int count = (total / 9.0).round().clamp(8, 240);
    final double pattern = total / count;
    final double dash = pattern * 0.45;
    final double phase = (animation.value * 3.0 * pattern) % pattern;
    final double shift = reverse ? (pattern - phase) : phase;

    double d = shift - pattern;
    while (d < total) {
      final double s = math.max(0.0, d);
      final double e = math.min(total, d + dash);
      if (e > s) {
        _drawPerimeterInterval(canvas, w, h, r, topLen, sideLen, arcLen, s, e, paint);
      }
      d += pattern;
    }
  }

  void _drawPerimeterInterval(
    Canvas canvas,
    double w,
    double h,
    double r,
    double topLen,
    double sideLen,
    double arcLen,
    double s,
    double e,
    Paint paint,
  ) {
    final double b1 = topLen;
    final double b2 = b1 + arcLen;
    final double b3 = b2 + sideLen;
    final double b4 = b3 + arcLen;
    final double b5 = b4 + topLen;
    final double b6 = b5 + arcLen;
    final double b7 = b6 + sideLen;
    final double b8 = b7 + arcLen;

    // 1. Top edge
    if (topLen > 0 && s < b1 && e > 0.0) {
      final double o0 = math.max(s, 0.0);
      final double o1 = math.min(e, b1);
      if (o1 > o0) canvas.drawLine(Offset(r + o0, 0.0), Offset(r + o1, 0.0), paint);
    }

    // 2. Top-Right corner arc
    if (r > 0 && s < b2 && e > b1) {
      final double o0 = math.max(s, b1) - b1;
      final double o1 = math.min(e, b2) - b1;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(w - 2.0 * r, 0.0, 2.0 * r, 2.0 * r),
          -math.pi / 2.0 + o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }

    // 3. Right edge
    if (sideLen > 0 && s < b3 && e > b2) {
      final double o0 = math.max(s, b2) - b2;
      final double o1 = math.min(e, b3) - b2;
      if (o1 > o0) canvas.drawLine(Offset(w, r + o0), Offset(w, r + o1), paint);
    }

    // 4. Bottom-Right corner arc
    if (r > 0 && s < b4 && e > b3) {
      final double o0 = math.max(s, b3) - b3;
      final double o1 = math.min(e, b4) - b3;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(w - 2.0 * r, h - 2.0 * r, 2.0 * r, 2.0 * r),
          o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }

    // 5. Bottom edge
    if (topLen > 0 && s < b5 && e > b4) {
      final double o0 = math.max(s, b4) - b4;
      final double o1 = math.min(e, b5) - b4;
      if (o1 > o0) canvas.drawLine(Offset(w - r - o0, h), Offset(w - r - o1, h), paint);
    }

    // 6. Bottom-Left corner arc
    if (r > 0 && s < b6 && e > b5) {
      final double o0 = math.max(s, b5) - b5;
      final double o1 = math.min(e, b6) - b5;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(0.0, h - 2.0 * r, 2.0 * r, 2.0 * r),
          math.pi / 2.0 + o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }

    // 7. Left edge
    if (sideLen > 0 && s < b7 && e > b6) {
      final double o0 = math.max(s, b6) - b6;
      final double o1 = math.min(e, b7) - b6;
      if (o1 > o0) canvas.drawLine(Offset(0.0, h - r - o0), Offset(0.0, h - r - o1), paint);
    }

    // 8. Top-Left corner arc
    if (r > 0 && s < b8 && e > b7) {
      final double o0 = math.max(s, b7) - b7;
      final double o1 = math.min(e, b8) - b7;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(0.0, 0.0, 2.0 * r, 2.0 * r),
          math.pi + o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FastCornerDottedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.baseBorderColor != baseBorderColor ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.reverse != reverse;
  }
}

class _McpEndpointSpec {
  const _McpEndpointSpec({
    required this.method,
    required this.path,
    required this.description,
  });

  final String method;
  final String path;
  final String description;
}

class _McpEndpointsTable extends StatelessWidget {
  const _McpEndpointsTable();

  static const List<_McpEndpointSpec> _endpoints = [
    _McpEndpointSpec(
      method: 'GET',
      path: '/health, /status',
      description: 'Server health check, active platform, port, and connected client count.',
    ),
    _McpEndpointSpec(
      method: 'GET',
      path: '/sse, /events',
      description: 'Server-Sent Events stream for live annotation additions, status changes, and action requests.',
    ),
    _McpEndpointSpec(
      method: 'POST',
      path: '/mcp, /messages',
      description: 'JSON-RPC 2.0 protocol endpoint for agent tool invocations and initialization.',
    ),
    _McpEndpointSpec(
      method: 'GET',
      path: '/pending',
      description: 'Retrieves all active, submitted annotations across sessions.',
    ),
    _McpEndpointSpec(
      method: 'POST',
      path: '/sessions/{id}/action',
      description: 'Triggers a sync action and dispatches configured webhooks.',
    ),
    _McpEndpointSpec(
      method: 'POST',
      path: '/annotations/{id}/thread',
      description: 'Appends a comment from an agent or developer into the annotation thread.',
    ),
    _McpEndpointSpec(
      method: 'PATCH',
      path: '/annotations/{id}',
      description: 'Updates annotation status (open, in_progress, resolved, rejected).',
    ),
    _McpEndpointSpec(
      method: 'DELETE',
      path: '/annotations/{id}',
      description: 'Deletes a resolved or dismissed annotation.',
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
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 64.0,
                          child: Text('METHOD', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        SizedBox(
                          width: 210.0,
                          child: Text('ENDPOINT', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        Expanded(
                          child: Text('DESCRIPTION', style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(_endpoints.length, (idx) {
                  final endpoint = _endpoints[idx];
                  return Column(
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(endpoint)
                            : _buildDesktopRow(endpoint),
                      ),
                      if (idx < _endpoints.length - 1)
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

  Widget _buildDesktopRow(_McpEndpointSpec endpoint) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 64.0,
          child: _buildMethodText(endpoint.method),
        ),
        const SizedBox(width: 14.0),
        SizedBox(
          width: 210.0,
          child: Text(endpoint.path, style: AppTypography.codeMediumDarkBold),
        ),
        const SizedBox(width: 14.0),
        Expanded(
          child: Text(
            endpoint.description,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_McpEndpointSpec endpoint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildMethodText(endpoint.method),
            const SizedBox(width: 10.0),
            Expanded(
              child: Text(endpoint.path, style: AppTypography.codeMediumDarkBold),
            ),
          ],
        ),
        const SizedBox(height: 6.0),
        Text(
          endpoint.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }

  Widget _buildMethodText(String method) {
    final Color fg = switch (method) {
      'GET' => AppColors.accentBlueDark,
      'POST' => AppColors.accentGreenDark,
      'PATCH' => AppColors.accentAmberDeep,
      'DELETE' => AppColors.accentRedDark,
      _ => AppColors.textSecondary,
    };

    return Text(
      method,
      style: TextStyle(
        fontFamily: 'SF Mono',
        fontSize: 11.0,
        height: 1.45,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: fg,
      ),
    );
  }
}

class _McpToolSpec {
  const _McpToolSpec({
    required this.name,
    required this.params,
    required this.description,
  });

  final String name;
  final String params;
  final String description;
}

class _McpToolsCatalog extends StatelessWidget {
  const _McpToolsCatalog();

  static const List<_McpToolSpec> _tools = [
    _McpToolSpec(
      name: 'agentation_list_sessions',
      params: '—',
      description: 'List all active Flutter sessions and routes.',
    ),
    _McpToolSpec(
      name: 'agentation_get_session',
      params: 'sessionId?',
      description: 'Get a session and all of its annotations.',
    ),
    _McpToolSpec(
      name: 'agentation_get_pending',
      params: 'sessionId?',
      description: 'Get pending items for a session with source locations and bounds.',
    ),
    _McpToolSpec(
      name: 'agentation_get_all_pending',
      params: '—',
      description: 'Get all pending feedback, placement, and rearrange items across sessions.',
    ),
    _McpToolSpec(
      name: 'agentation_get_app_info',
      params: '—',
      description: 'Return app name, platform, viewport size, theme mode, and counts.',
    ),
    _McpToolSpec(
      name: 'agentation_acknowledge',
      params: 'annotationId*',
      description: 'Mark an annotation as acknowledged in the toolbar.',
    ),
    _McpToolSpec(
      name: 'agentation_resolve',
      params: 'annotationId*, summary?',
      description: 'Mark an annotation resolved with an optional summary.',
    ),
    _McpToolSpec(
      name: 'agentation_dismiss',
      params: 'annotationId*, reason*',
      description: 'Dismiss an annotation with a reason.',
    ),
    _McpToolSpec(
      name: 'agentation_reply',
      params: 'annotationId*, message*',
      description: 'Append a reply message to an annotation thread.',
    ),
    _McpToolSpec(
      name: 'agentation_watch_annotations',
      params: 'sessionId?, batchWindowSeconds?, timeoutSeconds?',
      description: 'Long-poll until new annotations arrive and return them as a batch.',
    ),
    _McpToolSpec(
      name: 'agentation_create_annotation',
      params: 'comment*, x?, y?, severity?',
      description: 'Create a pin on the live canvas with optional coordinates and severity.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 520.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                        child: const Row(
                          children: [
                            SizedBox(
                              width: 208.0,
                              child: Text('TOOL', style: AppTypography.overlineMiniMuted),
                            ),
                            SizedBox(width: 14.0),
                            SizedBox(
                              width: 120.0,
                              child: Text('PARAMETERS', style: AppTypography.overlineMiniMuted),
                            ),
                            SizedBox(width: 14.0),
                            Expanded(
                              child: Text('DESCRIPTION', style: AppTypography.overlineMiniMuted),
                            ),
                          ],
                        ),
                      ),
                      const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                    ],
                    ...List.generate(_tools.length, (idx) {
                      final tool = _tools[idx];
                      return Column(
                        children: [
                          Padding(
                            padding: AppInsets.h16v12,
                            child: isNarrow
                                ? _buildMobileRow(tool)
                                : _buildDesktopRow(tool),
                          ),
                          if (idx < _tools.length - 1)
                            const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            const Text(
              'Aliases: get_annotations · get_latest_annotation · resolve_annotation · clear_annotations   (* required, ? optional)',
              style: AppTypography.captionMuted,
            ),
          ],
        );
      },
    );
  }

  Widget _buildDesktopRow(_McpToolSpec tool) {
    final bool hasParams = tool.params != '—';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 208.0,
          child: Text(tool.name, style: AppTypography.codeMediumDarkBold),
        ),
        const SizedBox(width: 14.0),
        SizedBox(
          width: 120.0,
          child: Text(
            tool.params,
            style: TextStyle(
              fontFamily: 'SF Mono',
              fontSize: 11.0,
              height: 1.45,
              color: hasParams ? AppColors.textTertiary : AppColors.textMuted,
            ),
          ),
        ),
        const SizedBox(width: 14.0),
        Expanded(
          child: Text(
            tool.description,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_McpToolSpec tool) {
    final bool hasParams = tool.params != '—';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(tool.name, style: AppTypography.codeMediumDarkBold),
        if (hasParams) ...[
          const SizedBox(height: 4.0),
          Text(
            tool.params,
            style: const TextStyle(
              fontFamily: 'SF Mono',
              fontSize: 11.0,
              color: AppColors.textTertiary,
            ),
          ),
        ],
        const SizedBox(height: 6.0),
        Text(
          tool.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

typedef McpWebhooksSection = McpWebhooksPage;
