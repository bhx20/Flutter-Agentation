import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

class _AgentChatMsg {
  const _AgentChatMsg({
    required this.isAgent,
    required this.text,
    this.isThinking = false,
    this.revealProgress = 1.0,
  });

  final bool isAgent;
  final String text;
  final bool isThinking;
  final double revealProgress;

  _AgentChatMsg copyWith({
    bool? isThinking,
    double? revealProgress,
  }) {
    return _AgentChatMsg(
      isAgent: isAgent,
      text: text,
      isThinking: isThinking ?? this.isThinking,
      revealProgress: revealProgress ?? this.revealProgress,
    );
  }
}

class _AgentChatState {
  const _AgentChatState({
    this.messages = const [],
    this.showDiff = false,
    this.opacity = 1.0,
  });

  final List<_AgentChatMsg> messages;
  final bool showDiff;
  final double opacity;

  _AgentChatState copyWith({
    List<_AgentChatMsg>? messages,
    bool? showDiff,
    double? opacity,
  }) {
    return _AgentChatState(
      messages: messages ?? this.messages,
      showDiff: showDiff ?? this.showDiff,
      opacity: opacity ?? this.opacity,
    );
  }
}

/// Animated two-way Agent Sync MCP chat demonstration matching the upstream
/// interactive conversation card adapted for Flutter screens and Dart files.
class AgentSyncDemo extends StatefulWidget {
  const AgentSyncDemo({super.key});

  @override
  State<AgentSyncDemo> createState() => _AgentSyncDemoState();
}

