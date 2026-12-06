import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import 'browser_window_frame.dart';
import 'segmented_tab_bar.dart';

enum DemoCursorKind { pointer, crosshair, textBeam }

class _DemoTabSpec {
  const _DemoTabSpec({
    required this.label,
    required this.url,
    required this.caption,
  });

  final String label;
  final String url;
  final String caption;
}

const List<_DemoTabSpec> _demoTabs = [
  _DemoTabSpec(
    label: AppStrings.demoModesTextLabel,
    url: AppStrings.demoModesTextUrl,
    caption: AppStrings.demoModesTextCaption,
  ),
  _DemoTabSpec(
    label: AppStrings.demoModesElementsLabel,
    url: AppStrings.demoModesElementsUrl,
    caption: AppStrings.demoModesElementsCaption,
  ),
  _DemoTabSpec(
    label: AppStrings.demoModesMultiLabel,
    url: AppStrings.demoModesMultiUrl,
    caption: AppStrings.demoModesMultiCaption,
  ),
  _DemoTabSpec(
    label: AppStrings.demoModesAreaLabel,
    url: AppStrings.demoModesAreaUrl,
    caption: AppStrings.demoModesAreaCaption,
  ),
  _DemoTabSpec(
    label: AppStrings.demoModesAnimLabel,
    url: AppStrings.demoModesAnimUrl,
    caption: AppStrings.demoModesAnimCaption,
  ),
];

/// Animated multi-tab feature demonstration using the Overview page
/// [BrowserWindowFrame] and trackless pill tabs.
class AnnotationModesDemo extends StatefulWidget {
  const AnnotationModesDemo({super.key});

  @override
  State<AnnotationModesDemo> createState() => _AnnotationModesDemoState();
}

class _AnnotationModesDemoState extends State<AnnotationModesDemo> {
  final ValueNotifier<int> _tabNotifier = ValueNotifier<int>(0);

  @override
  void dispose() {
    _tabNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _tabNotifier,
      builder: (context, activeTab, _) {
        final spec = _demoTabs[activeTab];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Rounded Segmented Pill Tab Bar ──
            SegmentedTabBar(
              tabs: [for (final t in _demoTabs) t.label],
              selectedIndex: activeTab,
              onSelected: (idx) => _tabNotifier.value = idx,
            ),
            AppDimensions.h14,

            // ── Full-Width Overview-style Browser Window Mockup ──
            SelectionContainer.disabled(
              child: BrowserWindowFrame(
                url: spec.url,
                margin: AppInsets.none,
                bodyPadding: AppInsets.none,
                child: _AnimatedBrowserStage(
                  key: ValueKey<int>(activeTab),
                  tabIndex: activeTab,
                ),
              ),
            ),
            AppDimensions.h12,

            // ── Caption ──
            Text(
              spec.caption,
              style: AppTypography.bodySmallTertiary.copyWith(height: 1.5),
            ),
          ],
        );
      },
    );
  }
}

class _AnimFrame {
  const _AnimFrame({
    this.cursor = const Offset(320, 145),
    this.cursorKind = DemoCursorKind.crosshair,
    this.instantMove = false,
    this.selectionRect,
    this.highlightRect,
    this.dragRect,
    this.greenTheme = false,
    this.selectedItems = const {},
    this.showMarker = false,
    this.markerPos = Offset.zero,
    this.showPopup = false,
    this.popupHeader = '',
    this.typedText = '',
    this.isPaused = false,
  });

  final Offset cursor;
  final DemoCursorKind cursorKind;
  final bool instantMove;
  final Rect? selectionRect;
  final Rect? highlightRect;
  final Rect? dragRect;
  final bool greenTheme;
  final Set<int> selectedItems;
  final bool showMarker;
  final Offset markerPos;
  final bool showPopup;
  final String popupHeader;
  final String typedText;
  final bool isPaused;

