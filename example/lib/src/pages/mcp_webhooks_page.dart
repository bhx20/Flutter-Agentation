import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../constants/app_strings.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_colors.dart';
import 'package:flutter_agentation/flutter_agentation.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import '../components/copy_action_button.dart';
import '../components/code_snippet_box.dart';

class McpWebhooksPage extends StatefulWidget {
  const McpWebhooksPage({super.key});

  @override
  State<McpWebhooksPage> createState() => _McpWebhooksPageState();
}

class _McpWebhooksPageState extends State<McpWebhooksPage> {
  final ValueNotifier<int> _selectedPayloadTab = ValueNotifier<int>(0);

  @override
  void dispose() {
    _selectedPayloadTab.dispose();
    super.dispose();
  }

  final List<String> _tabs = ['Generic JSON', 'Slack Incoming', 'Discord Webhook'];

  static const String _httpHeaders = '''Content-Type: application/json
User-Agent: FlutterAgentation-Webhook/1.0
X-Agentation-Delivery: 8fa31b20-1a22-4876-90c7-bfef04423019
X-Agentation-Event: annotation_created
X-Agentation-Timestamp: 1747578720
X-Agentation-Signature: sha256=d3f789ab5c81...''';

  static const String _genericJson = '''{
  "event": "annotation_created",
  "id": "ann_1729864200000",
  "timestamp": "2025-05-18T14:32:00Z",
  "coordinates": {
    "x": 140.0,
    "y": 280.0,
    "width": 190.0,
    "height": 56.0
  },
  "widget": {
    "type": "ElevatedButton",
    "key": "action_btn",
    "ancestry": "Scaffold > SafeArea > Padding > ElevatedButton",
    "sourceLocation": "lib/screens/dashboard.dart:64"
  },
  "comment": "Change to primary style with 24.0 padding",
  "author": "developer@flutteragentation.dev"
}''';

  static const String _slackJson = '''{
  "text": "New visual feedback submitted on ElevatedButton",
  "blocks": [
    {
      "type": "section",
      "text": {
        "type": "mrkdwn",
        "text": "*Visual Pin:* `lib/screens/dashboard.dart:64`\\n*Comment:* Change to primary style with 24.0 padding"
      }
    }
  ]
}''';

  static const String _discordJson = '''{
  "content": "**Flutter Agentation Feedback Event**",
  "embeds": [
    {
      "title": "ElevatedButton (dashboard.dart:64)",
      "description": "Change to primary style with 24.0 padding",
      "color": 2451950
    }
  ]
}''';

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    final tools = [
      (name: AppStrings.mcpTool1Name, desc: AppStrings.mcpTool1Desc),
      (name: AppStrings.mcpTool2Name, desc: AppStrings.mcpTool2Desc),
      (name: AppStrings.mcpTool3Name, desc: AppStrings.mcpTool3Desc),
      (name: AppStrings.mcpTool4Name, desc: AppStrings.mcpTool4Desc),
      (name: AppStrings.mcpTool5Name, desc: AppStrings.mcpTool5Desc),
      (name: AppStrings.mcpTool6Name, desc: AppStrings.mcpTool6Desc),
      (name: AppStrings.mcpTool7Name, desc: AppStrings.mcpTool7Desc),
      (name: AppStrings.mcpTool8Name, desc: AppStrings.mcpTool8Desc),
      (name: AppStrings.mcpTool9Name, desc: AppStrings.mcpTool9Desc),
    ];

    final endpoints = [
      (method: 'GET', path: '/health, /status', desc: 'Server health check, active platform, port, and connected client count'),
      (method: 'GET', path: '/sse, /events', desc: 'Server-Sent Events stream for live annotation additions, status changes, and action requests'),
      (method: 'POST', path: '/mcp, /messages', desc: 'JSON-RPC 2.0 protocol endpoint for agent tool invocations and initialization'),
      (method: 'GET', path: '/pending', desc: 'Retrieves all active, submitted annotations across sessions'),
      (method: 'POST', path: '/sessions/{id}/action', desc: 'Triggers a sync action and dispatches configured webhooks'),
      (method: 'POST', path: '/annotations/{id}/thread', desc: 'Appends a comment from an agent or developer into the annotation thread'),
      (method: 'PATCH', path: '/annotations/{id}', desc: 'Updates annotation status (open, in_progress, resolved, rejected)'),
      (method: 'DELETE', path: '/annotations/{id}', desc: 'Deletes a resolved or dismissed annotation'),
    ];