class _AgentSyncDemoState extends State<AgentSyncDemo>
    with SingleTickerProviderStateMixin {
  static const List<({bool isAgent, String text})> _conversation = [
    (isAgent: false, text: AppStrings.demoAgentPrompt1),
    (isAgent: true, text: AppStrings.demoAgentReply1),
    (isAgent: false, text: AppStrings.demoAgentPrompt2),
    (isAgent: true, text: AppStrings.demoAgentReply2),
  ];

  final ValueNotifier<_AgentChatState> _stateNotifier =
      ValueNotifier<_AgentChatState>(const _AgentChatState());

  late final AnimationController _shimmerController;
  int _loopToken = 0;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();
    _runConversationLoop();
  }

  @override
  void dispose() {
    _loopToken++;
    _shimmerController.dispose();
    _stateNotifier.dispose();
    super.dispose();
  }

  Future<void> _delay(int ms, int token) async {
    await Future<void>.delayed(Duration(milliseconds: ms));
    if (!mounted || token != _loopToken) {
      throw const _DemoCancelled();
    }
  }

  Future<void> _streamMessage(int msgIndex, int textLength, int token) async {
    final int totalMs = 500 + textLength * 8;
    final DateTime start = DateTime.now();

    while (mounted && token == _loopToken) {
      final int elapsedMs = DateTime.now().difference(start).inMilliseconds;
      final double linear = (elapsedMs / totalMs).clamp(0.0, 1.0);
      final double eased = 1.0 - (1.0 - linear) * (1.0 - linear);

      final List<_AgentChatMsg> next = List.of(_stateNotifier.value.messages);
      if (msgIndex < next.length) {
        next[msgIndex] = next[msgIndex].copyWith(revealProgress: eased);
        _stateNotifier.value = _stateNotifier.value.copyWith(messages: next);
      }

      if (linear >= 1.0) break;
      await Future<void>.delayed(const Duration(milliseconds: 16));
    }
    if (!mounted || token != _loopToken) {
      throw const _DemoCancelled();
    }
  }

  Future<void> _runConversationLoop() async {
    final int token = ++_loopToken;
    try {
      while (mounted && token == _loopToken) {
        _stateNotifier.value = const _AgentChatState();
        await _delay(400, token);

        for (int i = 0; i < _conversation.length; i++) {
          final item = _conversation[i];
          final bool isLast = i == _conversation.length - 1;

          if (item.isAgent) {
            final int msgIndex = _stateNotifier.value.messages.length;
            _stateNotifier.value = _stateNotifier.value.copyWith(
              messages: [
                ..._stateNotifier.value.messages,
                _AgentChatMsg(
                  isAgent: true,
                  text: item.text,
                  isThinking: true,
                  revealProgress: 0.0,
                ),
              ],
            );

            await _delay(600, token);

            final List<_AgentChatMsg> current =
                List.of(_stateNotifier.value.messages);
            current[msgIndex] = current[msgIndex].copyWith(
              isThinking: false,
              revealProgress: 0.0,
            );
            _stateNotifier.value =
                _stateNotifier.value.copyWith(messages: current);

            await _streamMessage(msgIndex, item.text.length, token);

            if (isLast) {
              _stateNotifier.value =
                  _stateNotifier.value.copyWith(showDiff: true);
            }
          } else {
            _stateNotifier.value = _stateNotifier.value.copyWith(
              messages: [
                ..._stateNotifier.value.messages,
                _AgentChatMsg(
                  isAgent: false,
                  text: item.text,
                  isThinking: false,
                  revealProgress: 1.0,
                ),
              ],
            );
          }

          if (!isLast) {
            await _delay(600, token);
          }
        }

        await _delay(2200, token);
        _stateNotifier.value = _stateNotifier.value.copyWith(opacity: 0.0);
        await _delay(360, token);
        _stateNotifier.value = const _AgentChatState();
        await _delay(500, token);
      }
    } on _DemoCancelled {
      // Disposed cleanly.
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: isMobile ? 250.0 : 230.0),
      padding: isMobile
          ? AppInsets.agentChatMobile
          : AppInsets.agentChatDesktop,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadii.rounded16,
        border: Border.all(color: AppColors.black06),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black06,
            blurRadius: 20.0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ValueListenableBuilder<_AgentChatState>(
        valueListenable: _stateNotifier,
        builder: (context, state, _) {
          return AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: state.opacity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < state.messages.length; i++) ...[
                  _buildMessageRow(state.messages[i]),
                  if (i < state.messages.length - 1 || state.showDiff)
                    AppDimensions.h12,
                ],
                if (state.showDiff) _buildDiffRow(isMobile: isMobile),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMessageRow(_AgentChatMsg msg) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        SizedBox(
          width: 38.0,
          child: Text(
            msg.isAgent ? AppStrings.demoAgentLabel : AppStrings.demoYouLabel,
            style: AppTypography.segmentedTab.copyWith(
              letterSpacing: 0,
              color: msg.isAgent ? AppColors.demoBrightBlue : AppColors.black40,
            ),
          ),
        ),
        AppDimensions.w12,
        Expanded(
          child: msg.isThinking
              ? _buildThinkingShimmer()
              : _buildStreamingText(msg.text, msg.revealProgress),
        ),
      ],
    );
  }

  Widget _buildThinkingShimmer() {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, child) {
        final double slide = -1.0 + _shimmerController.value * 2.0;
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(slide - 0.6, 0.0),
              end: Alignment(slide + 0.6, 0.0),
              colors: const [
                AppColors.black30,
                AppColors.black65,
                AppColors.black30,
              ],
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: Text(
        AppStrings.demoThinking,
        style: AppTypography.codeBlockContent.copyWith(
          height: 1.55,
          color: AppColors.black,
        ),
      ),
    );
  }

  Widget _buildStreamingText(String rawText, double progress) {
    final List<TextSpan> spans = _parseBoldSpans(rawText);
    final Widget rich = Text.rich(
      TextSpan(
        style: AppTypography.codeBlockContent.copyWith(
          height: 1.55,
          color: AppColors.demoDarkOverlay,
        ),
        children: spans,
      ),
    );

    if (progress >= 1.0) return rich;

    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        final double p = progress.clamp(0.0, 1.0);
        final double solidStop = (p * 1.12 - 0.06).clamp(0.0, 1.0);
        final double midStop = (p * 1.12 + 0.02).clamp(0.0, 1.0);
        final double endStop = (p * 1.12 + 0.10).clamp(0.0, 1.0);
        return LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: [solidStop, midStop, endStop],
          colors: const [
            AppColors.black,
            AppColors.black35,
            AppColors.transparent,
          ],
        ).createShader(bounds);
      },
      child: rich,
    );
  }

  List<TextSpan> _parseBoldSpans(String input) {
    final List<TextSpan> spans = [];
    final RegExp exp = RegExp(r'\*\*([^*]+)\*\*');
    int cursor = 0;
    for (final match in exp.allMatches(input)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: input.substring(cursor, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(1),
          style: AppTypography.codeBlockContent.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.demoDarkOverlay,
          ),
        ),
      );
      cursor = match.end;
    }
    if (cursor < input.length) {
      spans.add(TextSpan(text: input.substring(cursor)));
    }
    return spans;
  }

  Widget _buildDiffRow({bool isMobile = false}) {
    return Padding(
      padding: isMobile ? AppInsets.l42 : AppInsets.l50,
      child: Wrap(
        spacing: AppDimensions.d8,
        runSpacing: AppDimensions.d6,
        children: const [
          _DiffFilePill(
            fileName: AppStrings.demoDiffFile1,
            added: 32,
            removed: 8,
            iconColor: AppColors.demoFlutterBlue,
          ),
          _DiffFilePill(
            fileName: AppStrings.demoDiffFile2,
            added: 14,
            removed: 0,
            iconColor: AppColors.demoBrightBlue,
          ),
        ],
      ),
    );
  }
}

class _DiffFilePill extends StatelessWidget {
  const _DiffFilePill({
    required this.fileName,
    required this.added,
    required this.removed,
    required this.iconColor,
  });

  final String fileName;
  final int added;
  final int removed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppInsets.h10v4,
      decoration: BoxDecoration(
        color: AppColors.black04Alt,
        borderRadius: AppRadii.rounded6,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const FlutterLogo(size: AppDimensions.d13, style: FlutterLogoStyle.markOnly),
          AppDimensions.w6,
          Flexible(
            child: Text(
              fileName,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.sidebarFooterVersion.copyWith(
                fontFamily: AppTypography.fontMono,
                fontFamilyFallback: AppTypography.fontMonoFallback,
                color: AppColors.black70,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          AppDimensions.w6,
          Text(
            '+$added',
            style: AppTypography.codeSmall.copyWith(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: AppColors.demoGreenBright,
            ),
          ),
          if (removed > 0) ...[
            AppDimensions.w5,
            Text(
              '-$removed',
              style: AppTypography.codeSmall.copyWith(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: AppColors.accentRed,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DemoCancelled implements Exception {
  const _DemoCancelled();
}
