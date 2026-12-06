import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

class _SettingsDemoStateModel {
  const _SettingsDemoStateModel({
    this.isDarkMode = true,
    this.detailIndex = 1,
    this.hideUntilRestart = false,
    this.selectedColorIndex = 1,
    this.clearAfterCopy = false,
    this.blockInteractions = false,
    this.cursorOffset = const Offset(360.0, 120.0),
    this.isClicking = false,
    this.caption = 'Choose how much detail to include in your output.',
  });

  final bool isDarkMode;
  final int detailIndex; // 0: Compact, 1: Standard, 2: Detailed, 3: Forensic
  final bool hideUntilRestart;
  final int selectedColorIndex; // index in MarkerColor.values (1=Blue, 3=Emerald)
  final bool clearAfterCopy;
  final bool blockInteractions;
  final Offset cursorOffset;
  final bool isClicking;
  final String caption;

  _SettingsDemoStateModel copyWith({
    bool? isDarkMode,
    int? detailIndex,
    bool? hideUntilRestart,
    int? selectedColorIndex,
    bool? clearAfterCopy,
    bool? blockInteractions,
    Offset? cursorOffset,
    bool? isClicking,
    String? caption,
  }) {
    return _SettingsDemoStateModel(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      detailIndex: detailIndex ?? this.detailIndex,
      hideUntilRestart: hideUntilRestart ?? this.hideUntilRestart,
      selectedColorIndex: selectedColorIndex ?? this.selectedColorIndex,
      clearAfterCopy: clearAfterCopy ?? this.clearAfterCopy,
      blockInteractions: blockInteractions ?? this.blockInteractions,
      cursorOffset: cursorOffset ?? this.cursorOffset,
      isClicking: isClicking ?? this.isClicking,
      caption: caption ?? this.caption,
    );
  }
}

/// Interactive animated showcase of Flutter Agentation's [SettingsPanel],
/// matching the real preferences supported by [ToolbarSettings] and [MarkerColor].
class SettingsDemo extends StatefulWidget {
  const SettingsDemo({super.key});

  @override
  State<SettingsDemo> createState() => _SettingsDemoState();
}

class _SettingsDemoState extends State<SettingsDemo> {
  static const List<String> _detailLabels = [
    'Compact',
    'Standard',
    'Detailed',
    'Forensic',
  ];

  final GlobalKey _stageKey = GlobalKey();
  final GlobalKey _cycleBtnKey = GlobalKey();
  final GlobalKey _hideToggleKey = GlobalKey();
  final GlobalKey _emeraldSwatchKey = GlobalKey();
  final GlobalKey _clearCheckboxKey = GlobalKey();
  final GlobalKey _blockCheckboxKey = GlobalKey();
  final GlobalKey _themeToggleKey = GlobalKey();

  final ValueNotifier<_SettingsDemoStateModel> _stateNotifier =
      ValueNotifier<_SettingsDemoStateModel>(const _SettingsDemoStateModel());

