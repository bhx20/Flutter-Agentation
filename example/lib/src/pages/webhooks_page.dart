import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../components/code_snippet_box.dart';
import '../components/flow_diagram_nodes.dart';
import '../components/segmented_tab_bar.dart';
import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Documentation page covering Flutter Agentation HTTP webhook setup,
/// runtime testing, headers, retry policy, payload schemas, and events.
class WebhooksPage extends StatefulWidget {
  const WebhooksPage({super.key});

  @override
  State<WebhooksPage> createState() => _WebhooksPageState();
}

class _WebhooksPageState extends State<WebhooksPage> {
  final ValueNotifier<int> _selectedPayloadTab = ValueNotifier<int>(0);

  @override
  void dispose() {
    _selectedPayloadTab.dispose();
    super.dispose();
  }

  String _getActivePayloadJson(int selectedTab) {
    switch (selectedTab) {
      case 1:
        return AppStrings.webhooksSlackJsonSnippet;
      case 2:
        return AppStrings.webhooksDiscordJsonSnippet;
      case 0:
      default:
        return AppStrings.webhooksGenericJsonSnippet;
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
              AppStrings.webhooksHeadline,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: const Text(
                AppStrings.webhooksOverviewBody,
                style: AppTypography.bodyMediumLoose,
              ),
            ),
          ],
        ),
        AppDimensions.h28,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h28,

        // ── 2. Visual Webhook Architecture Sequence Flow ──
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
                  AppStrings.webhooksFlowTitle,
                  style: AppTypography.sectionItemTitleBold,
                ),
                const Text(
                  AppStrings.webhooksFlowSubtitle,
                  style: AppTypography.bodySmallTertiary,
                ),
              ],
            ),
            const Padding(
              padding: AppInsets.t16,
              child: WebhookSequenceDiagram(),
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 3. Configure & Test Webhook Endpoint ──
        const Text(AppStrings.webhooksConfigTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksConfigDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: AppStrings.installStep2File,
          code: AppStrings.webhooksConfigSnippet,
        ),
        AppDimensions.h24,

        // Step 2: Runtime Toolbar Config & Test Ping
        const Text(AppStrings.webhooksRuntimeTitle, style: AppTypography.h3),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksRuntimeDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h10,
        for (final bullet in AppStrings.webhooksRuntimeBullets)
          _WebhookBullet(bullet),
        AppDimensions.h24,

        // Step 3: Programmatic Dispatch
        const Text(AppStrings.webhooksProgrammaticTitle, style: AppTypography.h3),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksProgrammaticDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.webhooksProgrammaticLabel,
          code: AppStrings.webhooksCustomDispatchSnippet,
        ),
        AppDimensions.h48,

        // ── 3. HTTP Headers Reference ──
        const Text(AppStrings.webhooksHeadersTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksHeadersDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _WebhookHeadersTable(),
        AppDimensions.h48,

        // ── 4. Headers & Payload Examples ──
        const Text(AppStrings.webhooksPayloadTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksPayloadDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        ValueListenableBuilder<int>(
          valueListenable: _selectedPayloadTab,
          builder: (context, selectedTab, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedTabBar(
                  tabs: AppStrings.webhooksPayloadTabs,
                  selectedIndex: selectedTab,
                  onSelected: (idx) => _selectedPayloadTab.value = idx,
                ),
                AppDimensions.h16,
                const CodeSnippetBox(
                  label: AppStrings.webhooksHttpHeadersLabel,
                  code: AppStrings.webhooksHttpHeadersSnippet,
                ),
                AppDimensions.h16,
                CodeSnippetBox(
                  label: AppStrings.webhooksPayloadSchemaLabel,
                  code: _getActivePayloadJson(selectedTab),
                  maxHeight: 420.0,
                ),
              ],
            );
          },
        ),
        AppDimensions.h48,

        // ── 5. Webhook Delivery & Retries ──
        const Text(AppStrings.mcpOriginsDeliveryTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpDeliveryBody,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _RetryPolicyTable(),
        AppDimensions.h48,

        // ── 6. Webhook Events Reference ──
        const Text(AppStrings.webhooksEventsTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksEventsDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _WebhookEventsTable(),
        AppDimensions.h48,

        // ── 7. Receiver Deduplication Example ──
        const Text(AppStrings.webhooksRetriesServerTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksRetriesServerDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: AppStrings.webhooksHandlerFile,
          code: AppStrings.webhooksReceiverSnippet,
        ),
      ],
    );
  }
}