    final retryStats = [
      (title: 'Max 4 tries', sub: '1 initial + 3 retries', label: 'ATTEMPTS'),
      (title: 'Exponential', sub: 'base * 2^(n)', label: 'FORMULA'),
      (title: '0% – 25%', sub: 'Prevents stampede', label: 'JITTER VARIANCE'),
      (title: '30 Seconds', sub: 'Ceiling limit per retry', label: 'MAX DELAY CAP'),
      (title: 'Retry-After', sub: 'Parses HTTP header', label: 'RATE LIMITING'),
      (title: '429 & 5xx', sub: 'Auto recover', label: 'TRIGGERS'),
    ];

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
                    AppStrings.mcpOverviewTitle,
                    style: AppTypography.h3,
                  ),
                  AppDimensions.h8,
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

        // ── 2. Visual Architecture Sequence Flow Container ──
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: AppInsets.h20v14,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d12,
                  runSpacing: AppDimensions.d8,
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
                    Container(
                      padding: AppInsets.h8v4,
                      decoration: BoxDecoration(
                        color: AppColors.pageBackground,
                        borderRadius: AppRadii.rounded6,
                        border: Border.all(color: AppColors.borderSubtle),
                      ),
                      child: const Text(
                        AppStrings.mcpDiagramBadge,
                        style: AppTypography.codeSmallSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              Padding(
                padding: AppInsets.all24,
                child: const McpSequenceDiagram(),
              ),
            ],
          ),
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
        Wrap(
          spacing: AppDimensions.d24,
          runSpacing: AppDimensions.d24,
          children: [
            SizedBox(
              width: isMobile ? double.infinity : AppDimensions.d480,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(AppStrings.mcpCliCommandsTitle, style: AppTypography.h3),
                  AppDimensions.h12,
                  _buildSnippet(
                    label: 'CLI Terminal',
                    code: '''${AppStrings.mcpCliCommand1}\n${AppStrings.mcpCliCommand2}\n${AppStrings.mcpCliCommand3}\n${AppStrings.mcpCliCommand4}''',
                  ),
                ],
              ),
            ),
            SizedBox(
              width: isMobile ? double.infinity : AppDimensions.d480,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(AppStrings.mcpServerOptionsTitle, style: AppTypography.h3),
                  AppDimensions.h12,
                  _buildSnippet(
                    label: 'CLI Flags',
                    code: '''${AppStrings.mcpServerOpt1}\n${AppStrings.mcpServerOpt2}\n${AppStrings.mcpServerOpt3}\n${AppStrings.mcpServerOpt4}''',
                  ),
                ],
              ),
            ),
          ],
        ),
        AppDimensions.h48,

        // ── 5. Browser Origins & Resilient Delivery ──
        const Text(AppStrings.mcpOriginsDeliveryTitle, style: AppTypography.h3),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpOriginsBody1,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        _buildSnippet(
          label: 'Environment Variable / CLI',
          code: AppStrings.mcpOriginsCode,
        ),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpOriginsBody2,
          style: AppTypography.captionTertiary,
        ),
        AppDimensions.h10,
        const Text(
          AppStrings.mcpDeliveryBody,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h24,

        // Webhook Delivery Flow & Reliability Stats
        Container(
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: AppInsets.h16v12,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d8,
                  runSpacing: AppDimensions.d4,
                  children: const [
                    Text('RELIABILITY & RETRY POLICY', style: AppTypography.overlineMini),
                    Text('RFC 7231 Compliant', style: AppTypography.captionMuted),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              Padding(
                padding: AppInsets.all20,
                child: Wrap(
                  spacing: AppDimensions.d24,
                  runSpacing: AppDimensions.d18,
                  children: retryStats.map((s) {
                    return SizedBox(
                      width: isMobile ? AppDimensions.d140 : AppDimensions.d170,
                      child: _buildStatItem(s.label, s.title, s.sub),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        AppDimensions.h28,

        // Webhook Payload Presets Container
        Container(
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: AppInsets.h16v12,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d12,
                  runSpacing: AppDimensions.d8,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppDimensions.d8,
                      runSpacing: AppDimensions.d4,
                      children: [
                        AgentationIcons.wireframe(size: AppDimensions.d16, color: AppColors.textDark),
                        const Text(
                          'WEBHOOK PAYLOAD PRESETS',
                          style: AppTypography.overlineDark,
                        ),
                        const Text(
                          'POST /api/webhooks/agentation',
                          style: AppTypography.codeSmallTertiary,
                        ),
                      ],
                    ),
                    ValueListenableBuilder<int>(
                      valueListenable: _selectedPayloadTab,
                      builder: (context, selectedTab, _) {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(_tabs.length, (idx) {
                              final isSelected = selectedTab == idx;
                              return Padding(
                                padding: AppInsets.l6,
                                child: InkWell(
                                  onTap: () => _selectedPayloadTab.value = idx,
                                  borderRadius: AppRadii.rounded6,
                                  child: Container(
                                    padding: AppInsets.h10v5,
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppColors.textDark : AppColors.pageBackground,
                                      borderRadius: AppRadii.rounded6,
                                      border: Border.all(
                                        color: isSelected ? AppColors.textDark : AppColors.borderSubtle,
                                      ),
                                    ),
                                    child: Text(
                                      _tabs[idx],
                                      style: isSelected ? AppTypography.captionBold.copyWith(color: AppColors.textWhite) : AppTypography.captionSecondary,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              Padding(
                padding: AppInsets.all20,
                child: ValueListenableBuilder<int>(
                  valueListenable: _selectedPayloadTab,
                  builder: (context, selectedTab, _) {
                    return isMobile
                        ? Column(
                            children: [
                              _buildCodeSnippetBox('HTTP Headers', _httpHeaders),
                              AppDimensions.h16,
                              _buildCodeSnippetBox('Generic JSON Schema application/json', _getActivePayloadJson(selectedTab)),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _buildCodeSnippetBox('HTTP Headers', _httpHeaders)),
                              AppDimensions.w16,
                              Expanded(child: _buildCodeSnippetBox('Generic JSON Schema application/json', _getActivePayloadJson(selectedTab))),
                            ],
                          );
                  },
                ),
              ),
            ],
          ),
        ),
        AppDimensions.h48,

        // ── 6. Nine MCP Tools Section (Matching Official Agentation) ──
        const Text(AppStrings.mcpToolsTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.mcpToolsSubtitle,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,

        Container(
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            children: [
              Padding(
                padding: AppInsets.h16v12,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d8,
                  runSpacing: AppDimensions.d4,
                  children: const [
                    Text('MCP TOOLS SUITE', style: AppTypography.overlineMini),
                    Text('9 native inspection tools', style: AppTypography.captionMuted),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              ...List.generate(tools.length, (index) {
                final t = tools[index];
                return Column(
                  children: [
                    Padding(
                      padding: AppInsets.h16v12,
                      child: isMobile
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.name,
                                  style: AppTypography.codeMediumDarkBold,
                                ),
                                AppDimensions.h6,
                                Text(t.desc, style: AppTypography.bodySmallTertiary),
                              ],
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: AppDimensions.d240,
                                  child: Text(
                                    t.name,
                                    style: AppTypography.codeMediumDarkBold,
                                  ),
                                ),
                                AppDimensions.w16,
                                Expanded(
                                  child: Text(t.desc, style: AppTypography.bodySmallSecondary),
                                ),
                              ],
                            ),
                    ),
                    if (index < tools.length - 1)
                      const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                  ],
                );
              }),
            ],
          ),
        ),
        AppDimensions.h48,

        // ── 7. HTTP Endpoints Table ──
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: AppDimensions.d16,
          runSpacing: AppDimensions.d8,
          children: [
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
            if (!isMobile)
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
                  AppDimensions.w8,
                  const Text(
                    'JSON-RPC 2.0 SSE Core',
                    style: AppTypography.bodySmallCodeDark,
                  ),
                ],
              ),
          ],
        ),
        AppDimensions.h20,

        Container(
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            children: [
              Padding(
                padding: AppInsets.h16v12,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppDimensions.d8,
                  runSpacing: AppDimensions.d4,
                  children: const [
                    Text('HTTP & STREAM ENDPOINTS', style: AppTypography.overlineMini),
                    Text('8 active routes', style: AppTypography.captionMuted),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
              ...List.generate(endpoints.length, (index) {
                final e = endpoints[index];
                return Column(
                  children: [
                    Padding(
                      padding: AppInsets.h16v12,
                      child: isMobile
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _buildMethodBadge(e.method),
                                    AppDimensions.w10,
                                    Expanded(
                                      child: Text(
                                        e.path,
                                        style: AppTypography.codeMediumDarkBold,
                                      ),
                                    ),
                                  ],
                                ),
                                AppDimensions.h6,
                                Text(e.desc, style: AppTypography.bodySmallTertiary),
                              ],
                            )
                          : Row(
                              children: [
                                SizedBox(width: AppDimensions.d65, child: _buildMethodBadge(e.method)),
                                SizedBox(
                                  width: AppDimensions.d240,
                                  child: Text(
                                    e.path,
                                    style: AppTypography.codeMediumDarkBold,
                                  ),
                                ),
                                AppDimensions.w16,
                                Expanded(
                                  child: Text(e.desc, style: AppTypography.bodySmallTertiary),
                                ),
                              ],
                            ),
                    ),
                    if (index < endpoints.length - 1)
                      const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                  ],
                );
              }),
            ],
          ),
        ),
        AppDimensions.h48,

        // ── 8. Agent Execution Modes (Official Agentation Adapted) ──
        const Text(AppStrings.mcpModesTitle, style: AppTypography.h2),
        AppDimensions.h24,

        // Hands-Free Mode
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
        ),
        AppDimensions.h32,

        // Critique Mode
        _buildModeCard(
          title: AppStrings.mcpModeCritiqueTitle,
          desc: AppStrings.mcpModeCritiqueDesc,
          steps: [
            AppStrings.mcpModeCritiqueStep1,
            AppStrings.mcpModeCritiqueStep2,
            AppStrings.mcpModeCritiqueStep3,
            AppStrings.mcpModeCritiqueStep4,
            AppStrings.mcpModeCritiqueStep5,
          ],
        ),
        AppDimensions.h32,

        // Self-Driving Mode
        _buildModeCard(
          title: AppStrings.mcpModeSelfDrivingTitle,
          desc: AppStrings.mcpModeSelfDrivingDesc,
          steps: [
            AppStrings.mcpModeSelfDrivingStep1,
            AppStrings.mcpModeSelfDrivingStep2,
            AppStrings.mcpModeSelfDrivingStep3,
            AppStrings.mcpModeSelfDrivingStep4,
            AppStrings.mcpModeSelfDrivingStep5,
            AppStrings.mcpModeSelfDrivingStep6,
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
          label: 'lib/src/models/annotation.dart',
          code: AppStrings.mcpTypesCodeSnippet,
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
          ),
        ],
      ],
    );
  }

  Widget _buildSnippet({required String label, required String code}) {
    return CodeSnippetBox(
      label: label,
      code: code,
    );
  }

  String _getActivePayloadJson(int selectedTab) {
    switch (selectedTab) {
      case 1:
        return _slackJson;
      case 2:
        return _discordJson;
      default:
        return _genericJson;
    }
  }

  Widget _buildMethodBadge(String method) {
    Color bg;
    Color fg;
    switch (method) {
      case 'GET':
        bg = AppColors.accentBlueSubtle;
        fg = AppColors.accentBlueDark;
        break;
      case 'POST':
        bg = AppColors.accentGreenSubtle;
        fg = AppColors.accentGreenDark;
        break;
      case 'PATCH':
        bg = AppColors.accentAmberSubtle;
        fg = AppColors.accentAmberDeep;
        break;
      case 'DELETE':
        bg = AppColors.accentRedSubtle;
        fg = AppColors.accentRedDark;
        break;
      default:
        bg = AppColors.cardBackgroundAlt;
        fg = AppColors.textCodeDark;
    }
    return Container(
      padding: AppInsets.h6v2,
      decoration: BoxDecoration(color: bg, borderRadius: AppRadii.rounded4),
      child: Text(method, style: AppTypography.codeMicro.copyWith(fontWeight: FontWeight.w500, color: fg)),
    );
  }

  Widget _buildStatItem(String label, String title, String sub) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.overlineMiniMuted),
        AppDimensions.h6,
        Text(title, style: AppTypography.cardTitleSmall),
        AppDimensions.h4,
        Text(sub, style: AppTypography.captionTertiary),
      ],
    );
  }

  Widget _buildCodeSnippetBox(String label, String code) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: AppRadii.rounded8,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: AppInsets.h14v10,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppDimensions.d8,
              runSpacing: AppDimensions.d4,
              children: [
                Text(label, style: AppTypography.captionTertiary),
                CopyActionButton(text: code),
              ],
            ),
          ),
          const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
          Padding(
            padding: AppInsets.all14,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText(
                code,
                style: AppTypography.codeSmallDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DiagramActor {
  final String label;
  final String sublabel;

  const _DiagramActor({required this.label, required this.sublabel});
}

class _DiagramMessage {
  final int from;
  final int to;
  final String label;
  final String direction; // 'left' | 'right'
  final String type; // 'request' | 'response'

  const _DiagramMessage({
    required this.from,
    required this.to,
    required this.label,
    required this.direction,
    required this.type,
  });
}

class McpSequenceDiagram extends StatefulWidget {
  const McpSequenceDiagram({super.key});

  @override
  State<McpSequenceDiagram> createState() => _McpSequenceDiagramState();
}

class _McpSequenceDiagramState extends State<McpSequenceDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const List<_DiagramActor> _actors = [
    _DiagramActor(label: 'Flutter App', sublabel: 'Toolbar'),
    _DiagramActor(label: 'HTTP', sublabel: 'Server'),
    _DiagramActor(label: 'MCP', sublabel: 'Server'),
    _DiagramActor(label: 'AI Agent', sublabel: 'Claude'),
  ];

  static const List<_DiagramMessage> _messages = [
    _DiagramMessage(from: 0, to: 1, label: 'POST /annotations', direction: 'right', type: 'request'),
    _DiagramMessage(from: 1, to: 2, label: 'Store annotation', direction: 'right', type: 'request'),
    _DiagramMessage(from: 3, to: 2, label: 'get_pending', direction: 'left', type: 'request'),
    _DiagramMessage(from: 2, to: 3, label: 'annotations', direction: 'right', type: 'response'),
    _DiagramMessage(from: 3, to: 2, label: 'resolve', direction: 'left', type: 'request'),
    _DiagramMessage(from: 2, to: 1, label: 'status', direction: 'left', type: 'response'),
    _DiagramMessage(from: 1, to: 0, label: 'resolved', direction: 'left', type: 'response'),
  ];

  @override
  void initState() {
    super.initState();
    // 7 steps * 1000ms = 7000ms continuous loop
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 7000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final double animVal = _controller.value;
        final double rawStep = animVal * _messages.length;
        final int activeIndex = rawStep.floor().clamp(0, _messages.length - 1);
        final double stepProgress = (rawStep - activeIndex).clamp(0.0, 1.0);
        final currentMsg = _messages[activeIndex];

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double width = constraints.maxWidth;
                final double padding = width < 420.0 ? 36.0 : 52.0;
                final double actorSpacing = (width - padding * 2) / 3.0;
                final actorPositions = [
                  padding,
                  padding + actorSpacing,
                  padding + actorSpacing * 2,
                  width - padding,
                ];

                final double pillWidth = (padding * 2 - 8.0).clamp(72.0, 96.0);
                final double halfPill = pillWidth / 2.0;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Actor pills row
                    SizedBox(
                      height: 56.0,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          for (int i = 0; i < _actors.length; i++)
                            Positioned(
                              left: actorPositions[i] - halfPill,
                              width: pillWidth,
                              child: _ActorPill(
                                actor: _actors[i],
                                isSending: currentMsg.from == i && stepProgress < 0.45,
                                isReceiving: currentMsg.to == i && stepProgress > 0.55,
                                isActiveStep: currentMsg.from == i || currentMsg.to == i,
                              ),
                            ),
                        ],
                      ),
                    ),

                    // SVG-style canvas for vertical lifelines and animated flowing arrows
                    SizedBox(
                      width: width,
                      height: 270.0,
                      child: CustomPaint(
                        size: Size(width, 270.0),
                        painter: _McpDiagramPainter(
                          actorPositions: actorPositions,
                          messages: _messages,
                          animationValue: animVal,
                        ),
                      ),
                    ),

                    // Legend
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(24, 2),
                            painter: const _SolidLinePainter(
                              color: Color(0x42000000), // diagram-request rgba(0,0,0,0.26)
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'request',
                            style: TextStyle(
                              fontSize: 10.0,
                              color: Color(0x66000000),
                              fontFamily: 'SF Mono',
                            ),
                          ),
                          const SizedBox(width: 20),
                          CustomPaint(
                            size: const Size(24, 2),
                            painter: const _DashedLinePainter(
                              color: Color(0x2E000000), // diagram-response rgba(0,0,0,0.18)
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'response',
                            style: TextStyle(
                              fontSize: 10.0,
                              color: Color(0x66000000),
                              fontFamily: 'SF Mono',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _ActorPill extends StatelessWidget {
  const _ActorPill({
    required this.actor,
    required this.isSending,
    required this.isReceiving,
    required this.isActiveStep,
  });

  final _DiagramActor actor;
  final bool isSending;
  final bool isReceiving;
  final bool isActiveStep;

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.white;
    Color borderColor = const Color(0x0F000000);
    Color textColor = const Color(0xFF444444);
    double scale = 1.0;

    if (isReceiving) {
      bgColor = const Color(0xFFEEF2FF);
      borderColor = const Color(0xFF3B82F6);
      textColor = const Color(0xFF1D4ED8);
      scale = 1.04;
    } else if (isSending) {
      bgColor = const Color(0xFFF3F4F6);
      borderColor = const Color(0xFF6B7280);
      textColor = AppColors.textDark;
      scale = 1.02;
    } else if (isActiveStep) {
      bgColor = const Color(0xFFF9FAFB);
      borderColor = const Color(0x1F000000);
      textColor = AppColors.textDark;
    }

    return Transform.scale(
      scale: scale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(9.0),
              border: Border.all(
                color: borderColor,
                width: isReceiving ? 1.4 : 1.0,
              ),
              boxShadow: isReceiving
                  ? [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withValues(alpha: 0.18),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Text(
              actor.label,
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: isReceiving || isSending ? FontWeight.w600 : FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            actor.sublabel,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10.0,
              color: Color(0x66000000),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _McpDiagramPainter extends CustomPainter {
  const _McpDiagramPainter({
    required this.actorPositions,
    required this.messages,
    required this.animationValue,
  });

  final List<double> actorPositions;
  final List<_DiagramMessage> messages;
  final double animationValue;

  @override
  void paint(Canvas canvas, Size size) {
    final double rawStep = animationValue * messages.length;
    final int activeIndex = rawStep.floor().clamp(0, messages.length - 1);
    final double stepProgress = (rawStep - activeIndex).clamp(0.0, 1.0);
    final double travelProgress = Curves.easeInOutCubic.transform(stepProgress);

    // 1. Vertical lifelines
    final lifelinePaint = Paint()
      ..color = const Color(0x14000000)
      ..strokeWidth = 1.0;

    for (final x in actorPositions) {
      double startY = 8.0;
      while (startY < size.height - 8.0) {
        canvas.drawLine(
          Offset(x, startY),
          Offset(x, (startY + 3.0).clamp(0.0, size.height - 8.0)),
          lifelinePaint,
        );
        startY += 6.0;
      }
    }

    // 2. Message arrows & animated traveling packet
    const double startY = 24.0;
    const double stepY = 36.0;

    for (int i = 0; i < messages.length; i++) {
      final msg = messages[i];
      final double y = startY + i * stepY;
      final double fromX = actorPositions[msg.from];
      final double toX = actorPositions[msg.to];
      final bool isActive = (i == activeIndex);
      final bool isResponse = (msg.type == 'response');
      final bool isLeft = (msg.direction == 'left');

      // Base line
      final baseColor = isResponse ? const Color(0x22000000) : const Color(0x38000000);
      final basePaint = Paint()
        ..color = baseColor
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round;

      if (isResponse) {
        final double minX = fromX < toX ? fromX : toX;
        final double maxX = fromX < toX ? toX : fromX;
        double currX = minX;
        while (currX < maxX) {
          final double segmentEnd = (currX + 5.0).clamp(minX, maxX);
          canvas.drawLine(Offset(currX, y), Offset(segmentEnd, y), basePaint);
          currX += 9.0;
        }
      } else {
        canvas.drawLine(Offset(fromX, y), Offset(toX, y), basePaint);
      }

      // Base arrowhead at toX
      final baseHeadColor = isActive && stepProgress > 0.85
          ? const Color(0xFF2563EB)
          : (isActive ? const Color(0x8A000000) : baseColor);
      final headPath = Path();
      if (isLeft) {
        headPath.moveTo(toX, y);
        headPath.lineTo(toX + 5.5, y - 4.0);
        headPath.lineTo(toX + 5.5, y + 4.0);
      } else {
        headPath.moveTo(toX, y);
        headPath.lineTo(toX - 5.5, y - 4.0);
        headPath.lineTo(toX - 5.5, y + 4.0);
      }
      headPath.close();
      canvas.drawPath(headPath, Paint()..color = baseHeadColor..style = PaintingStyle.fill);

      // ACTIVE STEP ANIMATION (Flowing Beam & Particle)
      if (isActive) {
        final double currentX = ui.lerpDouble(fromX, toX, travelProgress)!;

        // Flowing illuminated line from fromX to currentX
        final activeBeamPaint = Paint()
          ..shader = ui.Gradient.linear(
            Offset(fromX, y),
            Offset(currentX, y),
            [
              const Color(0xFF2563EB).withValues(alpha: 0.15),
              const Color(0xFF2563EB),
            ],
          )
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round;

        canvas.drawLine(Offset(fromX, y), Offset(currentX, y), activeBeamPaint);

        // Glowing Orb (Particle Head)
        // Outer halo
        canvas.drawCircle(
          Offset(currentX, y),
          7.0,
          Paint()..color = const Color(0xFF2563EB).withValues(alpha: 0.28),
        );
        // Mid ring
        canvas.drawCircle(
          Offset(currentX, y),
          4.0,
          Paint()..color = const Color(0xFF2563EB),
        );
        // Inner white shine
        canvas.drawCircle(
          Offset(currentX, y),
          1.8,
          Paint()..color = Colors.white,
        );

        // Destination impact ripple when arriving (travelProgress > 0.85)
        if (travelProgress > 0.85) {
          final double impactT = (travelProgress - 0.85) / 0.15;
          final double rippleRadius = 4.0 + impactT * 9.0;
          final double rippleAlpha = (1.0 - impactT).clamp(0.0, 1.0);
          canvas.drawCircle(
            Offset(toX, y),
            rippleRadius,
            Paint()
              ..color = const Color(0xFF2563EB).withValues(alpha: rippleAlpha * 0.45)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.2,
          );
        }
      }

      // Draw centered text label above the arrow
      final double midX = (fromX + toX) / 2.0;
      final double labelY = y - 8.0;

      final textSpan = TextSpan(
        text: msg.label,
        style: TextStyle(
          fontFamily: 'SF Mono',
          fontSize: 10.0,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          color: isActive
              ? const Color(0xFF1E3A8A) // deep blue
              : const Color(0x73000000), // muted black
        ),
      );

      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      )..layout();

      if (isActive) {
        final bgRect = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(midX, labelY),
            width: textPainter.width + 10,
            height: textPainter.height + 4,
          ),
          const Radius.circular(5),
        );
        // Glowing pill background for active label
        canvas.drawRRect(
          bgRect,
          Paint()..color = const Color(0xFFEEF2FF), // soft indigo tint
        );
        canvas.drawRRect(
          bgRect,
          Paint()
            ..color = const Color(0xFF93C5FD).withValues(alpha: 0.6)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.0,
        );
      } else {
        final bgRect = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(midX, labelY),
            width: textPainter.width + 6,
            height: textPainter.height + 2,
          ),
          const Radius.circular(3),
        );
        canvas.drawRRect(
          bgRect,
          Paint()..color = Colors.white.withValues(alpha: 0.85),
        );
      }

      textPainter.paint(
        canvas,
        Offset(midX - textPainter.width / 2.0, labelY - textPainter.height / 2.0),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _McpDiagramPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.actorPositions != actorPositions;
  }
}

class _SolidLinePainter extends CustomPainter {
  const _SolidLinePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      Paint()
        ..color = color
        ..strokeWidth = 1.25,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.25;

    double x = 0;
    while (x < size.width) {
      final double nextX = (x + 6.0).clamp(0.0, size.width);
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(nextX, size.height / 2),
        paint,
      );
      x += 10.0;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

typedef McpWebhooksSection = McpWebhooksPage;
