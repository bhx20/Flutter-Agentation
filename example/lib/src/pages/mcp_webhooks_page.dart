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
import '../components/flow_diagram_nodes.dart';
import '../components/segmented_tab_bar.dart';
import '../routes/app_router.dart';

/// Ordered subsections displayed in [McpWebhooksPage] and the sidebar tree.
const List<DocSubSection> kMcpSections = [
  DocSubSection(id: 'overview', title: AppStrings.navOverview),
  DocSubSection(id: 'installation', title: AppStrings.mcpSecInstallation),
  DocSubSection(id: 'quick-start', title: AppStrings.mcpSecQuickStart),
  DocSubSection(id: 'cli-commands', title: AppStrings.mcpSecCliCommands),
  DocSubSection(id: 'server-options', title: AppStrings.mcpSecServerOptions),
  DocSubSection(id: 'browser-origins', title: AppStrings.mcpSecBrowserOrigins),
  DocSubSection(id: 'mcp-tools', title: AppStrings.mcpSecTools),
  DocSubSection(id: 'hands-free-mode', title: AppStrings.mcpSecHandsFree),
  DocSubSection(id: 'critique-mode', title: AppStrings.mcpSecCritique),
  DocSubSection(id: 'self-driving-mode', title: AppStrings.mcpSecSelfDriving),
  DocSubSection(id: 'dart-types', title: AppStrings.mcpSecDartTypes),
];

class McpWebhooksPage extends StatelessWidget {
  const McpWebhooksPage({super.key, this.sectionKeys = const {}});

  final Map<String, GlobalKey> sectionKeys;