  int _loopToken = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _runAnimationLoop();
    });
  }

  @override
  void dispose() {
    _loopToken++;
    _stateNotifier.dispose();
    super.dispose();
  }

  Offset? _measureCenter(GlobalKey key) {
    final stageRo = _stageKey.currentContext?.findRenderObject() as RenderBox?;
    final targetRo = key.currentContext?.findRenderObject() as RenderBox?;
    if (stageRo == null ||
        targetRo == null ||
        !stageRo.hasSize ||
        !targetRo.hasSize) {
      return null;
    }
    final Offset globalCenter =
        targetRo.localToGlobal(targetRo.size.center(Offset.zero));
    return stageRo.globalToLocal(globalCenter);
  }

  Future<void> _delay(int ms, int token) async {
    await Future<void>.delayed(Duration(milliseconds: ms));
    if (!mounted || token != _loopToken) {
      throw const _SettingsDemoCancelled();
    }
  }

  Future<void> _click(int token) async {
    _stateNotifier.value = _stateNotifier.value.copyWith(isClicking: true);
    await _delay(120, token);
    _stateNotifier.value = _stateNotifier.value.copyWith(isClicking: false);
  }

  void _moveToKey(GlobalKey key) {
    final Offset? pos = _measureCenter(key);
    if (pos != null) {
      _stateNotifier.value = _stateNotifier.value.copyWith(cursorOffset: pos);
    }
  }

  Future<void> _runAnimationLoop() async {
    final int token = ++_loopToken;
    try {
      while (mounted && token == _loopToken) {
        final Offset initialPos =
            _measureCenter(_cycleBtnKey) ?? const Offset(340.0, 96.0);
        _stateNotifier.value = _SettingsDemoStateModel(
          cursorOffset: initialPos,
          caption: 'Choose how much detail to include in your output.',
        );

        await _delay(1300, token);

        // 1. Cycle Output Detail: Standard -> Detailed
        _moveToKey(_cycleBtnKey);
        await _click(token);
        _stateNotifier.value = _stateNotifier.value.copyWith(detailIndex: 2);
        await _delay(2000, token);

        // 2. Toggle Hide Until Restart briefly
        _stateNotifier.value = _stateNotifier.value.copyWith(
          caption: 'Hide the floating toolbar until the next app restart.',
        );
        _moveToKey(_hideToggleKey);
        await _delay(900, token);
        await _click(token);
        _stateNotifier.value =
            _stateNotifier.value.copyWith(hideUntilRestart: true);
        await _delay(1500, token);
        await _click(token);
        _stateNotifier.value =
            _stateNotifier.value.copyWith(hideUntilRestart: false);
        await _delay(700, token);

        // 3. Pick Emerald marker color
        _stateNotifier.value = _stateNotifier.value.copyWith(
          caption: 'Pick a marker color that stands out against your design.',
        );
        _moveToKey(_emeraldSwatchKey);
        await _delay(950, token);
        await _click(token);
        _stateNotifier.value =
            _stateNotifier.value.copyWith(selectedColorIndex: 3);
        await _delay(2100, token);

        // 4. Enable Clear on copy/send
        _stateNotifier.value = _stateNotifier.value.copyWith(
          caption: 'Automatically clear all annotations after copying or sending.',
        );
        _moveToKey(_clearCheckboxKey);
        await _delay(950, token);
        await _click(token);
        _stateNotifier.value =
            _stateNotifier.value.copyWith(clearAfterCopy: true);
        await _delay(2000, token);

        // 5. Enable Block page interactions
        _stateNotifier.value = _stateNotifier.value.copyWith(
          caption: 'Prevent accidental clicks on app widgets while annotating.',
        );
        _moveToKey(_blockCheckboxKey);
        await _delay(950, token);
        await _click(token);
        _stateNotifier.value =
            _stateNotifier.value.copyWith(blockInteractions: true);
        await _delay(2000, token);

        // 6. Switch between Dark and Light mode
        _stateNotifier.value = _stateNotifier.value.copyWith(
          caption: 'Switch between dark and light mode.',
        );
        _moveToKey(_themeToggleKey);
        await _delay(950, token);
        await _click(token);
        _stateNotifier.value = _stateNotifier.value.copyWith(isDarkMode: false);
        await _delay(2600, token);
      }
    } on _SettingsDemoCancelled {
      // Disposed cleanly.
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return ValueListenableBuilder<_SettingsDemoStateModel>(
      valueListenable: _stateNotifier,
      builder: (context, state, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectionContainer.disabled(
              child: Container(
                width: double.infinity,
                padding: isMobile ? AppInsets.h12v20 : AppInsets.h20v28,
                decoration: BoxDecoration(
                  color: AppColors.demoCanvasWarm,
                  borderRadius: AppRadii.rounded12,
                  border: Border.all(color: AppColors.black06),
                ),
                child: Stack(
                  key: _stageKey,
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    _buildSettingsPanelCard(state),
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 380),
                      curve: Curves.easeOutCubic,
                      left: state.cursorOffset.dx - 7.0,
                      top: state.cursorOffset.dy - 4.0,
                      child: IgnorePointer(
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 90),
                          scale: state.isClicking ? 0.86 : 1.0,
                          child: const SizedBox(
                            width: 22.0,
                            height: 22.0,
                            child: CustomPaint(
                              painter: _PointerArrowCursorPainter(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AppDimensions.h12,
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: SizedBox(
                key: ValueKey<String>(state.caption),
                width: double.infinity,
                child: Text(
                  state.caption,
                  style: AppTypography.bodySmallTertiary.copyWith(height: 1.5),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingsPanelCard(_SettingsDemoStateModel state) {
    final bool isDark = state.isDarkMode;
    final Color bg = isDark ? AppColors.demoDarkOverlay : AppColors.white;
    final Color borderColor =
        isDark ? AppColors.white08 : AppColors.black05;
    final Color dividerColor =
        isDark ? AppColors.white07 : AppColors.black08;
    final Color brandColor =
        isDark ? AppColors.demoGray250 : AppColors.demoGray700;
    final Color subtextColor =
        isDark ? AppColors.white40 : AppColors.black40;
    final Color labelColor =
        isDark ? AppColors.white53 : AppColors.black55;
    final Color valueColor =
        isDark ? AppColors.white : AppColors.black85;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: 248.0,
      padding: AppInsets.h16v14,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadii.rounded16,
        border: Border.all(color: borderColor),
        boxShadow: isDark
            ? const [
                BoxShadow(
                  color: AppColors.black30,
                  blurRadius: 20.0,
                  offset: Offset(0, 6),
                ),
              ]
            : const [
                BoxShadow(
                  color: AppColors.black08,
                  blurRadius: 14.0,
                  offset: Offset(0, 4),
                ),
              ],
      ),
      child: DefaultTextStyle.merge(
        style: AppTypography.interMerge,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Flutter Agentation + version + theme toggle
            Row(
              children: [
                Text(
                  AppStrings.appTitle,
                  style: AppTypography.buttonSmall.copyWith(
                    fontSize: 12.5,
                    letterSpacing: -0.15,
                    color: brandColor,
                  ),
                ),
                AppDimensions.w5,
                Text(
                  'v${PackageVersion.defaultVersion}',
                  style: AppTypography.microTertiary.copyWith(
                    fontSize: 10.5,
                    color: subtextColor,
                  ),
                ),
                const Spacer(),
                Container(
                  key: _themeToggleKey,
                  width: AppDimensions.d22,
                  height: AppDimensions.d22,
                  alignment: Alignment.center,
                  child: Icon(
                    isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
                    size: AppDimensions.d14,
                    color: subtextColor,
                  ),
                ),
              ],
            ),
            AppDimensions.h8,
            Container(height: AppDimensions.d1, color: dividerColor),
            AppDimensions.h10,

            // Output Detail
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppStrings.demoSettingsOutputDetail,
                      style: AppTypography.bodySmall.copyWith(
                        fontSize: 12.5,
                        color: labelColor,
                      ),
                    ),
                    AppDimensions.w4,
                    _HelpCircle(color: subtextColor),
                  ],
                ),
                Row(
                  key: _cycleBtnKey,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, anim) {
                        return FadeTransition(
                          opacity: anim,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.0, -0.35),
                              end: Offset.zero,
                            ).animate(anim),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        _detailLabels[state.detailIndex],
                        key: ValueKey<int>(state.detailIndex),
                        style: AppTypography.buttonSmall.copyWith(
                          fontSize: 12.5,
                          color: valueColor,
                        ),
                      ),
                    ),
                    AppDimensions.w6,
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(4, (i) {
                        final bool active = i == state.detailIndex;
                        return Container(
                          width: AppDimensions.d3,
                          height: AppDimensions.d3,
                          margin: i < 3 ? AppInsets.b2 : AppInsets.none,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: active
                                ? valueColor
                                : valueColor.withValues(alpha: 0.28),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
            AppDimensions.h10,

            // Hide Until Restart
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppStrings.demoSettingsHideUntilRestart,
                      style: AppTypography.bodySmall.copyWith(
                        fontSize: 12.5,
                        color: labelColor,
                      ),
                    ),
                    AppDimensions.w4,
                    _HelpCircle(color: subtextColor),
                  ],
                ),
                _MockToggleSwitch(
                  key: _hideToggleKey,
                  value: state.hideUntilRestart,
                  isDark: isDark,
                ),
              ],
            ),
            AppDimensions.h10,
            Container(height: AppDimensions.d1, color: dividerColor),
            AppDimensions.h10,

            // Marker Color
            Text(
              AppStrings.demoSettingsMarkerColor,
              style: AppTypography.bodySmall.copyWith(color: labelColor),
            ),
            AppDimensions.h9,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(MarkerColor.values.length, (i) {
                final MarkerColor swatch = MarkerColor.values[i];
                final bool selected = i == state.selectedColorIndex;
                return SizedBox(
                  key: i == 3 ? _emeraldSwatchKey : null,
                  width: 24.0,
                  height: 24.0,
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: selected ? 23.0 : 19.0,
                      height: selected ? 23.0 : 19.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(color: swatch.color, width: 1.8)
                            : null,
                      ),
                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          width: selected ? 14.0 : 18.0,
                          height: selected ? 14.0 : 18.0,
                          decoration: BoxDecoration(
                            color: swatch.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            AppDimensions.h10,
            Container(height: AppDimensions.d1, color: dividerColor),
            AppDimensions.h10,

            // Clear on copy/send
            Row(
              children: [
                _MockCheckbox(
                  key: _clearCheckboxKey,
                  checked: state.clearAfterCopy,
                  isDark: isDark,
                ),
                AppDimensions.w8,
                Flexible(
                  child: Text(
                    AppStrings.demoSettingsClearAfterCopy,
                    style: AppTypography.bodySmall.copyWith(
                      fontSize: 12.5,
                      color: valueColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                AppDimensions.w4,
                _HelpCircle(color: subtextColor),
              ],
            ),
            AppDimensions.h9,

            // Block page interactions
            Row(
              children: [
                _MockCheckbox(
                  key: _blockCheckboxKey,
                  checked: state.blockInteractions,
                  isDark: isDark,
                ),
                AppDimensions.w8,
                Text(
                  AppStrings.demoSettingsBlockInteractions,
                  style: AppTypography.bodySmall.copyWith(
                    fontSize: 12.5,
                    color: valueColor,
                  ),
                ),
              ],
            ),
            AppDimensions.h10,
            Container(height: AppDimensions.d1, color: dividerColor),
            AppDimensions.h9,

            // Manage MCP & Webhooks >
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.demoSettingsManageMcp,
                  style: AppTypography.bodySmall.copyWith(
                    fontSize: 12.5,
                    color: labelColor,
                  ),
                ),
                Icon(Icons.chevron_right, size: AppDimensions.d16, color: subtextColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HelpCircle extends StatelessWidget {
  const _HelpCircle({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.d13,
      height: AppDimensions.d13,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.7), width: 1.0),
      ),
      child: Text(
        '?',
        style: AppTypography.microTertiary.copyWith(
          fontSize: 8.5,
          fontWeight: FontWeight.w600,
          color: color,
          height: 1.0,
        ),
      ),
    );
  }
}

class _MockToggleSwitch extends StatelessWidget {
  const _MockToggleSwitch({
    super.key,
    required this.value,
    required this.isDark,
  });

  final bool value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final Color trackColor = value
        ? (isDark ? AppColors.white : AppColors.demoDarkOverlay)
        : (isDark ? AppColors.white20 : AppColors.black13);
    final Color knobColor =
        value ? (isDark ? AppColors.demoDarkOverlay : AppColors.white) : AppColors.white;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 28.0,
      height: 16.0,
      padding: AppInsets.all2,
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: AppRadii.rounded8,
      ),
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 160),
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: AppDimensions.d12,
          height: AppDimensions.d12,
          decoration: BoxDecoration(
            color: knobColor,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _MockCheckbox extends StatelessWidget {
  const _MockCheckbox({
    super.key,
    required this.checked,
    required this.isDark,
  });

  final bool checked;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final Color checkedFill = isDark ? AppColors.white : AppColors.demoDarkOverlay;
    final Color borderColor = checked
        ? checkedFill
        : (isDark ? AppColors.white27 : AppColors.black20);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: AppDimensions.d15,
      height: AppDimensions.d15,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: checked ? checkedFill : AppColors.transparent,
        borderRadius: AppRadii.rounded4,
        border: Border.all(color: borderColor, width: 1.3),
      ),
      child: checked
          ? Icon(
              Icons.check,
              size: AppDimensions.d11,
              color: isDark ? AppColors.demoDarkOverlay : AppColors.white,
            )
          : null,
    );
  }
}

class _PointerArrowCursorPainter extends CustomPainter {
  const _PointerArrowCursorPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Path arrow = Path()
      ..moveTo(3.0, 2.0)
      ..lineTo(3.0, 17.5)
      ..lineTo(6.8, 13.8)
      ..lineTo(10.0, 20.5)
      ..lineTo(12.4, 19.3)
      ..lineTo(9.2, 12.8)
      ..lineTo(14.5, 12.8)
      ..close();

    canvas.drawPath(
      arrow,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(arrow, Paint()..color = AppColors.black);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SettingsDemoCancelled implements Exception {
  const _SettingsDemoCancelled();
}
