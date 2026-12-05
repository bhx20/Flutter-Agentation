import 'dart:async';
import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import 'browser_window_frame.dart';

/// Cursor types for the interactive demo animation.
enum DemoCursorType { pointer, crosshair, ibeam }

/// Immutable state snapshot for the automated agentation interactive demo loop.
class _HeroDemoState {
  final double cursorX;
  final double cursorY;
  final DemoCursorType cursorType;
  final int cursorMoveDurationMs;
  final bool isToolbarExpanded;
  final bool isToolbarClicking;
  final bool isToolbarHovered;
  final bool isCopyHovered;
  final bool isCopyClicked;
  final bool showHighlight;
  final bool showPopup;
  final bool isAreaSelection;
  final String popupHeader;
  final String popupSourceTag;
  final String popupText;
  final Offset popupOffset;
  final bool showPin1;
  final bool showPin2;
  final bool showAreaOutline;
  final bool showTerminal;
  final String terminalText;
  final bool isBrowserFaded;
  final String? tooltipMessage;
  final String? tooltipShortcut;
  final double? tooltipCenterX;
  final double? tooltipBottomY;

  const _HeroDemoState({
    required this.cursorX,
    required this.cursorY,
    required this.cursorType,
    required this.cursorMoveDurationMs,
    required this.isToolbarExpanded,
    required this.isToolbarClicking,
    required this.isToolbarHovered,
    required this.isCopyHovered,
    required this.isCopyClicked,
    required this.showHighlight,
    required this.showPopup,
    this.isAreaSelection = false,
    required this.popupHeader,
    required this.popupSourceTag,
    required this.popupText,
    required this.popupOffset,
    required this.showPin1,
    required this.showPin2,
    required this.showAreaOutline,
    required this.showTerminal,
    required this.terminalText,
    required this.isBrowserFaded,
    this.tooltipMessage,
    this.tooltipShortcut,
    this.tooltipCenterX,
    this.tooltipBottomY,
  });

  factory _HeroDemoState.initial() => const _HeroDemoState(
        cursorX: 320,
        cursorY: 140,
        cursorType: DemoCursorType.pointer,
        cursorMoveDurationMs: 400,
        isToolbarExpanded: false,
        isToolbarClicking: false,
        isToolbarHovered: false,
        isCopyHovered: false,
        isCopyClicked: false,
        showHighlight: false,
        showPopup: false,
        isAreaSelection: false,
        popupHeader: 'EditableText',
        popupSourceTag: 'selectable_text.dart',
        popupText: '',
        popupOffset: Offset(70, 24),
        showPin1: false,
        showPin2: false,
        showAreaOutline: false,
        showTerminal: false,
        terminalText: '',
        isBrowserFaded: false,
        tooltipMessage: null,
        tooltipShortcut: null,
        tooltipCenterX: null,
        tooltipBottomY: null,
      );