  Key? _keyFor(String id) => sectionKeys[id];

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
              key: _keyFor('overview'),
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
                AgentationIcons.layout(
                  size: AppDimensions.d18,
                  color: AppColors.textDark,
                ),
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
            const Padding(padding: AppInsets.t16, child: McpSequenceDiagram()),
          ],
        ),
        AppDimensions.h48,

        // ── 2b. Installation ──
        Text(
          AppStrings.mcpInstallTitle,
          key: _keyFor('installation'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpInstallDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          label: AppStrings.installStep1CliLabel,
          code: AppStrings.installStep1CliCode,
          maxHeight: null,
        ),
        AppDimensions.h48,

        // ── 3. Quick Start Section (Matching Official Agentation) ──
        Text(
          AppStrings.mcpQuickStartTitle,
          key: _keyFor('quick-start'),
          style: AppTypography.h2,
        ),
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
          label: AppStrings.installStep1CliLabel,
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
          label: AppStrings.installStep1CliLabel,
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
          label: AppStrings.installStep2File,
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
                Text(
                  AppStrings.mcpCliCommandsTitle,
                  key: _keyFor('cli-commands'),
                  style: AppTypography.h3,
                ),
                AppDimensions.h12,
                _buildSnippet(
                  label: AppStrings.mcpCliTerminalLabel,
                  code:
                      '''${AppStrings.mcpCliCommand1}\n\n${AppStrings.mcpCliCommand2}\n\n${AppStrings.mcpCliCommand3}\n\n${AppStrings.mcpCliCommand4}''',
                ),
              ],
            ),
            AppDimensions.h28,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.mcpServerOptionsTitle,
                  key: _keyFor('server-options'),
                  style: AppTypography.h3,
                ),
                AppDimensions.h12,
                _buildSnippet(
                  label: AppStrings.mcpCliFlagsLabel,
                  code:
                      '''${AppStrings.mcpServerOpt1}\n\n${AppStrings.mcpServerOpt2}''',
                ),
              ],
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 4b. Browser Origins & Delivery ──
        Text(
          AppStrings.mcpBrowserOriginsTitle,
          key: _keyFor('browser-origins'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpBrowserOriginsDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          label: AppStrings.mcpBridgeLabel,
          code: AppStrings.mcpBridgeCode,
          maxHeight: null,
        ),
        AppDimensions.h48,

        // ── 5. MCP Tools Catalog (11 Primary JSON-RPC Tools) ──
        Text(
          AppStrings.mcpToolsTitle,
          key: _keyFor('mcp-tools'),
          style: AppTypography.h2,
        ),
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
                        child: const Text(
                          AppStrings.mcpIpAll,
                          style: AppTypography.codeSmall,
                        ),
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
                        child: const Text(
                          AppStrings.mcpIpLocal,
                          style: AppTypography.codeSmall,
                        ),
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

        // Hands-Free Mode
        _buildModeCard(
          headingKey: _keyFor('hands-free-mode'),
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

        // Critique Mode
        _buildModeCard(
          headingKey: _keyFor('critique-mode'),
          title: AppStrings.mcpModeCritiqueTitle,
          desc: AppStrings.mcpModeCritiqueDesc,
          steps: AppStrings.mcpModeCritiqueSteps,
          exampleTitle: AppStrings.mcpModeCritiqueExampleTitle,
          exampleSnippet: AppStrings.mcpModeCritiqueExample,
          exampleMinHeight: 68.0,
        ),
        AppDimensions.h32,

        // Self-Driving Mode
        _buildModeCard(
          headingKey: _keyFor('self-driving-mode'),
          title: AppStrings.mcpModeSelfDrivingTitle,
          desc: AppStrings.mcpModeSelfDrivingDesc,
          steps: AppStrings.mcpModeSelfDrivingSteps,
        ),
        AppDimensions.h48,

        // ── 9. Dart Types & Schemas ──
        Text(
          AppStrings.mcpTypesTitle,
          key: _keyFor('dart-types'),
          style: AppTypography.h2,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpTypesDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        _buildSnippet(
          label: AppStrings.mcpDartModelLabel,
          code: AppStrings.mcpTypesCodeSnippet,
          minHeight: 420.0,
          maxHeight: 680.0,
        ),
      ],
    );
  }

  Widget _buildModeCard({
    Key? headingKey,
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
        Text(title, key: headingKey, style: AppTypography.h3),
        AppDimensions.h8,
        Text(desc, style: AppTypography.bodySmallSecondary),
        AppDimensions.h12,
        ...List.generate(steps.length, (idx) {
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
                    steps[idx],
                    style: AppTypography.bodySmallSecondary.copyWith(
                      height: 1.5,
                    ),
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
            label: AppStrings.mcpAgentRulesLabel,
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
                    Flexible(
                      child: SegmentedTabBar(
                        tabs: AppStrings.mcpDiagramTabs,
                        selectedIndex: flowMode,
                        onSelected: (idx) => _flowModeNotifier.value = idx,
                      ),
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
                    FlowLegendItem(
                      color: showInbound
                          ? AppColors.accentBlue
                          : AppColors.borderMedium,
                      label: AppStrings.mcpDiagLegendInbound,
                    ),
                    FlowLegendItem(
                      color: showOutbound
                          ? AppColors.textPrimary
                          : AppColors.borderMedium,
                      label: AppStrings.mcpDiagLegendOutbound,
                    ),
                    const FlowLegendItem(
                      color: AppColors.slateMuted,
                      label: AppStrings.mcpDiagLegendStore,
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
          child: FlowNodeBox(
            title: AppStrings.mcpDiagFlutterTitle,
            subtitle: AppStrings.mcpDiagFlutterSub,
            icon: Icons.widgets_outlined,
            animation: _streamController,
            borderColor: showInbound
                ? AppColors.accentBlue.withValues(alpha: 0.7)
                : AppColors.slateMuted.withValues(alpha: 0.55),
            radius: 8.0,
          ),
        ),

        // ── Connector 1: Client ↔ HTTP ──
        HorizontalFlowConnector(
          width: connW,
          height: 60.0,
          topLabel: AppStrings.mcpDiagPostLabel,
          bottomLabel: AppStrings.mcpDiagSseLabel,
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
        HorizontalFlowConnector(
          width: connW,
          height: 60.0,
          topLabel: AppStrings.mcpDiagPendingLabel,
          bottomLabel: AppStrings.mcpDiagResolveLabel,
          animation: _streamController,
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),

        // ── Right Zone: AI Agent ──
        SizedBox(
          width: cardW,
          height: 60.0,
          child: FlowNodeBox(
            title: AppStrings.mcpDiagAgentTitle,
            subtitle: AppStrings.mcpDiagAgentSub,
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
        Row(
          children: [
            SizedBox(
              width: subCardW,
              height: 60.0,
              child: FlowNodeBox(
                title: AppStrings.mcpDiagHttpTitle,
                subtitle: AppStrings.mcpDiagHttpSub,
                icon: Icons.dns_outlined,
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
                title: AppStrings.mcpDiagMcpTitle,
                subtitle: AppStrings.mcpDiagMcpSub,
                icon: Icons.hub_outlined,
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
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),

        SizedBox(
          width: width,
          height: 46.0,
          child: FlowNodeBox(
            title: AppStrings.mcpDiagStoreTitle,
            subtitle: AppStrings.mcpDiagStoreSub,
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
          child: FlowNodeBox(
            title: AppStrings.mcpDiagFlutterTitle,
            subtitle: AppStrings.mcpDiagFlutterSub,
            icon: Icons.widgets_outlined,
            animation: _streamController,
            borderColor: AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
          ),
        ),
        MobileVerticalFlowConnector(
          leftLabel: AppStrings.mcpDiagPostLabel,
          rightLabel: AppStrings.mcpDiagSseLabel,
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
        MobileVerticalFlowConnector(
          leftLabel: AppStrings.mcpDiagPendingLabel,
          rightLabel: AppStrings.mcpDiagResolveLabel,
          animation: _streamController,
          showInbound: showInbound,
          showOutbound: showOutbound,
        ),
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: FlowNodeBox(
            title: AppStrings.mcpDiagAgentTitle,
            subtitle: AppStrings.mcpDiagAgentSub,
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

typedef _McpEndpointSpec = ({String method, String path, String description});

class _McpEndpointsTable extends StatelessWidget {
  const _McpEndpointsTable();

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
                          width: 64.0,
                          child: Text(
                            AppStrings.mcpColMethod,
                            style: AppTypography.overlineMiniMuted,
                          ),
                        ),
                        AppDimensions.w14,
                        SizedBox(
                          width: 210.0,
                          child: Text(
                            AppStrings.mcpColEndpoint,
                            style: AppTypography.overlineMiniMuted,
                          ),
                        ),
                        AppDimensions.w14,
                        Expanded(
                          child: Text(
                            AppStrings.mcpColDescription,
                            style: AppTypography.overlineMiniMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    color: AppColors.borderSubtle,
                    height: AppDimensions.d1,
                  ),
                ],
                ...List.generate(AppStrings.mcpEndpoints.length, (idx) {
                  final endpoint = AppStrings.mcpEndpoints[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(endpoint)
                            : _buildDesktopRow(endpoint),
                      ),
                      if (idx < AppStrings.mcpEndpoints.length - 1)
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

  Widget _buildDesktopRow(_McpEndpointSpec endpoint) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 64.0, child: _buildMethodText(endpoint.method)),
        AppDimensions.w14,
        SizedBox(
          width: 210.0,
          child: Text(endpoint.path, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w14,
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
            AppDimensions.w10,
            Expanded(
              child: Text(
                endpoint.path,
                style: AppTypography.codeMediumDarkBold,
              ),
            ),
          ],
        ),
        AppDimensions.h6,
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
      style: AppTypography.tableMonoCell.copyWith(
        fontSize: 11.0,
        height: 1.45,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: fg,
      ),
    );
  }
}

typedef _McpToolSpec = ({String name, String params, String description});

class _McpToolsCatalog extends StatelessWidget {
  const _McpToolsCatalog();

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
                        padding: AppInsets.h16v10,
                        child: const Row(
                          children: [
                            SizedBox(
                              width: 208.0,
                              child: Text(
                                AppStrings.mcpColTool,
                                style: AppTypography.overlineMiniMuted,
                              ),
                            ),
                            AppDimensions.w14,
                            SizedBox(
                              width: 120.0,
                              child: Text(
                                AppStrings.mcpColParams,
                                style: AppTypography.overlineMiniMuted,
                              ),
                            ),
                            AppDimensions.w14,
                            Expanded(
                              child: Text(
                                AppStrings.mcpColDescription,
                                style: AppTypography.overlineMiniMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(
                        color: AppColors.borderSubtle,
                        height: AppDimensions.d1,
                      ),
                    ],
                    ...List.generate(AppStrings.mcpTools.length, (idx) {
                      final tool = AppStrings.mcpTools[idx];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: AppInsets.h16v12,
                            child: isNarrow
                                ? _buildMobileRow(tool)
                                : _buildDesktopRow(tool),
                          ),
                          if (idx < AppStrings.mcpTools.length - 1)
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
            ),
            AppDimensions.h10,
            const Text(
              AppStrings.mcpToolsAliasesNote,
              style: AppTypography.captionMuted,
            ),
          ],
        );
      },
    );
  }

  Widget _buildDesktopRow(_McpToolSpec tool) {
    final bool hasParams = tool.params != AppStrings.mcpDashNone;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 208.0,
          child: Text(tool.name, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w14,
        SizedBox(
          width: 120.0,
          child: Text(
            tool.params,
            style: AppTypography.tableMonoCell.copyWith(
              fontSize: 11.0,
              height: 1.45,
              color: hasParams ? AppColors.textTertiary : AppColors.textMuted,
            ),
          ),
        ),
        AppDimensions.w14,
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
    final bool hasParams = tool.params != AppStrings.mcpDashNone;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(tool.name, style: AppTypography.codeMediumDarkBold),
        if (hasParams) ...[
          AppDimensions.h4,
          Text(
            tool.params,
            style: AppTypography.tableMonoCell.copyWith(
              fontSize: 11.0,
              color: AppColors.textTertiary,
            ),
          ),
        ],
        AppDimensions.h6,
        Text(
          tool.description,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

typedef McpWebhooksSection = McpWebhooksPage;
