import 'package:flutter/material.dart';

import '../components/code_snippet_box.dart';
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

  static const List<String> _tabs = [
    'Generic JSON',
    'Slack Incoming',
    'Discord Webhook',
  ];

  static const String _customDispatchSnippet = '''// Dispatch custom webhook events via AgentationController
final ok = await controller.notifyWebhook(
  'review.requested',
  {
    'sessionId': 'sess_mobile_checkout',
    'reviewer': 'design-team',
  },
);''';

  static const String _httpHeaders = '''Content-Type: application/json; charset=utf-8
User-Agent: Agentation-Webhook/1.0
X-Agentation-Delivery-Id: del_1747578720000_48219
X-Agentation-Event: annotation.created''';

  static const String _genericJson = '''{
  "event": "annotation.created",
  "timestamp": 1747578720000,
  "id": "ann_1729864200000",
  "targetWidget": {
    "widgetType": "ElevatedButton",
    "keyString": "action_btn"
  },
  "bounds": {
    "x": 140.0,
    "y": 280.0,
    "width": 190.0,
    "height": 56.0
  },
  "sourceFile": "lib/screens/dashboard.dart:64",
  "comment": "Use primary style with 24.0 padding"
}''';

  static const String _slackJson = '''{
  "text": "New UI pin on ElevatedButton",
  "blocks": [
    {
      "type": "section",
      "text": {
        "type": "mrkdwn",
        "text": "*Pin:* `dashboard.dart:64`\\nUse 24.0 padding"
      }
    }
  ]
}''';

  static const String _discordJson = '''{
  "content": "**Flutter Agentation Feedback Event**",
  "embeds": [
    {
      "title": "ElevatedButton (dashboard.dart:64)",
      "description": "Use primary style with 24.0 padding",
      "color": 2451950
    }
  ]
}''';

  static const String _receiverSnippet = '''// Deduplicate retries with X-Agentation-Delivery-Id
final seenIds = <String>{};

void handleWebhook(HttpRequest req, String body) {
  final event = req.headers.value('x-agentation-event');
  final id = req.headers.value('x-agentation-delivery-id');
  if (id != null && !seenIds.add(id)) {
    req.response.statusCode = HttpStatus.ok;
    return;
  }
  final json = jsonDecode(body) as Map<String, dynamic>;
  debugPrint('Webhook \$event: \${json['event']}');
}''';

  String _getActivePayloadJson(int selectedTab) {
    switch (selectedTab) {
      case 1:
        return _slackJson;
      case 2:
        return _discordJson;
      case 0:
      default:
        return _genericJson;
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

        // ── 2. Configure & Test Webhook Endpoint ──
        const Text(AppStrings.webhooksConfigTitle, style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.webhooksConfigDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'lib/main.dart',
          code: AppStrings.webhooksConfigSnippet,
        ),
        AppDimensions.h24,

        // Step 2: Runtime Toolbar Config & Test Ping
        const Text('Runtime Configuration & Test Ping', style: AppTypography.h3),
        AppDimensions.h8,
        const Text(
          'You can also update and verify webhook URLs live without rebuilding:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h10,
        ...const [
          _WebhookBullet('Open the floating toolbar and navigate to Settings > MCP & Webhooks'),
          _WebhookBullet('Enter your target HTTP/HTTPS URL in the Webhook URL field to persist it in app settings'),
          _WebhookBullet('Click Test Webhook Ping to dispatch a live test.ping payload (message, timestamp, platform)'),
          _WebhookBullet('Confirm the panel reports Success (200 OK) before sending real feedback annotations'),
        ],
        AppDimensions.h24,

        // Step 3: Programmatic Dispatch
        const Text('Programmatic Event Dispatch', style: AppTypography.h3),
        AppDimensions.h8,
        const Text(
          'Send custom events directly from your app using AgentationController.notifyWebhook:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: 'Dart Controller API',
          code: _customDispatchSnippet,
        ),
        AppDimensions.h48,

        // ── 3. HTTP Headers Reference ──
        const Text('HTTP Request Headers', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'Every outbound POST sets standard identification and deduplication headers:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _WebhookHeadersTable(),
        AppDimensions.h48,

        // ── 4. Headers & Payload Examples ──
        const Text('Payload Format & Examples', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'AgentSyncClient wraps each dispatch with event, timestamp (Unix ms), top-level event keys, and a data alias. Switch tabs to preview standard JSON or relay templates:',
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
                  tabs: _tabs,
                  selectedIndex: selectedTab,
                  onSelected: (idx) => _selectedPayloadTab.value = idx,
                ),
                AppDimensions.h16,
                const CodeSnippetBox(
                  label: 'HTTP Headers',
                  code: _httpHeaders,
                ),
                AppDimensions.h16,
                CodeSnippetBox(
                  label: 'Payload Schema (application/json)',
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
        const Text('Webhook Events', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'All lifecycle and toolbar events dispatched with their payload fields and X-Agentation-Event header:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h20,
        const _WebhookEventsTable(),
        AppDimensions.h48,

        // ── 7. Receiver Deduplication Example ──
        const Text('Handling Retries on Your Server', style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          'Track X-Agentation-Delivery-Id values in memory or Redis and return HTTP 2xx quickly so transient retries never create duplicate tickets:',
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h14,
        const CodeSnippetBox(
          label: 'webhook_handler.dart',
          code: _receiverSnippet,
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

class _WebhookHeaderSpec {
  const _WebhookHeaderSpec({
    required this.header,
    required this.example,
    required this.purpose,
  });

  final String header;
  final String example;
  final String purpose;
}

class _WebhookHeadersTable extends StatelessWidget {
  const _WebhookHeadersTable();

  static const List<_WebhookHeaderSpec> _headers = [
    _WebhookHeaderSpec(
      header: 'Content-Type',
      example: 'application/json',
      purpose: 'UTF-8 JSON payload encoding for all outbound requests.',
    ),
    _WebhookHeaderSpec(
      header: 'User-Agent',
      example: 'Agentation-Webhook/1.0',
      purpose: 'Identifies traffic originating from the Flutter Agentation client.',
    ),
    _WebhookHeaderSpec(
      header: 'X-Agentation-Delivery-Id',
      example: 'del_1747578720_48219',
      purpose: 'Stable ID per logical dispatch, reused on retries for deduplication.',
    ),
    _WebhookHeaderSpec(
      header: 'X-Agentation-Event',
      example: 'annotation.created',
      purpose: 'Matches the dispatched event name for fast receiver routing.',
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
                          width: 196.0,
                          child: Text('HEADER', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        SizedBox(
                          width: 148.0,
                          child: Text('EXAMPLE', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        Expanded(
                          child: Text('PURPOSE', style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(_headers.length, (idx) {
                  final item = _headers[idx];
                  return Column(
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < _headers.length - 1)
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
        const SizedBox(width: 14.0),
        SizedBox(
          width: 148.0,
          child: Text(
            item.example,
            style: const TextStyle(
              fontFamily: 'SF Mono',
              fontSize: 11.0,
              height: 1.45,
              color: AppColors.textTertiary,
            ),
          ),
        ),
        const SizedBox(width: 14.0),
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
        const SizedBox(height: 4.0),
        Text(
          item.example,
          style: const TextStyle(
            fontFamily: 'SF Mono',
            fontSize: 11.0,
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 6.0),
        Text(
          item.purpose,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

class _RetryPolicySpec {
  const _RetryPolicySpec({
    required this.setting,
    required this.value,
    required this.behavior,
  });

  final String setting;
  final String value;
  final String behavior;
}

class _RetryPolicyTable extends StatelessWidget {
  const _RetryPolicyTable();

  static const List<_RetryPolicySpec> _policies = [
    _RetryPolicySpec(
      setting: 'maxRetries',
      value: '3 retries',
      behavior: '1 initial delivery plus up to 3 retry attempts (4 total).',
    ),
    _RetryPolicySpec(
      setting: 'backoff',
      value: 'Exponential',
      behavior: 'Scales from 1000ms base delay (base * 2^attempt) with 0%–25% jitter.',
    ),
    _RetryPolicySpec(
      setting: 'maxDelayMs',
      value: '30000 ms',
      behavior: 'Caps per-retry backoff and parsed Retry-After header delays at 30s.',
    ),
    _RetryPolicySpec(
      setting: 'timeoutMs',
      value: '10000 ms',
      behavior: 'Aborts each webhook POST attempt after a 10-second timeout.',
    ),
    _RetryPolicySpec(
      setting: 'retryTriggers',
      value: '429 & 5xx',
      behavior: 'Retries network errors, timeouts, HTTP 429, and 5xx server responses.',
    ),
    _RetryPolicySpec(
      setting: 'deduplication',
      value: 'Delivery ID',
      behavior: 'Reuses the same X-Agentation-Delivery-Id header across all retries.',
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
                          width: 140.0,
                          child: Text('SETTING', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        SizedBox(
                          width: 100.0,
                          child: Text('DEFAULT', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        Expanded(
                          child: Text('BEHAVIOR', style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(_policies.length, (idx) {
                  final policy = _policies[idx];
                  return Column(
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(policy)
                            : _buildDesktopRow(policy),
                      ),
                      if (idx < _policies.length - 1)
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
        const SizedBox(width: 14.0),
        SizedBox(
          width: 100.0,
          child: Text(
            policy.value,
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
            const SizedBox(width: 10.0),
            Text(
              policy.value,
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
          policy.behavior,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}

class _WebhookEventSpec {
  const _WebhookEventSpec({
    required this.event,
    required this.payloadKeys,
    required this.description,
  });

  final String event;
  final String payloadKeys;
  final String description;
}

class _WebhookEventsTable extends StatelessWidget {
  const _WebhookEventsTable();

  static const List<_WebhookEventSpec> _events = [
    _WebhookEventSpec(
      event: 'annotation.created',
      payloadKeys: 'sessionId?, annotation',
      description: 'Dispatched when a new UI feedback pin is created.',
    ),
    _WebhookEventSpec(
      event: 'annotation.updated',
      payloadKeys: 'sessionId?, annotation',
      description: 'Dispatched when comment, intent, severity, or status changes.',
    ),
    _WebhookEventSpec(
      event: 'annotation.deleted',
      payloadKeys: 'id, annotation, sessionId?',
      description: 'Dispatched when an annotation pin is removed.',
    ),
    _WebhookEventSpec(
      event: 'thread.message_added',
      payloadKeys: 'sessionId?, annotationId, message, annotation',
      description: 'Dispatched when a human or agent adds a thread reply.',
    ),
    _WebhookEventSpec(
      event: 'agent.action_requested',
      payloadKeys: 'sessionId, result',
      description: 'Dispatched when an AI action sync completes via Send.',
    ),
    _WebhookEventSpec(
      event: 'submit',
      payloadKeys: 'output, annotations, sessionId?',
      description: 'Dispatched when draft annotations are submitted manually.',
    ),
    _WebhookEventSpec(
      event: 'annotations.cleared',
      payloadKeys: 'annotations, count',
      description: 'Dispatched when all annotations in memory are cleared.',
    ),
    _WebhookEventSpec(
      event: 'test.ping',
      payloadKeys: 'message, timestamp, platform',
      description: 'Dispatched from Settings > MCP & Webhooks > Test Webhook Ping.',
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
                          width: 176.0,
                          child: Text('EVENT', style: AppTypography.overlineMiniMuted),
                        ),
                        SizedBox(width: 14.0),
                        SizedBox(
                          width: 152.0,
                          child: Text('PAYLOAD KEYS', style: AppTypography.overlineMiniMuted),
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
                ...List.generate(_events.length, (idx) {
                  final item = _events[idx];
                  return Column(
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow
                            ? _buildMobileRow(item)
                            : _buildDesktopRow(item),
                      ),
                      if (idx < _events.length - 1)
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
        const SizedBox(width: 14.0),
        SizedBox(
          width: 152.0,
          child: Text(
            item.payloadKeys,
            style: const TextStyle(
              fontFamily: 'SF Mono',
              fontSize: 11.0,
              height: 1.45,
              color: AppColors.textTertiary,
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

  Widget _buildMobileRow(_WebhookEventSpec item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.event, style: AppTypography.codeMediumDarkBold),
        const SizedBox(height: 4.0),
        Text(
          item.payloadKeys,
          style: const TextStyle(
            fontFamily: 'SF Mono',
            fontSize: 11.0,
            color: AppColors.textTertiary,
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