class _WebhookBullet extends StatelessWidget {
  const _WebhookBullet(this.text);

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

typedef _WebhookHeaderSpec = ({String header, String example, String purpose});

class _WebhookHeadersTable extends StatelessWidget {
  const _WebhookHeadersTable();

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
                          width: 196.0,
                          child: Text(AppStrings.webhooksColHeader, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        SizedBox(
                          width: 148.0,
                          child: Text(AppStrings.webhooksColExample, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        Expanded(
                          child: Text(AppStrings.webhooksColPurpose, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.webhooksHeaders.length, (idx) {
                  final item = AppStrings.webhooksHeaders[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < AppStrings.webhooksHeaders.length - 1)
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

  Widget _buildDesktopRow(_WebhookHeaderSpec item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 196.0,
          child: Text(item.header, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w14,
        SizedBox(
          width: 148.0,
          child: Text(
            item.example,
            style: AppTypography.tableMonoCellMuted.copyWith(
              fontSize: 11.0,
              height: 1.45,
            ),
          ),
        ),
        AppDimensions.w14,
        Expanded(
          child: Text(
            item.purpose,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_WebhookHeaderSpec item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.header, style: AppTypography.codeMediumDarkBold),
        AppDimensions.h4,
        Text(
          item.example,
          style: AppTypography.tableMonoCellMuted.copyWith(fontSize: 11.0),
        ),
        AppDimensions.h6,
        Text(
          item.purpose,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

typedef _RetryPolicySpec = ({String setting, String value, String behavior});

class _RetryPolicyTable extends StatelessWidget {
  const _RetryPolicyTable();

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
                          width: 140.0,
                          child: Text(AppStrings.webhooksColSetting, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        SizedBox(
                          width: 100.0,
                          child: Text(AppStrings.webhooksColDefault, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        Expanded(
                          child: Text(AppStrings.webhooksColBehavior, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.webhooksRetryPolicies.length, (idx) {
                  final policy = AppStrings.webhooksRetryPolicies[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(policy)
                            : _buildDesktopRow(policy),
                      ),
                      if (idx < AppStrings.webhooksRetryPolicies.length - 1)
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

  Widget _buildDesktopRow(_RetryPolicySpec policy) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140.0,
          child: Text(policy.setting, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w14,
        SizedBox(
          width: 100.0,
          child: Text(
            policy.value,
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
            policy.behavior,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_RetryPolicySpec policy) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(policy.setting, style: AppTypography.codeMediumDarkBold),
            AppDimensions.w10,
            Text(
              policy.value,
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
          policy.behavior,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

typedef _WebhookEventSpec = ({String event, String payloadKeys, String description});

class _WebhookEventsTable extends StatelessWidget {
  const _WebhookEventsTable();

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
                          width: 176.0,
                          child: Text(AppStrings.webhooksColEvent, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        SizedBox(
                          width: 152.0,
                          child: Text(AppStrings.webhooksColPayloadKeys, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w14,
                        Expanded(
                          child: Text(AppStrings.mcpColDescription, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(AppStrings.webhooksEvents.length, (idx) {
                  final item = AppStrings.webhooksEvents[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < AppStrings.webhooksEvents.length - 1)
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

  Widget _buildDesktopRow(_WebhookEventSpec item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 176.0,
          child: Text(item.event, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w14,
        SizedBox(
          width: 152.0,
          child: Text(
            item.payloadKeys,
            style: AppTypography.tableMonoCellMuted.copyWith(
              fontSize: 11.0,
              height: 1.45,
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

  Widget _buildMobileRow(_WebhookEventSpec item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.event, style: AppTypography.codeMediumDarkBold),
        AppDimensions.h4,
        Text(
          item.payloadKeys,
          style: AppTypography.tableMonoCellMuted.copyWith(fontSize: 11.0),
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

/// Interactive animated Webhook dispatch, deduplication header, and retry backoff diagram,
/// matching [McpSequenceDiagram] topology and streaming motion.
class WebhookSequenceDiagram extends StatefulWidget {
  const WebhookSequenceDiagram({super.key});

  @override
  State<WebhookSequenceDiagram> createState() => _WebhookSequenceDiagramState();
}

class _WebhookSequenceDiagramState extends State<WebhookSequenceDiagram>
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
            final bool showDispatch = flowMode == 0 || flowMode == 1;
            final bool showRetryAck = flowMode == 0 || flowMode == 2;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: SegmentedTabBar(
                        tabs: AppStrings.webhooksDiagramTabs,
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
                        showDispatch: showDispatch,
                        showRetryAck: showRetryAck,
                      );
                    }
                    return _buildDesktopBridge(
                      width: totalWidth,
                      showDispatch: showDispatch,
                      showRetryAck: showRetryAck,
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
                      color: showDispatch ? AppColors.accentBlue : AppColors.borderMedium,
                      label: AppStrings.webhooksDiagLegendDispatch,
                    ),
                    FlowLegendItem(
                      color: showRetryAck ? AppColors.textPrimary : AppColors.borderMedium,
                      label: AppStrings.webhooksDiagLegendRetry,
                    ),
                    const FlowLegendItem(
                      color: AppColors.slateMuted,
                      label: AppStrings.webhooksDiagLegendBackoff,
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
    required bool showDispatch,
    required bool showRetryAck,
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
            title: AppStrings.webhooksDiagAppTitle,
            subtitle: AppStrings.webhooksDiagAppSub,
            icon: Icons.widgets_outlined,
            animation: _streamController,
            borderColor: showDispatch
                ? AppColors.accentBlue.withValues(alpha: 0.7)
                : AppColors.slateMuted.withValues(alpha: 0.55),
            radius: 8.0,
          ),
        ),
        HorizontalFlowConnector(
          width: connW,
          height: 60.0,
          topLabel: AppStrings.webhooksDiagNotifyLabel,
          bottomLabel: AppStrings.webhooksDiagOkLabel,
          animation: _streamController,
          showInbound: showDispatch,
          showOutbound: showRetryAck,
        ),
        SizedBox(
          width: centerW,
          child: _buildDispatcherZone(
            width: centerW,
            showDispatch: showDispatch,
            showRetryAck: showRetryAck,
          ),
        ),
        HorizontalFlowConnector(
          width: connW,
          height: 60.0,
          topLabel: AppStrings.webhooksDiagPostLabel,
          bottomLabel: AppStrings.webhooksDiagRetryCodesLabel,
          animation: _streamController,
          showInbound: showDispatch,
          showOutbound: showRetryAck,
        ),
        SizedBox(
          width: cardW,
          height: 60.0,
          child: FlowNodeBox(
            title: AppStrings.webhooksDiagHostTitle,
            subtitle: AppStrings.webhooksDiagHostSub,
            icon: Icons.webhook_outlined,
            animation: _streamController,
            borderColor: showRetryAck
                ? AppColors.textPrimary.withValues(alpha: 0.65)
                : AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
            reverseBorder: showRetryAck && !showDispatch,
          ),
        ),
      ],
    );
  }

  Widget _buildDispatcherZone({
    required double width,
    required bool showDispatch,
    required bool showRetryAck,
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
                title: AppStrings.webhooksDiagDispatcherTitle,
                subtitle: AppStrings.webhooksDiagDispatcherSub,
                icon: Icons.send_outlined,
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
                title: AppStrings.webhooksDiagPolicyTitle,
                subtitle: AppStrings.webhooksDiagPolicySub,
                icon: Icons.sync_outlined,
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
          showInbound: showDispatch,
          showOutbound: showRetryAck,
        ),
        SizedBox(
          width: width,
          height: 46.0,
          child: FlowNodeBox(
            title: AppStrings.webhooksDiagBackoffTitle,
            subtitle: AppStrings.webhooksDiagBackoffSub,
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
    required bool showDispatch,
    required bool showRetryAck,
  }) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: FlowNodeBox(
            title: AppStrings.webhooksDiagAppTitle,
            subtitle: AppStrings.webhooksDiagAppSub,
            icon: Icons.widgets_outlined,
            animation: _streamController,
            borderColor: AppColors.accentBlue.withValues(alpha: 0.7),
            radius: 8.0,
          ),
        ),
        MobileVerticalFlowConnector(
          leftLabel: AppStrings.webhooksDiagNotifyLabel,
          rightLabel: AppStrings.webhooksDiagOkLabel,
          animation: _streamController,
          showInbound: showDispatch,
          showOutbound: showRetryAck,
        ),
        LayoutBuilder(
          builder: (context, constraints) => _buildDispatcherZone(
            width: constraints.maxWidth,
            showDispatch: showDispatch,
            showRetryAck: showRetryAck,
          ),
        ),
        MobileVerticalFlowConnector(
          leftLabel: AppStrings.webhooksDiagPostLabel,
          rightLabel: AppStrings.webhooksDiagRetryCodesLabel,
          animation: _streamController,
          showInbound: showDispatch,
          showOutbound: showRetryAck,
        ),
        SizedBox(
          width: double.infinity,
          height: 58.0,
          child: FlowNodeBox(
            title: AppStrings.webhooksDiagHostTitle,
            subtitle: AppStrings.webhooksDiagHostSub,
            icon: Icons.webhook_outlined,
            animation: _streamController,
            borderColor: AppColors.textPrimary.withValues(alpha: 0.65),
            radius: 8.0,
          ),
        ),
      ],
    );
  }
}