  _HeroDemoState copyWith({
    double? cursorX,
    double? cursorY,
    DemoCursorType? cursorType,
    int? cursorMoveDurationMs,
    bool? isToolbarExpanded,
    bool? isToolbarClicking,
    bool? isToolbarHovered,
    bool? isCopyHovered,
    bool? isCopyClicked,
    bool? showHighlight,
    bool? showPopup,
    bool? isAreaSelection,
    String? popupHeader,
    String? popupSourceTag,
    String? popupText,
    Offset? popupOffset,
    bool? showPin1,
    bool? showPin2,
    bool? showAreaOutline,
    bool? showTerminal,
    String? terminalText,
    bool? isBrowserFaded,
    String? tooltipMessage,
    String? tooltipShortcut,
    double? tooltipCenterX,
    double? tooltipBottomY,
    bool clearTooltip = false,
  }) {
    return _HeroDemoState(
      cursorX: cursorX ?? this.cursorX,
      cursorY: cursorY ?? this.cursorY,
      cursorType: cursorType ?? this.cursorType,
      cursorMoveDurationMs: cursorMoveDurationMs ?? this.cursorMoveDurationMs,
      isToolbarExpanded: isToolbarExpanded ?? this.isToolbarExpanded,
      isToolbarClicking: isToolbarClicking ?? this.isToolbarClicking,
      isToolbarHovered: isToolbarHovered ?? this.isToolbarHovered,
      isCopyHovered: isCopyHovered ?? this.isCopyHovered,
      isCopyClicked: isCopyClicked ?? this.isCopyClicked,
      showHighlight: showHighlight ?? this.showHighlight,
      showPopup: showPopup ?? this.showPopup,
      isAreaSelection: isAreaSelection ?? this.isAreaSelection,
      popupHeader: popupHeader ?? this.popupHeader,
      popupSourceTag: popupSourceTag ?? this.popupSourceTag,
      popupText: popupText ?? this.popupText,
      popupOffset: popupOffset ?? this.popupOffset,
      showPin1: showPin1 ?? this.showPin1,
      showPin2: showPin2 ?? this.showPin2,
      showAreaOutline: showAreaOutline ?? this.showAreaOutline,
      showTerminal: showTerminal ?? this.showTerminal,
      terminalText: terminalText ?? this.terminalText,
      isBrowserFaded: isBrowserFaded ?? this.isBrowserFaded,
      tooltipMessage: clearTooltip ? null : (tooltipMessage ?? this.tooltipMessage),
      tooltipShortcut: clearTooltip ? null : (tooltipShortcut ?? this.tooltipShortcut),
      tooltipCenterX: clearTooltip ? null : (tooltipCenterX ?? this.tooltipCenterX),
      tooltipBottomY: clearTooltip ? null : (tooltipBottomY ?? this.tooltipBottomY),
    );
  }
}

/// Interactive animated mock window showcasing the live Flutter Agentation workflow.
/// Matches the animated hero demo flow from https://www.agentation.com/.
class InteractivePreview extends StatefulWidget {
  const InteractivePreview({super.key});

  @override
  State<InteractivePreview> createState() => _InteractivePreviewState();
}

