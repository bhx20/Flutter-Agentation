import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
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
  static const String _feedbackText = 'Make avatar 48px';

  static const Rect _avatarHighlightRect = Rect.fromLTWH(34.0, 42.0, 52.0, 52.0);
  static const Offset _idleCursor = Offset(306.0, 152.0);
  static const Offset _avatarCenter = Offset(60.0, 68.0);
  static const Offset _chevronPos = Offset(224.0, 82.0);
  static const Offset _inputPos = Offset(290.0, 122.0);

  static const List<_SpecLine> _specLines = [
    _SpecLine('widget', 'CircleAvatar'),
    _SpecLine('size', '44.0 × 44.0px'),
    _SpecLine('position', 'x:38, y:46'),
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
                url: 'localhost:3000/settings',
                margin: EdgeInsets.zero,
                bodyPadding: EdgeInsets.zero,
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
                                      color: const Color(0xFF3C82F7)
                                          .withValues(alpha: 0.06),
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: const Color(0xFF3C82F7),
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
                                      color: Color(0xFF3C82F7),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0x40000000),
                                          blurRadius: 6.0,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      '1',
                                      style: TextStyle(
                                        fontSize: 11.0,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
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
            const Text(
              'Click the chevron to expand widget bounds and source details inside the annotation popup.\nUseful for debugging layout sizing issues or inspecting widget geometry specs.',
              style: TextStyle(
                fontFamily: AppTypography.fontInter,
                fontFamilyFallback: AppTypography.fontInterFallback,
                fontSize: 12.5,
                height: 1.5,
                color: AppColors.textTertiary,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingsSkeleton() {
    return Container(
      color: const Color(0xFFFAFAFA),
      padding: const EdgeInsets.fromLTRB(22.0, 22.0, 22.0, 22.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top profile card skeleton
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.0),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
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
                      colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
                    ),
                  ),
                ),
                const SizedBox(width: 14.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 96.0,
                        height: 9.0,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.11),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Container(
                        width: 138.0,
                        height: 6.5,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 44.0,
                  height: 20.0,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14.0),
          // 3 stat skeleton cards
          Row(
            children: [
              Expanded(child: _buildStatSkeletonCard(valueWidth: 42.0)),
              const SizedBox(width: 12.0),
              Expanded(child: _buildStatSkeletonCard(valueWidth: 28.0)),
              const SizedBox(width: 12.0),
              Expanded(child: _buildStatSkeletonCard(valueWidth: 42.0)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatSkeletonCard({required double valueWidth}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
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
              color: Colors.black.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
          const SizedBox(height: 8.0),
          Container(
            width: 52.0,
            height: 5.5,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(3.0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopup(_CsdFrame frame) {
    final bool hasText = frame.typedText.isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1C),
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x45000000),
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
                  size: 14.0,
                  color: Colors.white.withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(width: 4.0),
              Text(
                'CircleAvatar',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.60),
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
                    margin: const EdgeInsets.only(top: 7.0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 6.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _specLines.map((line) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 1.0),
                          child: RichText(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              style: const TextStyle(
                                fontFamily: AppTypography.fontInter,
                                fontFamilyFallback:
                                    AppTypography.fontInterFallback,
                                fontSize: 9.5,
                                height: 1.4,
                              ),
                              children: [
                                TextSpan(
                                  text: line.prop,
                                  style: const TextStyle(
                                    color: Color(0xFFC084FC),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: ': ${line.value}',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.65),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          const SizedBox(height: 8.0),
          // Input field
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 7.0),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(7.0),
              border: Border.all(
                color: hasText
                    ? const Color(0xFF3C82F7)
                    : Colors.white.withValues(alpha: 0.14),
                width: 1.2,
              ),
            ),
            child: Text(
              hasText ? frame.typedText : 'What should change?',
              style: TextStyle(
                fontSize: 10.5,
                color: hasText
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.38),
              ),
            ),
          ),

          const SizedBox(height: 8.0),
          // Footer buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Cancel',
                style: TextStyle(
                  fontSize: 10.0,
                  color: Colors.white.withValues(alpha: 0.50),
                ),
              ),
              const SizedBox(width: 10.0),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF3C82F7).withValues(
                    alpha: hasText ? 1.0 : 0.40,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(
                    fontSize: 10.0,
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

  Widget _buildMiniToolbar() {
    return Container(
      width: 214.0,
      height: 36.0,
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1C),
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x38000000),
            blurRadius: 12.0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          AgentationIcons.pause(size: 15.0, color: Colors.white),
          AgentationIcons.eye(size: 15.0, color: Colors.white),
          AgentationIcons.copy(size: 15.0, color: Colors.white),
          AgentationIcons.trash(size: 15.0, color: Colors.white),
          AgentationIcons.gear(size: 15.0, color: Colors.white),
          Container(
            width: 1.0,
            height: 14.0,
            color: Colors.white.withValues(alpha: 0.18),
          ),
          AgentationIcons.close(size: 15.0, color: Colors.white),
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
        ..color = Colors.black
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
    canvas.drawPath(path, Paint()..color = const Color(0xFF111111));
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _CsdCursorPainter oldDelegate) =>
      oldDelegate.isCrosshair != isCrosshair;
}