  _AnimFrame copyWith({
    Offset? cursor,
    DemoCursorKind? cursorKind,
    bool? instantMove,
    Rect? selectionRect,
    bool clearSelection = false,
    Rect? highlightRect,
    bool clearHighlight = false,
    Rect? dragRect,
    bool clearDrag = false,
    bool? greenTheme,
    Set<int>? selectedItems,
    bool? showMarker,
    Offset? markerPos,
    bool? showPopup,
    String? popupHeader,
    String? typedText,
    bool? isPaused,
  }) {
    return _AnimFrame(
      cursor: cursor ?? this.cursor,
      cursorKind: cursorKind ?? this.cursorKind,
      instantMove: instantMove ?? this.instantMove,
      selectionRect:
          clearSelection ? null : (selectionRect ?? this.selectionRect),
      highlightRect:
          clearHighlight ? null : (highlightRect ?? this.highlightRect),
      dragRect: clearDrag ? null : (dragRect ?? this.dragRect),
      greenTheme: greenTheme ?? this.greenTheme,
      selectedItems: selectedItems ?? this.selectedItems,
      showMarker: showMarker ?? this.showMarker,
      markerPos: markerPos ?? this.markerPos,
      showPopup: showPopup ?? this.showPopup,
      popupHeader: popupHeader ?? this.popupHeader,
      typedText: typedText ?? this.typedText,
      isPaused: isPaused ?? this.isPaused,
    );
  }
}

class _AnimatedBrowserStage extends StatefulWidget {
  const _AnimatedBrowserStage({
    super.key,
    required this.tabIndex,
  });

  final int tabIndex;

  @override
  State<_AnimatedBrowserStage> createState() => _AnimatedBrowserStageState();
}