class _InteractivePreviewState extends State<InteractivePreview> {
  final ValueNotifier<_HeroDemoState> _stateNotifier =
      ValueNotifier<_HeroDemoState>(_HeroDemoState.initial());
  final ValueNotifier<bool> _isPausedNotifier = ValueNotifier<bool>(false);

  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimationLoop();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _stateNotifier.dispose();
    _isPausedNotifier.dispose();
    super.dispose();
  }

  Future<void> _delay(int ms) async {
    if (_disposed || !mounted) return;
    await Future.delayed(Duration(milliseconds: ms));
  }

  Future<void> _startAnimationLoop() async {
    while (!_disposed && mounted) {
      if (!_isPausedNotifier.value) {
        await _runSingleCycle();
      } else {
        await _delay(500);
      }
    }
  }

  Future<void> _runSingleCycle() async {
    // 0. Initial Reset
    _stateNotifier.value = _HeroDemoState.initial();
    await _delay(700);
    if (_disposed || !mounted) return;

    // 1. Move cursor to floating toolbar in bottom right
    _stateNotifier.value = _stateNotifier.value.copyWith(
      cursorX: 535,
      cursorY: 280,
      cursorMoveDurationMs: 600,
    );
    await _delay(650);
    if (_disposed || !mounted) return;

    // Hover toolbar
    _stateNotifier.value = _stateNotifier.value.copyWith(
      isToolbarHovered: true,
      cursorMoveDurationMs: 200,
    );
    await _delay(300);
    if (_disposed || !mounted) return;

    // Click toolbar down
    _stateNotifier.value = _stateNotifier.value.copyWith(
      isToolbarClicking: true,
    );
    await _delay(150);
    if (_disposed || !mounted) return;

    // Expand toolbar & switch to crosshair cursor
    _stateNotifier.value = _stateNotifier.value.copyWith(
      isToolbarClicking: false,
      isToolbarHovered: false,
      isToolbarExpanded: true,
      cursorType: DemoCursorType.crosshair,
      cursorMoveDurationMs: 300,
    );
    await _delay(450);
    if (_disposed || !mounted) return;

    // 2. Move crosshair cursor to Card 1 skeleton text widget
    _stateNotifier.value = _stateNotifier.value.copyWith(
      cursorX: 88,
      cursorY: 58,
      cursorMoveDurationMs: 650,
    );
    await _delay(700);
    if (_disposed || !mounted) return;

    // Hover highlight appears over the widget (tightly hugging element)
    _stateNotifier.value = _stateNotifier.value.copyWith(
      showHighlight: true,
    );
    await _delay(400);
    if (_disposed || !mounted) return;

    // Click: Hide highlight, open feedback popup (Widget mode: Blue theme)
    const text1 = 'Change to primary style';
    _stateNotifier.value = _stateNotifier.value.copyWith(
      showHighlight: false,
      showPopup: true,
      isAreaSelection: false,
      popupHeader: 'EditableText',
      popupSourceTag: 'selectable_text.dart',
      popupText: '',
      popupOffset: const Offset(70, 24),
    );
    await _delay(350);
    if (_disposed || !mounted) return;

    // Type feedback 1 letter by letter
    for (int i = 1; i <= text1.length; i++) {
      if (_disposed || !mounted) return;
      _stateNotifier.value = _stateNotifier.value.copyWith(
        popupText: text1.substring(0, i),
      );
      await _delay(32);
    }
    await _delay(400);
    if (_disposed || !mounted) return;

    // Submit popup 1 -> Pin 1 (Blue) pops into place
    _stateNotifier.value = _stateNotifier.value.copyWith(
      showPopup: false,
      showPin1: true,
    );
    await _delay(550);
    if (_disposed || !mounted) return;

    // 3. Move cursor to Card 2 for area selection
    _stateNotifier.value = _stateNotifier.value.copyWith(
      cursorX: 230,
      cursorY: 42,
      cursorMoveDurationMs: 500,
    );
    await _delay(500);
    if (_disposed || !mounted) return;

    // Drag crosshair across Card 2 to select area
    _stateNotifier.value = _stateNotifier.value.copyWith(
      cursorX: 360,
      cursorY: 130,
      cursorMoveDurationMs: 400,
      showAreaOutline: true,
    );
    await _delay(450);
    if (_disposed || !mounted) return;

    // Open popup for Card 2 (Area mode: Green theme)
    const text2 = 'Add hover states';
    _stateNotifier.value = _stateNotifier.value.copyWith(
      showPopup: true,
      isAreaSelection: true,
      popupHeader: 'AreaSelection',
      popupSourceTag: 'card.dart:68',
      popupText: '',
      popupOffset: const Offset(175, 28),
    );
    await _delay(350);
    if (_disposed || !mounted) return;

    // Type feedback 2
    for (int i = 1; i <= text2.length; i++) {
      if (_disposed || !mounted) return;
      _stateNotifier.value = _stateNotifier.value.copyWith(
        popupText: text2.substring(0, i),
      );
      await _delay(32);
    }
    await _delay(400);
    if (_disposed || !mounted) return;

    // Submit popup 2 -> Pin 2 (Green) pops into place
    _stateNotifier.value = _stateNotifier.value.copyWith(
      showPopup: false,
      showPin2: true,
    );
    await _delay(550);
    if (_disposed || !mounted) return;

    // 4. Move cursor to Copy button in the bottom compact toolbar
    _stateNotifier.value = _stateNotifier.value.copyWith(
      cursorX: 472,
      cursorY: 284,
      cursorType: DemoCursorType.pointer,
      cursorMoveDurationMs: 550,
    );
    await _delay(600);
    if (_disposed || !mounted) return;

    // Hover copy button -> Careted Tooltip pops up above Copy button!
    _stateNotifier.value = _stateNotifier.value.copyWith(
      isCopyHovered: true,
      tooltipMessage: 'Copy output',
      tooltipShortcut: 'C',
      tooltipCenterX: 472,
      tooltipBottomY: 46,
    );
    await _delay(500);
    if (_disposed || !mounted) return;

    // Click copy button -> checkmark active, hide tooltip
    _stateNotifier.value = _stateNotifier.value.copyWith(
      isCopyHovered: false,
      isCopyClicked: true,
      clearTooltip: true,
    );
    await _delay(400);
    if (_disposed || !mounted) return;

    // 5. Open terminal window / agent markdown preview
    _stateNotifier.value = _stateNotifier.value.copyWith(
      isBrowserFaded: true,
      showTerminal: true,
      terminalText: '',
    );
    await _delay(350);
    if (_disposed || !mounted) return;

    // Stream terminal markdown output line by line
    const terminalLines = [
      '## Page Feedback',
      '',
      '### 1. EditableText',
      'Change to primary style',
      'File: selectable_text.dart',
      '',
      '### 2. AreaSelection',
      'Add hover states',
      'File: card.dart:68',
    ];

    String currentContent = '';
    for (final line in terminalLines) {
      if (_disposed || !mounted) return;
      currentContent += (currentContent.isEmpty ? '' : '\n') + line;
      _stateNotifier.value = _stateNotifier.value.copyWith(
        terminalText: currentContent,
      );
      await _delay(60);
    }

    // 6. Pause for viewer inspection
    await _delay(2800);
    if (_disposed || !mounted) return;

    // 7. Fade out terminal and reset for next loop
    _stateNotifier.value = _stateNotifier.value.copyWith(
      showTerminal: false,
      isBrowserFaded: false,
      isToolbarExpanded: false,
      showPin1: false,
      showPin2: false,
      showAreaOutline: false,
      isCopyClicked: false,
      clearTooltip: true,
    );
    await _delay(500);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppDimensions.d860),
        child: BrowserWindowFrame(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final containerWidth = constraints.maxWidth;
              final effectiveHeight = isMobile ? 260.0 : 310.0;

              return SizedBox(
                height: effectiveHeight,
                child: ValueListenableBuilder<_HeroDemoState>(
                  valueListenable: _stateNotifier,
                  builder: (context, state, _) {
                    // Compute responsive coordinates
                    final card1Left = isMobile ? 0.0 : 44.0;
                    final cardWidth = isMobile
                        ? ((containerWidth - 16.0) / 3)
                        : ((containerWidth - 44.0 - 28.0) / 3);
                    final card2Left = card1Left + cardWidth + (isMobile ? 8.0 : 14.0);

                    // Compute responsive cursor position
                    final targetCursorX = (state.cursorX / 560.0) * containerWidth;
                    final boundedCursorX = targetCursorX.clamp(8.0, containerWidth - 20.0);
                    final targetCursorY = isMobile
                        ? (state.cursorY * 0.78).clamp(8.0, effectiveHeight - 20.0)
                        : state.cursorY.clamp(10.0, effectiveHeight - 20.0);

                    // Dynamic position for Copy button tooltip
                    final copyCenterX = containerWidth - (isMobile ? 70.0 : 88.0);

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // 1. Dashboard Content
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: state.isBrowserFaded ? 0.35 : 1.0,
                          child: _buildDashboardContent(
                            context,
                            state,
                            isMobile,
                            cardWidth,
                          ),
                        ),

                        // 2. Widget Blue Outline Highlight - tightly hugs element size on all screens
                        if (state.showHighlight)
                          Positioned(
                            left: card1Left + (isMobile ? 8.0 : 14.0) - 2.5,
                            top: (isMobile ? 30.0 : 38.0) + (isMobile ? 8.0 : 14.0) - 2.5,
                            width: (isMobile ? 36.0 : 60.0) + 5.0,
                            height: (isMobile ? 7.0 : 9.0) + 5.0,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: AppColors.accentBlue,
                                    width: 1.5,
                                  ),
                                  color: AppColors.accentBlue.withValues(alpha: 0.12),
                                ),
                              ),
                            ),
                          ),

                        // 3. Card 2 Green Area Outline - tightly hugs Card 2 on all screens
                        if (state.showAreaOutline)
                          Positioned(
                            left: card2Left - 2.5,
                            top: (isMobile ? 30.0 : 38.0) - 2.5,
                            width: cardWidth + 5.0,
                            height: (isMobile ? 70.0 : 100.0) + 5.0,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: AppRadii.rounded10,
                                  border: Border.all(
                                    color: AppColors.accentGreen,
                                    width: 2.0,
                                  ),
                                  color: AppColors.accentGreen.withValues(alpha: 0.08),
                                ),
                              ),
                            ),
                          ),

                        // 4. "Feedback for your agent" Popup Card (User design: EditableText with blue focus box)
                        if (state.showPopup)
                          Positioned(
                            left: isMobile ? 8.0 : (state.popupOffset.dx).clamp(10.0, containerWidth - 265.0),
                            top: isMobile ? 18.0 : state.popupOffset.dy,
                            child: _buildFeedbackPopup(state, isMobile),
                          ),

                        // 5. Floating Bottom-Right Toolbar Box (Compact 28px height design)
                        Positioned(
                          bottom: isMobile ? 8 : 12,
                          right: isMobile ? 8 : 12,
                          child: _buildFloatingToolbar(state),
                        ),

                        // 6. Careted Tooltip floating above hovered action button
                        if (state.tooltipMessage != null)
                          _buildCaretedTooltip(
                            message: state.tooltipMessage!,
                            shortcut: state.tooltipShortcut,
                            centerX: copyCenterX,
                            bottomY: isMobile ? 40.0 : 46.0,
                          ),

                        // 7. Formatted Copied Output / Terminal Window Overlay
                        if (state.showTerminal)
                          Positioned(
                            top: 8,
                            right: 8,
                            left: isMobile ? 8 : null,
                            width: isMobile ? null : 360,
                            height: isMobile ? 240 : 250,
                            child: _buildTerminalWindow(state),
                          ),

                        // 8. Virtual Animated Cursor
                        AnimatedPositioned(
                          duration: Duration(milliseconds: state.cursorMoveDurationMs),
                          curve: Curves.easeInOutCubic,
                          left: boundedCursorX,
                          top: targetCursorY,
                          child: IgnorePointer(
                            child: _DemoCursor(type: state.cursorType),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardContent(
    BuildContext context,
    _HeroDemoState state,
    bool isMobile,
    double cardWidth,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left sidebar icon navigation
        if (!isMobile) ...[
          Column(
            children: [
              ...List.generate(
                4,
                (i) => Container(
                  width: AppDimensions.d28,
                  height: AppDimensions.d28,
                  margin: AppInsets.b12,
                  decoration: BoxDecoration(
                    color: i == 0 ? AppColors.borderMedium : AppColors.scrollbarTrack,
                    borderRadius: AppRadii.rounded6,
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.d90),
              Container(
                width: AppDimensions.d24,
                height: AppDimensions.d24,
                decoration: const BoxDecoration(
                  color: AppColors.borderMedium,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          AppDimensions.w16,
        ],

        // Main Content Area
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar: Sanket's dashboard
              Row(
                children: [
                  Container(
                    width: isMobile ? 18.0 : AppDimensions.d22,
                    height: isMobile ? 18.0 : AppDimensions.d22,
                    decoration: BoxDecoration(
                      color: AppColors.borderMedium,
                      borderRadius: AppRadii.rounded6,
                    ),
                  ),
                  AppDimensions.w10,
                  Flexible(
                    child: Text(
                      AppStrings.previewMockDashboard,
                      style: AppTypography.cardTitleSlate.copyWith(
                        fontSize: isMobile ? 11.0 : 13.0,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: isMobile ? 50.0 : AppDimensions.d80,
                    height: isMobile ? 18.0 : AppDimensions.d24,
                    decoration: BoxDecoration(
                      color: AppColors.scrollbarTrack,
                      borderRadius: AppRadii.rounded6,
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 8.0 : 14.0),

              // 3 Cards in a row (horizontal layout matching reference across devices)
              Row(
                children: [
                  Expanded(
                    child: _buildMockCard(
                      showPin: state.showPin1,
                      pinNumber: '1',
                      isMobile: isMobile,
                    ),
                  ),
                  SizedBox(width: isMobile ? 8.0 : 14.0),
                  Expanded(
                    child: _buildMockCard(
                      showPin: state.showPin2,
                      pinNumber: '2',
                      isGreenPin: true,
                      isMobile: isMobile,
                    ),
                  ),
                  SizedBox(width: isMobile ? 8.0 : 14.0),
                  Expanded(
                    child: _buildMockCard(isMobile: isMobile),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 8.0 : 14.0),

              // Large Table Skeleton Container
              Container(
                width: double.infinity,
                padding: isMobile
                    ? const EdgeInsets.symmetric(horizontal: 10, vertical: 8)
                    : const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.textWhite,
                  borderRadius: AppRadii.rounded8,
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: isMobile ? 8 : AppDimensions.d12,
                      runSpacing: 4,
                      children: [
                        _skeletonBar(isMobile ? 45 : 70, isMobile ? 6 : 8),
                        _skeletonBar(isMobile ? 70 : 110, isMobile ? 6 : 8),
                        _skeletonBar(isMobile ? 40 : 60, isMobile ? 6 : 8),
                      ],
                    ),
                    SizedBox(height: isMobile ? 6 : 10),
                    Wrap(
                      spacing: isMobile ? 8 : AppDimensions.d12,
                      runSpacing: 4,
                      children: [
                        _skeletonBar(isMobile ? 60 : 90, isMobile ? 6 : 8),
                        _skeletonBar(isMobile ? 40 : 60, isMobile ? 6 : 8),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _skeletonBar(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.borderMedium,
        borderRadius: AppRadii.rounded6,
      ),
    );
  }

  Widget _buildMockCard({
    bool showPin = false,
    String pinNumber = '1',
    bool isGreenPin = false,
    bool isMobile = false,
  }) {
    final cardHeight = isMobile ? 70.0 : 100.0;
    final padding = isMobile ? const EdgeInsets.all(8.0) : AppInsets.all14;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: cardHeight,
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _skeletonBar(isMobile ? 36.0 : 60.0, isMobile ? 7.0 : 9.0),
              Container(
                width: isMobile ? 48.0 : AppDimensions.d80,
                height: isMobile ? 18.0 : AppDimensions.d24,
                decoration: BoxDecoration(
                  color: AppColors.scrollbarTrack,
                  borderRadius: AppRadii.rounded6,
                ),
              ),
            ],
          ),
        ),

        // Pin Badge
        if (showPin)
          Positioned(
            top: isMobile ? 4.0 : 6.0,
            left: isMobile ? 6.0 : 10.0,
            child: _buildPinBadge(
              pinNumber,
              isGreenPin: isGreenPin,
              isMobile: isMobile,
            ),
          ),
      ],
    );
  }

  Widget _buildPinBadge(
    String number, {
    bool isGreenPin = false,
    bool isMobile = false,
  }) {
    final color = isGreenPin ? AppColors.accentGreen : AppColors.accentBlue;
    final size = isMobile ? 15.0 : AppDimensions.d18;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          number,
          style: TextStyle(
            fontFamily: AppTypography.fontInter,
            fontSize: isMobile ? 8.5 : 10.0,
            fontWeight: FontWeight.w700,
            color: AppColors.textWhite,
          ),
        ),
      ),
    );
  }

  /// Compact floating pill toolbar precisely matching user design:
  /// Height 28px, compact width ~180px, icons 12px.
  /// Pause | Components (4 squares) | Eye | Copy | Trash | Settings | Divider | Close
  Widget _buildFloatingToolbar(_HeroDemoState state) {
    final isExpanded = state.isToolbarExpanded;
    final isClicking = state.isToolbarClicking;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      height: 28.0,
      width: isExpanded ? 182.0 : 28.0,
      transform: isClicking ? Matrix4.diagonal3Values(0.92, 0.92, 1.0) : Matrix4.identity(),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF111215),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 0.8,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 14,
            offset: Offset(0, 4),
            spreadRadius: -1,
          ),
        ],
      ),
      child: isExpanded
          ? OverflowBox(
              minWidth: 182.0,
              maxWidth: 182.0,
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 1. Pause ||
                    AgentationIcons.pause(
                      size: 12.0,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                    // 2. Component (4 rounded squares)
                    AgentationIcons.component(
                      size: 12.0,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                    // 3. Eye
                    AgentationIcons.eye(
                      size: 12.0,
                      color: Colors.white.withValues(alpha: 0.45),
                    ),
                    // 4. Copy (with checkmark on click)
                    Container(
                      padding: const EdgeInsets.all(1.5),
                      decoration: BoxDecoration(
                        color: state.isCopyClicked
                            ? AppColors.accentGreen.withValues(alpha: 0.25)
                            : (state.isCopyHovered
                                ? Colors.white.withValues(alpha: 0.15)
                                : Colors.transparent),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: state.isCopyClicked
                          ? const Icon(
                              Icons.check,
                              size: 11,
                              color: AppColors.accentGreen,
                            )
                          : AgentationIcons.copy(
                              size: 12.0,
                              color: state.isCopyHovered
                                  ? Colors.white
                                  : Colors.white.withValues(alpha: 0.45),
                            ),
                    ),
                    // 5. Trash
                    AgentationIcons.trash(
                      size: 12.0,
                      color: Colors.white.withValues(alpha: 0.45),
                    ),
                    // 6. Gear / Settings
                    AgentationIcons.gear(
                      size: 12.0,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                    // 7. Subtle vertical divider
                    Container(
                      width: 0.8,
                      height: 11,
                      color: Colors.white.withValues(alpha: 0.18),
                    ),
                    // 8. Close X
                    AgentationIcons.close(
                      size: 12.0,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            )
          : Center(
              child: AgentationIcons.listSparkle(
                size: 12.0,
                color: Colors.white,
              ),
            ),
    );
  }

  /// Compact floating careted dark tooltip.
  Widget _buildCaretedTooltip({
    required String message,
    String? shortcut,
    required double centerX,
    required double bottomY,
  }) {
    return Positioned(
      left: centerX - 48,
      bottom: bottomY,
      child: IgnorePointer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1E22),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                  width: 0.8,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black45,
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontInter,
                      fontSize: 10.0,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  if (shortcut != null) ...[
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        shortcut,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontInter,
                          fontSize: 9.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            CustomPaint(
              size: const Size(8, 4),
              painter: _CaretPainter(color: const Color(0xFF1C1E22)),
            ),
          ],
        ),
      ),
    );
  }

  /// Comment box UI matching the uploaded reference image:
  /// Dark card, > <> EditableText [selectable_text.dart], focus input with cursor,
  /// and right-aligned Cancel / Add button.
  /// Dynamically themes Blue for widget selection and Green for area selection.
  Widget _buildFeedbackPopup(_HeroDemoState state, bool isMobile) {
    final isArea = state.isAreaSelection;
    final accentColor = isArea ? const Color(0xFF10B981) : const Color(0xFF007AFF);
    final buttonColor = isArea ? const Color(0xFF059669) : const Color(0xFF1565C0);
    final buttonShadow = isArea ? const Color(0x3310B981) : const Color(0x33007AFF);
    final headerIcon = isArea ? Icons.crop_free_rounded : Icons.code_rounded;
    final headerIconColor = isArea ? const Color(0xFF10B981) : const Color(0xFF3B82F6);

    return Container(
      width: isMobile ? 210 : 255,
      padding: EdgeInsets.all(isMobile ? 10 : 12),
      decoration: BoxDecoration(
        color: const Color(0xFF16171B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1.0,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x99000000),
            blurRadius: 24,
            offset: Offset(0, 10),
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Header row: > [icon] Title [file_tag]
          Row(
            children: [
              Icon(
                Icons.chevron_right_rounded,
                size: isMobile ? 13.0 : 15.0,
                color: const Color(0xFF787C88),
              ),
              const SizedBox(width: 3.0),
              Icon(
                headerIcon,
                size: isMobile ? 11.5 : 13.0,
                color: headerIconColor,
              ),
              const SizedBox(width: 5.0),
              Flexible(
                child: Text(
                  state.popupHeader,
                  style: TextStyle(
                    fontFamily: AppTypography.fontInter,
                    fontSize: isMobile ? 10.5 : 12.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 5.0),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4.5, vertical: 1.5),
                decoration: BoxDecoration(
                  color: const Color(0xFF23252B),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  state.popupSourceTag,
                  style: TextStyle(
                    fontFamily: AppTypography.fontInter,
                    fontSize: isMobile ? 8.5 : 9.5,
                    color: const Color(0xFF8E929E),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 8.0 : 10.0),

          // 2. Input Box with blue/green focus outline and typing cursor
          Container(
            width: double.infinity,
            height: isMobile ? 32.0 : 38.0,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 8.0 : 10.0,
              vertical: isMobile ? 6.0 : 8.0,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF121316),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: accentColor,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                if (state.popupText.isEmpty) ...[
                  // Cursor before placeholder
                  Container(
                    width: 1.8,
                    height: isMobile ? 12.0 : 14.0,
                    color: accentColor,
                  ),
                  const SizedBox(width: 4.0),
                  Expanded(
                    child: Text(
                      'What should change?',
                      style: TextStyle(
                        fontFamily: AppTypography.fontInter,
                        fontSize: isMobile ? 10.0 : 11.5,
                        color: const Color(0xFF6C707B),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ] else ...[
                  // Typed text followed by active cursor
                  Flexible(
                    child: Text(
                      state.popupText,
                      style: TextStyle(
                        fontFamily: AppTypography.fontInter,
                        fontSize: isMobile ? 10.0 : 11.5,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 2.0),
                  Container(
                    width: 1.8,
                    height: isMobile ? 12.0 : 14.0,
                    color: accentColor,
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: isMobile ? 8.0 : 10.0),

          // 3. Actions Row: Cancel & Add button
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: AppTypography.fontInter,
                  fontSize: isMobile ? 10.5 : 11.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFCCCCCC),
                ),
              ),
              SizedBox(width: isMobile ? 10.0 : 12.0),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 11.0 : 14.0,
                  vertical: isMobile ? 4.0 : 5.0,
                ),
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: buttonShadow,
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  'Add',
                  style: TextStyle(
                    fontFamily: AppTypography.fontInter,
                    fontSize: isMobile ? 10.5 : 11.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTerminalWindow(_HeroDemoState state) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadii.rounded10,
        border: Border.all(color: AppColors.borderMedium),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowHeavy,
            blurRadius: 28,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Titlebar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              border: Border(bottom: BorderSide(color: AppColors.borderLight)),
            ),
            child: Row(
              children: [
                _trafficDot(AppColors.accentRed),
                const SizedBox(width: 5),
                _trafficDot(AppColors.accentAmber),
                const SizedBox(width: 5),
                _trafficDot(AppColors.accentGreen),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Feedback for your agent',
                    style: TextStyle(
                      fontFamily: AppTypography.fontInter,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Streamed Terminal Body
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              color: Colors.white,
              child: SingleChildScrollView(
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontFamily: AppTypography.fontInter,
                      fontSize: 10.5,
                      height: 1.5,
                      color: AppColors.textPrimary,
                    ),
                    children: [
                      TextSpan(text: state.terminalText),
                      const TextSpan(
                        text: ' █',
                        style: TextStyle(color: AppColors.accentBlue),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _trafficDot(Color color) {
    return Container(
      width: AppDimensions.d8,
      height: AppDimensions.d8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

/// Downward pointing caret painter for tooltips.
class _CaretPainter extends CustomPainter {
  const _CaretPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Specialized animated cursor widget for pointer and crosshair modes.
class _DemoCursor extends StatelessWidget {
  const _DemoCursor({required this.type});

  final DemoCursorType type;

  @override
  Widget build(BuildContext context) {
    if (type == DemoCursorType.crosshair) {
      return SizedBox(
        width: 18,
        height: 18,
        child: CustomPaint(painter: _CrosshairCursorPainter()),
      );
    }
    return SizedBox(
      width: 20,
      height: 20,
      child: CustomPaint(painter: _PointerCursorPainter()),
    );
  }
}

class _PointerCursorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final shadowPaint = Paint()
      ..color = const Color(0x33000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
    final fillPaint = Paint()..color = Colors.black;
    final strokePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeJoin = StrokeJoin.miter;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, 16)
      ..lineTo(4.2, 12.2)
      ..lineTo(7.2, 18.2)
      ..lineTo(9.5, 17.1)
      ..lineTo(6.6, 11.2)
      ..lineTo(11.5, 11.2)
      ..close();

    canvas.drawPath(path.shift(const Offset(1, 1.5)), shadowPaint);
    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CrosshairCursorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xCC000000)
      ..strokeWidth = 1.2;
    final cx = size.width / 2;
    final cy = size.height / 2;
    canvas.drawLine(Offset(cx, 0), Offset(cx, cy - 3), paint);
    canvas.drawLine(Offset(cx, cy + 3), Offset(cx, size.height), paint);
    canvas.drawLine(Offset(0, cy), Offset(cx - 3, cy), paint);
    canvas.drawLine(Offset(cx + 3, cy), Offset(size.width, cy), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
