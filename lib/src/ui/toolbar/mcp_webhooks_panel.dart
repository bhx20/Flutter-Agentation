import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/agentation_controller.dart';
import '../../theme/agentation_colors.dart';
import '../../theme/agentation_radii.dart';
import '../../theme/agentation_theme.dart';
import '../../theme/agentation_typography.dart';
import 'agentation_tooltip.dart';

/// Manage MCP & Webhooks settings panel matching the official Agentation design.
class McpWebhooksPanel extends StatefulWidget {
  const McpWebhooksPanel({
    super.key,
    required this.controller,
    required this.onBack,
    this.targetHeight,
  });

  final AgentationController controller;
  final VoidCallback onBack;
  final double? targetHeight;

  @override
  State<McpWebhooksPanel> createState() => _McpWebhooksPanelState();
}

class _McpWebhooksPanelState extends State<McpWebhooksPanel> {
  late final TextEditingController _webhookController;
  final ValueNotifier<bool> _isTestingWebhookNotifier = ValueNotifier<bool>(
    false,
  );
  final ValueNotifier<String?> _testResultNotifier = ValueNotifier<String?>(
    null,
  );
  final ValueNotifier<bool> _isTogglingNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _hasWebhookNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    final initialUrl = widget.controller.settings.webhookUrl ?? '';
    _webhookController = TextEditingController(text: initialUrl);
    _hasWebhookNotifier.value = initialUrl.trim().isNotEmpty;
    _webhookController.addListener(_onUrlChanged);