class _AnimatedBrowserStageState extends State<_AnimatedBrowserStage>
    with SingleTickerProviderStateMixin {
  static const double _designWidth = 590.0;
  static const double _stageHeight = 240.0;

  final GlobalKey _stageKey = GlobalKey();
  final GlobalKey _simplKey = GlobalKey();
  final GlobalKey _upgradeBtnKey = GlobalKey();
  final GlobalKey _areaBoxKey = GlobalKey();
  final GlobalKey _skeletonCardKey = GlobalKey();
  final GlobalKey _pauseBtnKey = GlobalKey();

  final ValueNotifier<_AnimFrame> _frameNotifier =
      ValueNotifier<_AnimFrame>(const _AnimFrame());

  late final AnimationController _pulseController;
  int _runToken = 0;

  Rect? _measureKey(GlobalKey key) {
    final stageBox =
        _stageKey.currentContext?.findRenderObject() as RenderBox?;
    final targetBox = key.currentContext?.findRenderObject() as RenderBox?;
    if (stageBox == null ||
        targetBox == null ||
        !stageBox.hasSize ||
        !targetBox.hasSize) {
      return null;
    }
    final topLeft = targetBox.localToGlobal(Offset.zero, ancestor: stageBox);
    return topLeft & targetBox.size;
  }

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
    _startLoop();
  }

  @override
  void dispose() {
    _runToken++;
    _pulseController.dispose();
    _frameNotifier.dispose();
    super.dispose();
  }

  Future<bool> _pause(int ms, int token) async {
    await Future<void>.delayed(Duration(milliseconds: ms));
    return mounted && token == _runToken;
  }

  Future<bool> _typeText(
    String target,
    int token,
    _AnimFrame Function(String text) update,
  ) async {
    for (int i = 0; i <= target.length; i++) {
      if (!mounted || token != _runToken) return false;
      _frameNotifier.value = update(target.substring(0, i));
      await Future<void>.delayed(const Duration(milliseconds: 30));
    }
    return mounted && token == _runToken;
  }

  Future<void> _startLoop() async {
    final int token = ++_runToken;
    while (mounted && token == _runToken) {
      if (widget.tabIndex == 4 && !_pulseController.isAnimating) {
        _pulseController.repeat(reverse: true);
      }
      switch (widget.tabIndex) {
        case 0:
          await _runTextDemo(token);
          break;
        case 1:
          await _runElementsDemo(token);
          break;
        case 2:
          await _runMultiSelectDemo(token);
          break;
        case 3:
          await _runAreaDemo(token);
          break;
        case 4:
          await _runAnimationDemo(token);
          break;
      }
      if (!await _pause(350, token)) return;
    }
  }

  Future<void> _runTextDemo(int token) async {
    _frameNotifier.value = const _AnimFrame(
      cursor: Offset(320, 145),
      cursorKind: DemoCursorKind.crosshair,
    );
    if (!await _pause(500, token)) return;

    final wordRect =
        _measureKey(_simplKey) ?? const Rect.fromLTWH(185, 62, 36, 18);

    _frameNotifier.value = _frameNotifier.value.copyWith(
      cursor: Offset(wordRect.left, wordRect.center.dy),
    );
    if (!await _pause(260, token)) return;
    _frameNotifier.value = _frameNotifier.value.copyWith(
      cursorKind: DemoCursorKind.textBeam,
    );
    if (!await _pause(220, token)) return;

    const int steps = 12;
    for (int i = 1; i <= steps; i++) {
      final w = wordRect.width * (i / steps);
      _frameNotifier.value = _frameNotifier.value.copyWith(
        instantMove: true,
        cursor: Offset(wordRect.left + w, wordRect.center.dy),
        selectionRect: Rect.fromLTWH(
          wordRect.left - 2,
          wordRect.top + 1,
          w + 4,
          wordRect.height - 2,
        ),
      );
      if (!await _pause(22, token)) return;
    }

    _frameNotifier.value = _frameNotifier.value.copyWith(instantMove: false);
    if (!await _pause(220, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: true,
      popupHeader: AppStrings.demoModesTextPopupHeader,
      typedText: '',
    );
    if (!await _pause(260, token)) return;

    if (!await _typeText(
      AppStrings.demoModesTextTyped,
      token,
      (t) => _frameNotifier.value.copyWith(typedText: t),
    )) {
      return;
    }
    if (!await _pause(360, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: false,
      showMarker: true,
      markerPos: Offset(wordRect.right, wordRect.top + 4),
    );
    if (!await _pause(2200, token)) return;
  }

  Future<void> _runElementsDemo(int token) async {
    _frameNotifier.value = const _AnimFrame(
      cursor: Offset(350, 60),
      cursorKind: DemoCursorKind.crosshair,
    );
    if (!await _pause(500, token)) return;

    final btnRect =
        _measureKey(_upgradeBtnKey) ?? const Rect.fromLTWH(24, 146, 232, 28);

    _frameNotifier.value = _frameNotifier.value.copyWith(
      cursor: btnRect.center,
    );
    if (!await _pause(420, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      highlightRect: btnRect.inflate(3),
    );
    if (!await _pause(300, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: true,
      popupHeader: AppStrings.demoModesElementsPopupHeader,
      typedText: '',
    );
    if (!await _pause(260, token)) return;

    if (!await _typeText(
      AppStrings.demoModesElementsTyped,
      token,
      (t) => _frameNotifier.value.copyWith(typedText: t),
    )) {
      return;
    }
    if (!await _pause(380, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: false,
      showMarker: true,
      markerPos: Offset(btnRect.right - 12, btnRect.top + 6),
    );
    if (!await _pause(2300, token)) return;
  }

  Future<void> _runMultiSelectDemo(int token) async {
    const start = Offset(22, 146);
    const end = Offset(214, 52);

    _frameNotifier.value = const _AnimFrame(
      cursor: Offset(380, 150),
      cursorKind: DemoCursorKind.crosshair,
      greenTheme: true,
    );
    if (!await _pause(500, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(cursor: start);
    if (!await _pause(400, token)) return;

    const int steps = 18;
    for (int i = 1; i <= steps; i++) {
      final t = i / steps;
      final cx = start.dx + (end.dx - start.dx) * t;
      final cy = start.dy + (end.dy - start.dy) * t;
      final items = <int>{
        if (t > 0.25) 2,
        if (t > 0.50) 1,
        if (t > 0.72) 0,
      };
      _frameNotifier.value = _frameNotifier.value.copyWith(
        instantMove: true,
        cursor: Offset(cx, cy),
        dragRect: Rect.fromPoints(start, Offset(cx, cy)),
        selectedItems: items,
      );
      if (!await _pause(24, token)) return;
    }

    _frameNotifier.value = _frameNotifier.value.copyWith(
      instantMove: false,
      clearDrag: true,
    );
    if (!await _pause(200, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: true,
      popupHeader: AppStrings.demoModesMultiPopupHeader,
      typedText: '',
    );
    if (!await _pause(260, token)) return;

    if (!await _typeText(
      AppStrings.demoModesMultiTyped,
      token,
      (t) => _frameNotifier.value.copyWith(typedText: t),
    )) {
      return;
    }
    if (!await _pause(380, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: false,
      showMarker: true,
      markerPos: const Offset(212, 54),
    );
    if (!await _pause(2300, token)) return;
  }

  Future<void> _runAreaDemo(int token) async {
    _frameNotifier.value = const _AnimFrame(
      cursor: Offset(380, 145),
      cursorKind: DemoCursorKind.crosshair,
      greenTheme: true,
    );
    if (!await _pause(500, token)) return;

    final areaBox =
        _measureKey(_areaBoxKey) ?? const Rect.fromLTWH(28, 114, 290, 42);
    final start = areaBox.topLeft;
    final end = areaBox.bottomRight;

    _frameNotifier.value = _frameNotifier.value.copyWith(cursor: start);
    if (!await _pause(380, token)) return;

    const int steps = 16;
    for (int i = 1; i <= steps; i++) {
      final t = i / steps;
      final cx = start.dx + (end.dx - start.dx) * t;
      final cy = start.dy + (end.dy - start.dy) * t;
      _frameNotifier.value = _frameNotifier.value.copyWith(
        instantMove: true,
        cursor: Offset(cx, cy),
        dragRect: Rect.fromPoints(start, Offset(cx, cy)),
      );
      if (!await _pause(24, token)) return;
    }

    _frameNotifier.value = _frameNotifier.value.copyWith(
      instantMove: false,
      clearDrag: true,
      highlightRect: areaBox,
    );
    if (!await _pause(180, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: true,
      popupHeader: AppStrings.demoModesAreaPopupHeader,
      typedText: '',
    );
    if (!await _pause(260, token)) return;

    if (!await _typeText(
      AppStrings.demoModesAreaTyped,
      token,
      (t) => _frameNotifier.value.copyWith(typedText: t),
    )) {
      return;
    }
    if (!await _pause(380, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: false,
      showMarker: true,
      markerPos: Offset(areaBox.right, areaBox.bottom - 12),
    );
    if (!await _pause(2300, token)) return;
  }

  Future<void> _runAnimationDemo(int token) async {
    _frameNotifier.value = const _AnimFrame(
      cursor: Offset(250, 100),
      cursorKind: DemoCursorKind.crosshair,
      isPaused: false,
    );
    if (!await _pause(750, token)) return;

    final pauseBtnCenter =
        _measureKey(_pauseBtnKey)?.center ?? const Offset(326, 173);
    final cardRect =
        _measureKey(_skeletonCardKey) ?? const Rect.fromLTWH(24, 24, 276, 56);

    _frameNotifier.value = _frameNotifier.value.copyWith(
      cursorKind: DemoCursorKind.pointer,
      cursor: pauseBtnCenter,
    );
    if (!await _pause(450, token)) return;

    _pulseController.stop();
    _frameNotifier.value = _frameNotifier.value.copyWith(isPaused: true);
    if (!await _pause(420, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      cursorKind: DemoCursorKind.crosshair,
      cursor: cardRect.center,
    );
    if (!await _pause(420, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      highlightRect: cardRect.inflate(3),
    );
    if (!await _pause(240, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: true,
      popupHeader: AppStrings.demoModesAnimPopupHeader,
      typedText: '',
    );
    if (!await _pause(260, token)) return;

    if (!await _typeText(
      AppStrings.demoModesAnimTyped,
      token,
      (t) => _frameNotifier.value.copyWith(typedText: t),
    )) {
      return;
    }
    if (!await _pause(380, token)) return;

    _frameNotifier.value = _frameNotifier.value.copyWith(
      showPopup: false,
      showMarker: true,
      markerPos: Offset(cardRect.right - 10, cardRect.center.dy),
    );
    if (!await _pause(2300, token)) return;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return FittedBox(
          fit: BoxFit.contain,
          alignment: Alignment.topLeft,
          child: SizedBox(
            key: _stageKey,
            width: _designWidth,
            height: _stageHeight,
            child: ValueListenableBuilder<_AnimFrame>(
              valueListenable: _frameNotifier,
              builder: (context, frame, _) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: _buildStageContent(frame),
                    ),

                    if (frame.selectionRect != null)
                      Positioned.fromRect(
                        rect: frame.selectionRect!,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.accentBlue.withValues(alpha: 0.22),
                            borderRadius: AppRadii.rounded2,
                          ),
                        ),
                      ),

                    if (frame.highlightRect != null)
                      Positioned.fromRect(
                        rect: frame.highlightRect!,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          decoration: BoxDecoration(
                            color: (frame.greenTheme
                                    ? AppColors.accentGreen
                                    : AppColors.accentBlue)
                                .withValues(alpha: 0.08),
                            borderRadius: AppRadii.rounded6,
                            border: Border.all(
                              color: frame.greenTheme
                                  ? AppColors.accentGreen
                                  : AppColors.accentBlue,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                    if (frame.dragRect != null)
                      Positioned.fromRect(
                        rect: frame.dragRect!,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.accentGreen.withValues(alpha: 0.12),
                            borderRadius: AppRadii.rounded4,
                            border: Border.all(
                              color: AppColors.accentGreen,
                              width: 1.2,
                            ),
                          ),
                        ),
                      ),

                    if (frame.showMarker)
                      Positioned(
                        left: frame.markerPos.dx - 10.0,
                        top: frame.markerPos.dy - 10.0,
                        child: _DemoPinMarker(green: frame.greenTheme),
                      ),

                    if (frame.showPopup)
                      Positioned(
                        left: 190.0,
                        top: 86.0,
                        child: _DemoAnnotationPopup(
                          header: frame.popupHeader,
                          typedText: frame.typedText,
                          greenButton: frame.greenTheme,
                        ),
                      ),

                    Positioned(
                      right: 14.0,
                      bottom: 12.0,
                      child: _DemoPillToolbar(
                        pauseKey: _pauseBtnKey,
                        hasMarker: frame.showMarker,
                        isPaused: frame.isPaused,
                      ),
                    ),

                    AnimatedPositioned(
                      duration: frame.instantMove
                          ? Duration.zero
                          : const Duration(milliseconds: 340),
                      curve: Curves.easeOutCubic,
                      left: frame.cursor.dx - 7.0,
                      top: frame.cursor.dy - 7.0,
                      child: _DemoCursorWidget(kind: frame.cursorKind),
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

  Widget _buildStageContent(_AnimFrame frame) {
    switch (widget.tabIndex) {
      case 0:
        return Padding(
          padding: AppInsets.demoStageWide,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  style: AppTypography.demoMiniSans.copyWith(
                    fontStyle: FontStyle.italic,
                    fontSize: 12.0,
                    height: 1.55,
                    color: AppColors.slateCard,
                  ),
                  children: [
                    const TextSpan(
                      text: AppStrings.demoModesTextQuotePrefix,
                    ),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: SizedBox(
                        key: _simplKey,
                        child: Text(
                          AppStrings.demoModesTextTypoWord,
                          style: AppTypography.demoMiniSans.copyWith(
                            fontStyle: FontStyle.italic,
                            fontSize: 12.0,
                            height: 1.55,
                            color: AppColors.slateCard,
                          ),
                        ),
                      ),
                    ),
                    const TextSpan(
                      text: AppStrings.demoModesTextQuoteSuffix,
                    ),
                  ],
                ),
              ),
              AppDimensions.h10,
              Text(
                AppStrings.demoModesTextQuoteAuthor,
                style: AppTypography.demoMiniSans.copyWith(
                  fontSize: 11.0,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        );

      case 1:
        return Padding(
          padding: AppInsets.demoStageDesktop,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 196.0,
                padding: AppInsets.all10,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: AppRadii.rounded8,
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _FauxBar(width: 50.0, height: 7.0, strong: true),
                        _FauxBar(width: 32.0, height: 7.0),
                      ],
                    ),
                    AppDimensions.h8,
                    Container(
                      height: 4.0,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: AppRadii.rounded4,
                      ),
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 108.0,
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: AppColors.accentBlue,
                          borderRadius: AppRadii.rounded4,
                        ),
                      ),
                    ),
                    AppDimensions.h10,
                    const _FauxBar(width: 112.0, height: 6.0),
                    AppDimensions.h6,
                    const _FauxBar(width: 88.0, height: 6.0),
                    AppDimensions.h6,
                    const _FauxBar(width: 100.0, height: 6.0),
                  ],
                ),
              ),
              AppDimensions.h10,
              Container(
                key: _upgradeBtnKey,
                width: 196.0,
                height: 24.0,
                decoration: BoxDecoration(
                  color: AppColors.surfaceMuted,
                  borderRadius: AppRadii.rounded6,
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                alignment: Alignment.center,
                child: Text(
                  AppStrings.demoModesElementsButton,
                  style: AppTypography.demoMiniSans.copyWith(
                    fontSize: 10.0,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        );

      case 2:
        return Padding(
          padding: AppInsets.demoStageCompact,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _FauxBar(width: 82.0, height: 8.0, strong: true),
              AppDimensions.h12,
              ...[0, 1, 2].map((idx) {
                final selected = frame.selectedItems.contains(idx);
                return Container(
                  width: 184.0,
                  margin: AppInsets.b7,
                  padding: AppInsets.h8v5,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.accentGreenSubtle
                        : AppColors.cardBackground,
                    borderRadius: AppRadii.rounded6,
                    border: Border.all(
                      color: selected
                          ? AppColors.accentGreen
                          : AppColors.borderSubtle,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 9.0,
                        height: 9.0,
                        decoration: BoxDecoration(
                          borderRadius: AppRadii.rounded2,
                          border: Border.all(
                            color: selected
                                ? AppColors.accentGreenDark
                                : AppColors.borderMedium,
                          ),
                        ),
                      ),
                      AppDimensions.w7,
                      Text(
                        AppStrings.demoModesMultiTasks[idx],
                        style: AppTypography.demoMiniSans.copyWith(
                          fontSize: 10.0,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );

      case 3:
        return Padding(
          padding: AppInsets.demoStageCompact,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 290.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 13.0,
                          height: 13.0,
                          decoration: BoxDecoration(
                            color: AppColors.slateDark,
                            borderRadius: AppRadii.rounded4,
                          ),
                        ),
                        AppDimensions.w7,
                        const _FauxBar(width: 68.0, height: 7.0, strong: true),
                      ],
                    ),
                    const _FauxBar(width: 44.0, height: 15.0),
                  ],
                ),
              ),
              AppDimensions.h12,
              SizedBox(
                width: 290.0,
                child: Row(
                  children: List.generate(3, (i) {
                    return Expanded(
                      child: Container(
                        margin: i < 2 ? AppInsets.r8 : AppInsets.none,
                        padding: AppInsets.all8,
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: AppRadii.rounded6,
                          border: Border.all(color: AppColors.borderSubtle),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            _FauxBar(width: 32.0, height: 5.0),
                            AppDimensions.h5,
                            _FauxBar(width: 44.0, height: 8.0, strong: true),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              AppDimensions.h10,
              Container(
                key: _areaBoxKey,
                width: 290.0,
                height: 42.0,
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: AppRadii.rounded6,
                  border: Border.all(color: AppColors.borderSubtle),
                ),
              ),
            ],
          ),
        );

      case 4:
      default:
        return AnimatedBuilder(
          animation: _pulseController,
          builder: (context, _) {
            final double opacity =
                frame.isPaused ? 0.65 : (0.35 + 0.55 * _pulseController.value);
            return Padding(
              padding: AppInsets.demoStagePulse,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SkeletonCard(key: _skeletonCardKey, opacity: opacity),
                  AppDimensions.h10,
                  const _SkeletonCard(opacity: 0.55),
                ],
              ),
            );
          },
        );
    }
  }
}

class _FauxBar extends StatelessWidget {
  const _FauxBar({
    required this.width,
    required this.height,
    this.strong = false,
  });

  final double width;
  final double height;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: strong ? AppColors.borderMedium : AppColors.surfaceMuted,
        borderRadius: AppRadii.rounded4,
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({super.key, required this.opacity});

  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220.0,
      height: 46.0,
      padding: AppInsets.all10,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadii.rounded8,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Opacity(
            opacity: opacity,
            child: Container(
              width: 24.0,
              height: 24.0,
              decoration: const BoxDecoration(
                color: AppColors.borderSubtle,
                shape: BoxShape.circle,
              ),
            ),
          ),
          AppDimensions.w9,
          Expanded(
            child: Opacity(
              opacity: opacity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 7.0,
                    width: 118.0,
                    decoration: BoxDecoration(
                      color: AppColors.borderSubtle,
                      borderRadius: AppRadii.rounded4,
                    ),
                  ),
                  AppDimensions.h6,
                  Container(
                    height: 7.0,
                    width: 74.0,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceMuted,
                      borderRadius: AppRadii.rounded4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoPinMarker extends StatelessWidget {
  const _DemoPinMarker({required this.green});

  final bool green;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20.0,
      height: 20.0,
      decoration: BoxDecoration(
        color: green ? AppColors.accentGreen : AppColors.accentBlue,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        AppStrings.demoPinOne,
        style: AppTypography.demoMiniSans.copyWith(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: AppColors.textWhite,
        ),
      ),
    );
  }
}

class _DemoAnnotationPopup extends StatelessWidget {
  const _DemoAnnotationPopup({
    required this.header,
    required this.typedText,
    required this.greenButton,
  });

  final String header;
  final String typedText;
  final bool greenButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 196.0,
      padding: AppInsets.all9,
      decoration: BoxDecoration(
        color: AppColors.demoDarkZinc,
        borderRadius: AppRadii.rounded9,
        boxShadow: const [
          BoxShadow(
            color: AppColors.black20Slate,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            header,
            style: AppTypography.demoMiniSans.copyWith(
              fontSize: 10.0,
              color: AppColors.demoGray300,
            ),
          ),
          AppDimensions.h5,
          Container(
            width: double.infinity,
            padding: AppInsets.h7v3,
            decoration: BoxDecoration(
              color: AppColors.demoDarkControl,
              borderRadius: AppRadii.rounded5,
            ),
            child: Text(
              '$typedText|',
              style: AppTypography.demoMiniSans.copyWith(
                fontSize: 11.0,
                color: AppColors.white,
              ),
            ),
          ),
          AppDimensions.h7,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                AppStrings.demoPopupCancel,
                style: AppTypography.demoMiniSans.copyWith(
                  fontSize: 10.0,
                  color: AppColors.demoGray300,
                ),
              ),
              AppDimensions.w8,
              Container(
                padding: AppInsets.demoPopupAdd,
                decoration: BoxDecoration(
                  color: greenButton
                      ? AppColors.accentGreen
                      : AppColors.accentBlue,
                  borderRadius: AppRadii.rounded11,
                ),
                child: Text(
                  AppStrings.demoPopupAdd,
                  style: AppTypography.demoMiniSans.copyWith(
                    fontSize: 10.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DemoPillToolbar extends StatelessWidget {
  const _DemoPillToolbar({
    required this.pauseKey,
    required this.hasMarker,
    required this.isPaused,
  });

  final GlobalKey pauseKey;
  final bool hasMarker;
  final bool isPaused;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30.0,
      padding: AppInsets.h9,
      decoration: BoxDecoration(
        color: AppColors.demoDarkZinc,
        borderRadius: AppRadii.roundedFull,
        boxShadow: const [
          BoxShadow(
            color: AppColors.black20Slate,
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            key: pauseKey,
            width: 22.0,
            height: 22.0,
            decoration: isPaused
                ? BoxDecoration(
                    color: AppColors.accentBlue.withValues(alpha: 0.25),
                    shape: BoxShape.circle,
                  )
                : null,
            alignment: Alignment.center,
            child: isPaused
                ? AgentationIcons.play(size: 13.5, color: AppColors.accentBlue)
                : AgentationIcons.pause(size: 13.5, color: AppColors.white),
          ),
          AppDimensions.w7,
          Opacity(
            opacity: hasMarker ? 1.0 : 0.35,
            child: AgentationIcons.eye(size: 13.5, color: AppColors.white),
          ),
          AppDimensions.w8,
          Opacity(
            opacity: hasMarker ? 1.0 : 0.35,
            child: AgentationIcons.copy(size: 13.5, color: AppColors.white),
          ),
          AppDimensions.w8,
          Opacity(
            opacity: hasMarker ? 1.0 : 0.35,
            child: AgentationIcons.trash(size: 13.5, color: AppColors.white),
          ),
          AppDimensions.w8,
          AgentationIcons.gear(size: 13.5, color: AppColors.white),
          AppDimensions.w7,
          Container(
            width: 1.0,
            height: 14.0,
            color: AppColors.demoDarkHover,
          ),
          AppDimensions.w7,
          AgentationIcons.close(size: 13.5, color: AppColors.white),
        ],
      ),
    );
  }
}

class _DemoCursorWidget extends StatelessWidget {
  const _DemoCursorWidget({required this.kind});

  final DemoCursorKind kind;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(16, 16),
      painter: _DemoCursorPainter(kind),
    );
  }
}

class _DemoCursorPainter extends CustomPainter {
  const _DemoCursorPainter(this.kind);

  final DemoCursorKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    switch (kind) {
      case DemoCursorKind.crosshair:
        final paint = Paint()
          ..color = AppColors.black
          ..strokeWidth = 1.2
          ..strokeCap = StrokeCap.round;
        final c = size.center(Offset.zero);
        canvas.drawLine(Offset(c.dx, 0), Offset(c.dx, size.height), paint);
        canvas.drawLine(Offset(0, c.dy), Offset(size.width, c.dy), paint);
        break;
      case DemoCursorKind.textBeam:
        final paint = Paint()
          ..color = AppColors.black
          ..strokeWidth = 1.2
          ..strokeCap = StrokeCap.round;
        final cx = size.width / 2;
        canvas.drawLine(Offset(cx, 1), Offset(cx, size.height - 1), paint);
        canvas.drawLine(Offset(cx - 3, 1), Offset(cx + 3, 1), paint);
        canvas.drawLine(
          Offset(cx - 3, size.height - 1),
          Offset(cx + 3, size.height - 1),
          paint,
        );
        break;
      case DemoCursorKind.pointer:
        final path = Path()
          ..moveTo(3, 2)
          ..lineTo(3, 14)
          ..lineTo(6.5, 10.8)
          ..lineTo(8.8, 15.2)
          ..lineTo(10.5, 14.3)
          ..lineTo(8.2, 10.0)
          ..lineTo(12.2, 10.0)
          ..close();
        canvas.drawPath(
          path,
          Paint()
            ..color = AppColors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0,
        );
        canvas.drawPath(path, Paint()..color = AppColors.black);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _DemoCursorPainter oldDelegate) =>
      oldDelegate.kind != kind;
}
