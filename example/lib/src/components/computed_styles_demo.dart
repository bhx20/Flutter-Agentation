import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import 'browser_window_frame.dart';

class _SpecLine {
  const _SpecLine(this.prop, this.value);

  final String prop;
  final String value;
}

class _CsdFrame {
  const _CsdFrame({
    required this.cursor,
    required this.isCrosshair,
    required this.showHighlight,
    required this.showPopup,
    required this.isExpanded,
    required this.typedText,
    required this.showMarker,
  });

  final Offset cursor;
  final bool isCrosshair;
  final bool showHighlight;
  final bool showPopup;
  final bool isExpanded;
  final String typedText;
  final bool showMarker;
}

/// Animated demonstration showing chevron-toggled widget bounds, geometry, and
/// code metadata expanding inside the Flutter Agentation annotation popup.
class ComputedStylesDemo extends StatefulWidget {
  const ComputedStylesDemo({super.key});

  @override
  State<ComputedStylesDemo> createState() => _ComputedStylesDemoState();
}

class _ComputedStylesDemoState extends State<ComputedStylesDemo>
    with SingleTickerProviderStateMixin {
  static const double _designWidth = 590.0;
  static const double _stageHeight = 278.0;
  static const String _feedbackText = AppStrings.demoComputedStylesFeedback;

  static const Rect _avatarHighlightRect = Rect.fromLTWH(37.0, 39.0, 52.0, 52.0);
  static const Offset _idleCursor = Offset(306.0, 152.0);
  static const Offset _avatarCenter = Offset(63.0, 65.0);
  static const Offset _chevronPos = Offset(224.0, 82.0);
  static const Offset _inputPos = Offset(290.0, 122.0);

  static const List<_SpecLine> _specLines = [
    _SpecLine('widget', 'CircleAvatar'),
    _SpecLine('size', '44.0 × 44.0px'),
    _SpecLine('position', 'x:41, y:43'),
    _SpecLine('radius', '22.0px (50%)'),
    _SpecLine('source', 'settings_view.dart:42'),
  ];

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 9600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  _CsdFrame _evaluate(double t) {
    Offset cursor = _idleCursor;
    bool isCrosshair = true;
    bool showHighlight = false;
    bool showPopup = false;
    bool isExpanded = false;
    String typedText = '';
    bool showMarker = false;

    if (t < 0.06) {
      cursor = _idleCursor;
    } else if (t < 0.14) {
      final local = Curves.easeOutCubic.transform((t - 0.06) / 0.08);
      cursor = Offset.lerp(_idleCursor, _avatarCenter, local)!;
    } else if (t < 0.21) {
      cursor = _avatarCenter;
      showHighlight = true;
    } else if (t < 0.28) {
      cursor = _avatarCenter;
      showHighlight = true;
      showPopup = true;
    } else if (t < 0.35) {
      final local = Curves.easeOutCubic.transform((t - 0.28) / 0.07);
      cursor = Offset.lerp(_avatarCenter, _chevronPos, local)!;
      isCrosshair = false;
      showHighlight = true;
      showPopup = true;
    } else if (t < 0.56) {
      cursor = _chevronPos;
      isCrosshair = false;
      showHighlight = true;
      showPopup = true;
      isExpanded = true;
    } else if (t < 0.62) {
      cursor = _chevronPos;
      isCrosshair = false;
      showHighlight = true;
      showPopup = true;
      isExpanded = false;
    } else if (t < 0.69) {
      final local = Curves.easeOutCubic.transform((t - 0.62) / 0.07);
      cursor = Offset.lerp(_chevronPos, _inputPos, local)!;
      isCrosshair = false;
      showHighlight = true;
      showPopup = true;
    } else if (t < 0.79) {
      cursor = _inputPos;
      isCrosshair = false;
      showHighlight = true;
      showPopup = true;
      final chars =
          (((t - 0.69) / 0.08).clamp(0.0, 1.0) * _feedbackText.length).round();
      typedText = _feedbackText.substring(0, chars);
    } else if (t < 0.96) {
      final local = ((t - 0.79) / 0.07).clamp(0.0, 1.0);
      cursor = Offset.lerp(_inputPos, _idleCursor, Curves.easeOut.transform(local))!;
      isCrosshair = true;
      showHighlight = true;
      showMarker = t >= 0.81;
    } else {
      cursor = _idleCursor;
      isCrosshair = true;
    }

    return _CsdFrame(
      cursor: cursor,
      isCrosshair: isCrosshair,
      showHighlight: showHighlight,
      showPopup: showPopup,
      isExpanded: isExpanded,
      typedText: typedText,
      showMarker: showMarker,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final frame = _evaluate(_controller.value);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectionContainer.disabled(
              child: BrowserWindowFrame(
                url: AppStrings.demoComputedStylesUrl,
                margin: AppInsets.none,
                bodyPadding: AppInsets.none,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return FittedBox(
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topLeft,
                      child: SizedBox(
                        width: _designWidth,
                        height: _stageHeight,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // 1. Settings skeleton layout
                            _buildSettingsSkeleton(),

                            // 2. Blue avatar highlight outline
                            if (frame.showHighlight)
                              Positioned.fromRect(
                                rect: _avatarHighlightRect,
                                child: IgnorePointer(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.demoSkyBlue
                                          .withValues(alpha: 0.06),
                                      borderRadius: AppRadii.rounded10,
                                      border: Border.all(
                                        color: AppColors.demoSkyBlue,
                                        width: 1.8,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            // 3. Numbered pin marker (1)
                            if (frame.showMarker)
                              Positioned(
                                left: _avatarCenter.dx - 11.0,
                                top: _avatarCenter.dy - 11.0,
                                child: IgnorePointer(
                                  child: Container(
                                    width: 22.0,
                                    height: 22.0,
                                    decoration: const BoxDecoration(
                                      color: AppColors.demoSkyBlue,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.black25,
                                          blurRadius: 6.0,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '1',
                                      style: AppTypography.captionWhite.copyWith(
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            // 4. Annotation popup with expandable widget bounds & code block
                            if (frame.showPopup)
                              Positioned(
                                left: 196.0,
                                top: 62.0,
                                width: 228.0,
                                child: _buildPopup(frame),
                              ),

                            // 5. Floating dark Agentation toolbar pill
                            Positioned(
                              right: 16.0,
                              bottom: 14.0,
                              child: _buildMiniToolbar(),
                            ),

                            // 6. Cursor (crosshair on canvas, pointer inside popup)
                            Positioned(
                              left: frame.cursor.dx -
                                  (frame.isCrosshair ? 8.5 : 3.0),
                              top: frame.cursor.dy -
                                  (frame.isCrosshair ? 8.5 : 2.0),
                              child: IgnorePointer(
                                child: CustomPaint(
                                  size: frame.isCrosshair
                                      ? const Size(17.0, 17.0)
                                      : const Size(16.0, 20.0),
                                  painter: _CsdCursorPainter(
                                    isCrosshair: frame.isCrosshair,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            AppDimensions.h12,
            Text(
              AppStrings.demoComputedStylesCaption,
              style: AppTypography.bodySmallTertiary.copyWith(
                fontSize: 12.5,
                height: 1.5,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingsSkeleton() {
    return Container(
      color: AppColors.surfaceLight,
      padding: AppInsets.all22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top profile card skeleton
          Container(
            padding: AppInsets.h18v20,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadii.rounded14,
              border: Border.all(color: AppColors.black.withValues(alpha: 0.05)),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.black04Alt,
                  blurRadius: 8.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44.0,
                  height: 44.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.demoIndigoLight, AppColors.demoIndigoBorder],
                    ),
                  ),
                ),
                AppDimensions.w14,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 96.0,
                        height: 9.0,
                        decoration: BoxDecoration(
                          color: AppColors.black.withValues(alpha: 0.11),
                          borderRadius: AppRadii.rounded5,
                        ),
                      ),
                      AppDimensions.h8,
                      Container(
                        width: 138.0,
                        height: 6.5,
                        decoration: BoxDecoration(
                          color: AppColors.black.withValues(alpha: 0.06),
                          borderRadius: AppRadii.rounded4,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 44.0,
                  height: 20.0,
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.06),
                    borderRadius: AppRadii.rounded5,
                  ),
                ),
              ],
            ),
          ),
          AppDimensions.h14,
          // 3 stat skeleton cards
          Row(
            children: [
              Expanded(child: _buildStatSkeletonCard(valueWidth: 42.0)),
              AppDimensions.w12,
              Expanded(child: _buildStatSkeletonCard(valueWidth: 28.0)),
              AppDimensions.w12,
              Expanded(child: _buildStatSkeletonCard(valueWidth: 42.0)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatSkeletonCard({required double valueWidth}) {
    return Container(
      padding: AppInsets.h16v16,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadii.rounded12,
        border: Border.all(color: AppColors.black.withValues(alpha: 0.05)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black04,
            blurRadius: 6.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: valueWidth,
            height: 10.0,
            decoration: BoxDecoration(
              color: AppColors.black.withValues(alpha: 0.11),
              borderRadius: AppRadii.rounded5,
            ),
          ),
          AppDimensions.h8,
          Container(
            width: 52.0,
            height: 5.5,
            decoration: BoxDecoration(
              color: AppColors.black.withValues(alpha: 0.06),
              borderRadius: AppRadii.rounded3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopup(_CsdFrame frame) {
    final bool hasText = frame.typedText.isNotEmpty;

    return Container(
      padding: AppInsets.h12v10,
      decoration: BoxDecoration(
        color: AppColors.demoDarkMuted,
        borderRadius: AppRadii.rounded14,
        border: Border.all(color: AppColors.white.withValues(alpha: 0.10)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black27,
            blurRadius: 18.0,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with animated rotating chevron
          Row(
            children: [
              AnimatedRotation(
                turns: frame.isExpanded ? 0.25 : 0.0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: Icon(
                  Icons.chevron_right_rounded,
                  size: AppDimensions.d14,
                  color: AppColors.white.withValues(alpha: 0.55),
                ),
              ),
              AppDimensions.w4,
              Text(
                AppStrings.demoComputedStylesWidget,
                style: AppTypography.demoMiniMono.copyWith(
                  fontFamily: AppTypography.fontSans,
                  fontFamilyFallback: AppTypography.fontSansFallback,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white.withValues(alpha: 0.60),
                ),
              ),
            ],
          ),

          // Smoothly collapsible bounds & context block
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            child: frame.isExpanded
                ? Container(
                    width: double.infinity,
                    margin: AppInsets.t7,
                    padding: AppInsets.h8v6,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.05),
                      borderRadius: AppRadii.rounded6,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _specLines.map((line) {
                        return Padding(
                          padding: AppInsets.v1,
                          child: RichText(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              style: AppTypography.diagramSubtitle.copyWith(
                                fontFamily: AppTypography.fontInter,
                                fontFamilyFallback:
                                    AppTypography.fontInterFallback,
                                height: 1.4,
                              ),
                              children: [
                                TextSpan(
                                  text: line.prop,
                                  style: AppTypography.diagramSubtitle.copyWith(
                                    color: AppColors.demoLavender,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: ': ${line.value}',
                                  style: AppTypography.diagramSubtitle.copyWith(
                                    color: AppColors.white.withValues(alpha: 0.65),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  )
                : AppDimensions.none,
          ),

          AppDimensions.h8,
          // Input field
          Container(
            width: double.infinity,
            padding: AppInsets.h9v7,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.05),
              borderRadius: AppRadii.rounded7,
              border: Border.all(
                color: hasText
                    ? AppColors.demoSkyBlue
                    : AppColors.white.withValues(alpha: 0.14),
                width: 1.2,
              ),
            ),
            child: Text(
              hasText ? frame.typedText : AppStrings.demoComputedStylesPlaceholder,
              style: AppTypography.demoMiniSans.copyWith(
                fontSize: 10.5,
                color: hasText
                    ? AppColors.white
                    : AppColors.white.withValues(alpha: 0.38),
              ),
            ),
          ),

          AppDimensions.h8,
          // Footer buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                AppStrings.demoCancelLabel,
                style: AppTypography.microTertiary.copyWith(
                  fontSize: 10.0,
                  color: AppColors.white.withValues(alpha: 0.50),
                ),
              ),
              AppDimensions.w10,
              Container(
                padding: AppInsets.h11v4,
                decoration: BoxDecoration(
                  color: AppColors.demoSkyBlue.withValues(
                    alpha: hasText ? 1.0 : 0.40,
                  ),
                  borderRadius: AppRadii.rounded12,
                ),
                child: Text(
                  AppStrings.demoAddLabel,
                  style: AppTypography.microTertiary.copyWith(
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

  Widget _buildMiniToolbar() {
    return Container(
      width: 214.0,
      height: 36.0,
      padding: AppInsets.h10,
      decoration: BoxDecoration(
        color: AppColors.demoDarkMuted,
        borderRadius: AppRadii.roundedFull,
        border: Border.all(color: AppColors.white.withValues(alpha: 0.10)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black22,
            blurRadius: 12.0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          AgentationIcons.pause(size: AppDimensions.d15, color: AppColors.white),
          AgentationIcons.eye(size: AppDimensions.d15, color: AppColors.white),
          AgentationIcons.copy(size: AppDimensions.d15, color: AppColors.white),
          AgentationIcons.trash(size: AppDimensions.d15, color: AppColors.white),
          AgentationIcons.gear(size: AppDimensions.d15, color: AppColors.white),
          Container(
            width: AppDimensions.d1,
            height: AppDimensions.d14,
            color: AppColors.white.withValues(alpha: 0.18),
          ),
          AgentationIcons.close(size: AppDimensions.d15, color: AppColors.white),
        ],
      ),
    );
  }
}

class _CsdCursorPainter extends CustomPainter {
  const _CsdCursorPainter({required this.isCrosshair});

  final bool isCrosshair;

  @override
  void paint(Canvas canvas, Size size) {
    if (isCrosshair) {
      final p = Paint()
        ..color = AppColors.black
        ..strokeWidth = 1.25;
      final cx = size.width / 2.0;
      final cy = size.height / 2.0;
      canvas.drawLine(Offset(cx, 0.0), Offset(cx, size.height), p);
      canvas.drawLine(Offset(0.0, cy), Offset(size.width, cy), p);
      return;
    }

    // Crisp dark pointer arrow inside popup
    final path = Path()
      ..moveTo(0.0, 0.0)
      ..lineTo(0.0, 14.5)
      ..lineTo(3.8, 11.2)
      ..lineTo(6.6, 16.5)
      ..lineTo(8.8, 15.4)
      ..lineTo(6.0, 10.2)
      ..lineTo(10.8, 9.8)
      ..close();
    canvas.drawPath(path, Paint()..color = AppColors.demoDarkNearBlack);
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _CsdCursorPainter oldDelegate) =>
      oldDelegate.isCrosshair != isCrosshair;
}