    // Auto-start MCP server if enabled in settings but not currently running
    if (widget.controller.settings.mcpEnabled &&
        !widget.controller.mcpServer.isRunning &&
        widget.controller.mcpServer.isSupported) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            widget.controller.settings.mcpEnabled &&
            !widget.controller.mcpServer.isRunning) {
          _handleToggleMcp(true);
        }
      });
    }
  }

  void _onUrlChanged() {
    final hasUrl = _webhookController.text.trim().isNotEmpty;
    if (_hasWebhookNotifier.value != hasUrl) {
      _hasWebhookNotifier.value = hasUrl;
    }
  }

  @override
  void didUpdateWidget(covariant McpWebhooksPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    final currentSettingsUrl = widget.controller.settings.webhookUrl ?? '';
    if (currentSettingsUrl != _webhookController.text &&
        currentSettingsUrl.isNotEmpty) {
      _webhookController.text = currentSettingsUrl;
    }
  }

  @override
  void dispose() {
    _webhookController.removeListener(_onUrlChanged);
    _webhookController.dispose();
    _isTestingWebhookNotifier.dispose();
    _testResultNotifier.dispose();
    _isTogglingNotifier.dispose();
    _hasWebhookNotifier.dispose();
    super.dispose();
  }

  Future<void> _handleToggleMcp(bool enabled) async {
    if (_isTogglingNotifier.value) return;
    _isTogglingNotifier.value = true;

    try {
      if (enabled) {
        widget.controller.updateSettings(
          widget.controller.settings.copyWith(mcpEnabled: true),
        );
      } else {
        widget.controller.updateSettings(
          widget.controller.settings.copyWith(mcpEnabled: false),
        );
        await widget.controller.mcpServer.stop();
      }
    } finally {
      if (mounted) {
        _isTogglingNotifier.value = false;
      }
    }
  }

  void _saveWebhook(String value) {
    final trimmed = value.trim();
    widget.controller.updateSettings(
      widget.controller.settings.copyWith(
        webhookUrl: trimmed.isNotEmpty ? trimmed : null,
      ),
    );
  }

  Future<void> _testWebhook() async {
    final url = _webhookController.text.trim();
    if (url.isEmpty) {
      _testResultNotifier.value = 'Enter a valid URL first';
      return;
    }

    _isTestingWebhookNotifier.value = true;
    _testResultNotifier.value = null;

    try {
      final success = await widget.controller.notifyWebhook('test.ping', {
        'message': 'Flutter Agentation webhook connectivity test',
        'timestamp': DateTime.now().toIso8601String(),
        'platform': widget.controller.currentPlatformName,
      }, force: true);

      if (!mounted) return;
      _isTestingWebhookNotifier.value = false;
      _testResultNotifier.value = success
          ? 'Success (200 OK)'
          : 'Failed to reach URL';
    } catch (e) {
      if (!mounted) return;
      _isTestingWebhookNotifier.value = false;
      _testResultNotifier.value = 'Error: $e';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.controller,
        _isTestingWebhookNotifier,
        _testResultNotifier,
        _isTogglingNotifier,
        _hasWebhookNotifier,
      ]),
      builder: (context, _) {
        final settings = widget.controller.settings;
        final isDark = settings.isDarkMode;
        final theme = AgentationThemeData.resolve(isDark: isDark);

        final textColor = theme.textPrimary;
        final subtextColor = theme.textSecondary;
        final dividerColor = theme.panelDividerColor;
        final mcpServer = widget.controller.mcpServer;
        final isMcpRunning = mcpServer.isRunning;
        final hasWebhook =
            _hasWebhookNotifier.value ||
            (settings.webhookUrl != null &&
                settings.webhookUrl!.trim().isNotEmpty);
        final isTestingWebhook = _isTestingWebhookNotifier.value;
        final testResult = _testResultNotifier.value;
        final isToggling = _isTogglingNotifier.value;
        final autoSendColor = theme.autoSendActiveColor;

        final inputWidget = Container(
          decoration: BoxDecoration(
            color: theme.panelInputBackground,
            borderRadius: AgentationRadii.br8,
            border: Border.all(color: theme.panelInputBorder, width: 1.0),
          ),
          child: TextField(
            controller: _webhookController,
            style: AgentationTypography.panelInput.copyWith(color: textColor),
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: 'Webhook URL',
              hintStyle: AgentationTypography.panelInputHint.copyWith(
                color: theme.panelInputHint,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 8.0,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
            onChanged: _saveWebhook,
          ),
        );

        final isSupported = mcpServer.isSupported;
        final hasClients = isMcpRunning && mcpServer.connectedClientsCount > 0;

        final String mcpStatusMessage;
        final Color mcpStatusColor;

        if (!isSupported) {
          mcpStatusMessage =
              'Runs on Windows, Android, iOS, and Linux (on Web, use Webhooks below)';
          mcpStatusColor = theme.textMuted;
        } else if (hasClients) {
          mcpStatusMessage =
              'Connected (${mcpServer.connectedClientsCount} AI agent active)';
          mcpStatusColor = theme.statusConnected;
        } else if (isMcpRunning) {
          mcpStatusMessage = kIsWeb
              ? 'Ready (Web Bridge connected on port ${mcpServer.port})'
              : 'Ready & listening on port ${mcpServer.port}';
          mcpStatusColor = theme.statusConnected;
        } else if (isToggling) {
          mcpStatusMessage = 'Starting...';
          mcpStatusColor = theme.statusConnecting;
        } else if (kIsWeb && settings.mcpEnabled) {
          mcpStatusMessage =
              'Web Bridge waiting (run in terminal: dart run flutter_agentation:mcp)';
          mcpStatusColor = theme.statusConnecting;
        } else if (mcpServer.errorMessage != null) {
          mcpStatusMessage = mcpServer.errorMessage!;
          mcpStatusColor = theme.statusConnecting;
        } else {
          mcpStatusMessage = 'Offline / Stopped';
          mcpStatusColor = theme.textMuted;
        }

        final content = Column(
          mainAxisSize: widget.targetHeight != null
              ? MainAxisSize.max
              : MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header: Back button + Manage MCP & Webhooks ──
            Row(
              children: [
                _PanelHoverIconButton(
                  key: const ValueKey('mcp_back_button'),
                  icon: Icons.chevron_left,
                  size: 26.0,
                  iconSize: 20.0,
                  isDark: isDark,
                  onTap: widget.onBack,
                ),
                const SizedBox(width: 4.0),
                Expanded(
                  child: InkWell(
                    onTap: widget.onBack,
                    borderRadius: AgentationRadii.br6,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4.0,
                        vertical: 4.0,
                      ),
                      child: Text(
                        'Manage MCP & Webhooks',
                        style: AgentationTypography.panelHeader.copyWith(
                          color: textColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10.0),
            Divider(height: 1.0, thickness: 1.0, color: dividerColor),
            const SizedBox(height: 12.0),

            // ── Section 1: MCP Connection ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _PanelTooltip(
                        message: mcpStatusMessage,
                        child: Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: mcpStatusColor,
                            boxShadow: [
                              BoxShadow(
                                color: mcpStatusColor.withValues(alpha: 0.4),
                                blurRadius: 4.0,
                                spreadRadius: 1.0,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Flexible(
                        child: Text(
                          'MCP Connection',
                          style: AgentationTypography.sectionHeader.copyWith(
                            color: textColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      const AgentationTooltip.help(
                        content:
                            'Connect via Model Context Protocol to let AI agents like Claude Code receive annotations in real-time.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6.0),
                _PanelSwitch(
                  key: const ValueKey('toggle_mcp_server'),
                  value: settings.mcpEnabled,
                  isDark: isDark,
                  onChanged: isToggling ? null : _handleToggleMcp,
                ),
              ],
            ),

            const SizedBox(height: 4.0),
            Text(
              'MCP connection allows agents to receive and act on annotations.',
              style: AgentationTypography.panelDescription.copyWith(
                color: subtextColor,
              ),
            ),

            const SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Auto-Send',
                  style: AgentationTypography.autoSendLabel.copyWith(
                    color: !settings.mcpEnabled
                        ? subtextColor.withValues(alpha: 0.4)
                        : (settings.autoSendMcp ? autoSendColor : subtextColor),
                  ),
                ),
                _PanelSwitch(
                  key: const ValueKey('toggle_mcp_autosend'),
                  value: settings.autoSendMcp,
                  isDark: isDark,
                  onChanged: settings.mcpEnabled
                      ? (val) {
                          widget.controller.updateSettings(
                            widget.controller.settings.copyWith(
                              autoSendMcp: val,
                            ),
                          );
                        }
                      : null,
                ),
              ],
            ),

            const SizedBox(height: 12.0),
            Divider(height: 1.0, thickness: 1.0, color: dividerColor),
            const SizedBox(height: 12.0),

            // ── Section 2: Webhooks ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          'Webhooks',
                          style: AgentationTypography.sectionHeader.copyWith(
                            color: textColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      const AgentationTooltip.help(
                        content:
                            'Send annotation data to any URL endpoint when annotations change. Useful for custom integrations.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6.0),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Auto-Send',
                      style: AgentationTypography.autoSendLabel.copyWith(
                        color: !hasWebhook
                            ? subtextColor.withValues(alpha: 0.5)
                            : (settings.autoSendWebhook
                                  ? autoSendColor
                                  : subtextColor),
                      ),
                    ),
                    const SizedBox(width: 6.0),
                    _PanelSwitch(
                      key: const ValueKey('toggle_webhook_autosend'),
                      value: settings.autoSendWebhook,
                      isDark: isDark,
                      onChanged: hasWebhook
                          ? (val) {
                              widget.controller.updateSettings(
                                widget.controller.settings.copyWith(
                                  autoSendWebhook: val,
                                ),
                              );
                            }
                          : null,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 4.0),
            Text(
              'The webhook URL will receive live annotation changes and annotation data.',
              style: AgentationTypography.panelDescription.copyWith(
                color: subtextColor,
              ),
            ),

            const SizedBox(height: 8.0),

            // Webhook URL Text Input (Expands to fill exact height when targetHeight is set)
            if (widget.targetHeight != null)
              Expanded(child: inputWidget)
            else
              SizedBox(height: 100.0, child: inputWidget),

            // Test connection & status (rendered when URL exists or test result available)
            if (hasWebhook || testResult != null) ...[
              const SizedBox(height: 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (testResult != null)
                    Expanded(
                      child: Text(
                        testResult,
                        style: AgentationTypography.panelTooltipText.copyWith(
                          color: testResult.startsWith('Success')
                              ? theme.statusConnected
                              : theme.statusConnecting,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  else
                    const Spacer(),
                  InkWell(
                    onTap: isTestingWebhook ? null : _testWebhook,
                    borderRadius: AgentationRadii.br6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 4.0,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black.withValues(alpha: 0.06),
                        borderRadius: AgentationRadii.br6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isTestingWebhook) ...[
                            const SizedBox(
                              width: 10.0,
                              height: 10.0,
                              child: CircularProgressIndicator(
                                strokeWidth: 1.5,
                              ),
                            ),
                            const SizedBox(width: 4.0),
                          ],
                          Text(
                            isTestingWebhook ? 'Testing...' : 'Test Connection',
                            style: AgentationTypography.button.copyWith(
                              color: textColor,
                              fontSize: 11.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );

        final result = widget.targetHeight != null
            ? SizedBox(height: widget.targetHeight, child: content)
            : content;

        return result;
      },
    );
  }
}

/// Tooltip matching official Agentation style with dark rounded bubble.
class _PanelTooltip extends StatelessWidget {
  const _PanelTooltip({required this.message, required this.child});

  final String message;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      constraints: const BoxConstraints(maxWidth: 180.0),
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 7.0),
      textStyle: AgentationTypography.helpTooltip.copyWith(
        color: AgentationColors.darkTextTranslucent,
        height: 1.35,
        fontWeight: FontWeight.normal,
      ),
      decoration: BoxDecoration(
        color: AgentationColors.darkHelpTooltipBg,
        borderRadius: AgentationRadii.br10,
        boxShadow: const [
          BoxShadow(
            color: AgentationColors.shadowHelp,
            blurRadius: 8.0,
            offset: Offset(0, 1),
          ),
        ],
      ),
      preferBelow: false,
      child: child,
    );
  }
}

class _PanelHoverIconButton extends StatefulWidget {
  const _PanelHoverIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.isDark,
    this.size = 26.0,
    this.iconSize = 20.0,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;
  final double size;
  final double iconSize;

  @override
  State<_PanelHoverIconButton> createState() => _PanelHoverIconButtonState();
}

class _PanelHoverIconButtonState extends State<_PanelHoverIconButton> {
  final ValueNotifier<bool> _isHovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isHovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalColor = widget.isDark
        ? AgentationColors.darkTextSecondary
        : AgentationColors.lightTextSecondary;
    final hoverColor = widget.isDark
        ? AgentationColors.darkTextPrimary
        : AgentationColors.lightTextPrimary;
    final hoverBg = widget.isDark
        ? AgentationColors.darkHoverBg
        : AgentationColors.lightHoverBg;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _isHovered.value = true,
      onExit: (_) => _isHovered.value = false,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: ValueListenableBuilder<bool>(
          valueListenable: _isHovered,
          builder: (context, isHovered, _) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: isHovered ? hoverBg : Colors.transparent,
                borderRadius: AgentationRadii.br6,
              ),
              child: Center(
                child: Icon(
                  widget.icon,
                  size: widget.iconSize,
                  color: isHovered ? hoverColor : normalColor,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PanelSwitch extends StatelessWidget {
  const _PanelSwitch({
    super.key,
    required this.value,
    required this.isDark,
    required this.onChanged,
  });

  final bool value;
  final bool isDark;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    const trackWidth = 26.0;
    const trackHeight = 16.0;
    const thumbSize = 12.0;

    final isEnabled = onChanged != null;
    final activeColor = isDark
        ? AgentationColors.blue400
        : AgentationColors.blue300;
    final disabledTrackOnColor = isDark
        ? AgentationColors.darkDisabledTrack
        : AgentationColors.lightDisabledTrack;
    final disabledTrackOffColor = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : AgentationColors.gray200;
    final trackColor = isEnabled
        ? (value
              ? activeColor
              : (isDark
                    ? Colors.white.withValues(alpha: 0.15)
                    : AgentationColors.gray200))
        : (value ? disabledTrackOnColor : disabledTrackOffColor);

    final thumbColor = isEnabled
        ? Colors.white
        : (isDark ? Colors.white.withValues(alpha: 0.65) : Colors.white);

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.55,
      child: MouseRegion(
        cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: GestureDetector(
          onTap: isEnabled ? () => onChanged!(!value) : null,
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeInOut,
            width: trackWidth,
            height: trackHeight,
            padding: const EdgeInsets.all(2.0),
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: AgentationRadii.br8,
            ),
            child: Align(
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: thumbSize,
                height: thumbSize,
                decoration: BoxDecoration(
                  color: thumbColor,
                  shape: BoxShape.circle,
                  boxShadow: isEnabled
                      ? const [
                          BoxShadow(
                            color: AgentationColors.shadowSubtle,
                            blurRadius: 2.0,
                            offset: Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
