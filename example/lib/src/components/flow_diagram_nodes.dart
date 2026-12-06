import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';

/// Shared animated architecture node box with streaming dotted border used by
/// [McpSequenceDiagram] and [WebhookSequenceDiagram].
class FlowNodeBox extends StatelessWidget {
  const FlowNodeBox({
    super.key,
    required this.title,
    required this.subtitle,
    required this.animation,
    required this.borderColor,
    required this.radius,
    this.fillColor = AppColors.cardBackground,
    this.icon,
    this.compact = false,
    this.reverseBorder = false,
  });

  final String title;
  final String subtitle;
  final IconData? icon;
  final Animation<double> animation;
  final Color borderColor;
  final Color fillColor;
  final double radius;
  final bool compact;
  final bool reverseBorder;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        foregroundPainter: FastCornerDottedBorderPainter(
          animation: animation,
          color: borderColor,
          baseBorderColor: AppColors.borderSubtle,
          radius: radius,
          strokeWidth: 1.25,
          reverse: reverseBorder,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: radius == 8.0
                ? AppRadii.rounded8
                : AppRadii.circular(radius),
          ),
          padding: compact ? AppInsets.h8v4 : AppInsets.h8v6,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppDimensions.d13, color: AppColors.textPrimary),
                    AppDimensions.w5,
                  ],
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: compact
                          ? AppTypography.diagramTitleCompact
                          : AppTypography.diagramTitle,
                    ),
                  ),
                ],
              ),
              AppDimensions.h2,
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: compact
                    ? AppTypography.diagramSubtitleCompact
                    : AppTypography.diagramSubtitle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Horizontal dual-direction streaming connector between architecture nodes.
class HorizontalFlowConnector extends StatelessWidget {
  const HorizontalFlowConnector({
    super.key,
    required this.width,
    required this.height,
    required this.topLabel,
    required this.bottomLabel,
    required this.animation,
    required this.showInbound,
    required this.showOutbound,
  });

  final double width;
  final double height;
  final String topLabel;
  final String bottomLabel;
  final Animation<double> animation;
  final bool showInbound;
  final bool showOutbound;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(
                size: Size(width, height),
                painter: _HorizontalDualArrowPainter(
                  animation: animation,
                  showInbound: showInbound,
                  showOutbound: showOutbound,
                ),
              ),
            ),
          ),
          Positioned(
            top: 3.0,
            left: 2.0,
            right: 2.0,
            child: Text(
              topLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.diagramConnector.copyWith(
                fontWeight: showInbound ? FontWeight.w600 : FontWeight.w400,
                color: showInbound ? AppColors.accentBlue : AppColors.textMuted,
              ),
            ),
          ),
          Positioned(
            bottom: 3.0,
            left: 2.0,
            right: 2.0,
            child: Text(
              bottomLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.diagramConnector.copyWith(
                fontWeight: showOutbound ? FontWeight.w600 : FontWeight.w400,
                color: showOutbound ? AppColors.textPrimary : AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Vertical dual-direction streaming connector used in mobile stacked viewports.
class MobileVerticalFlowConnector extends StatelessWidget {
  const MobileVerticalFlowConnector({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.animation,
    required this.showInbound,
    required this.showOutbound,
  });

  final String leftLabel;
  final String rightLabel;
  final Animation<double> animation;
  final bool showInbound;
  final bool showOutbound;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 18.0,
            height: 60.0,
            child: RepaintBoundary(
              child: CustomPaint(
                size: const Size(18.0, 60.0),
                painter: _SingleVerticalArrowPainter(
                  animation: animation,
                  isDown: true,
                  isActive: showInbound,
                  color: showInbound ? AppColors.accentBlue : AppColors.borderSubtle,
                ),
              ),
            ),
          ),
          AppDimensions.w6,
          Flexible(
            child: Text(
              leftLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.diagramMobileConnector.copyWith(
                color: showInbound ? AppColors.accentBlue : AppColors.textMuted,
              ),
            ),
          ),
          AppDimensions.w28,
          Flexible(
            child: Text(
              rightLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.diagramMobileConnector.copyWith(
                color: showOutbound ? AppColors.textPrimary : AppColors.textMuted,
              ),
            ),
          ),
          AppDimensions.w6,
          SizedBox(
            width: 18.0,
            height: 60.0,
            child: RepaintBoundary(
              child: CustomPaint(
                size: const Size(18.0, 60.0),
                painter: _SingleVerticalArrowPainter(
                  animation: animation,
                  isDown: false,
                  isActive: showOutbound,
                  color: showOutbound ? AppColors.textPrimary : AppColors.borderSubtle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dual-pair vertical stream connector tying top center cards to the store/queue box.
class DualVerticalStoreConnector extends StatelessWidget {
  const DualVerticalStoreConnector({
    super.key,
    required this.width,
    required this.height,
    required this.animation,
    required this.leftCenterX,
    required this.rightCenterX,
    required this.showInbound,
    required this.showOutbound,
  });

  final double width;
  final double height;
  final Animation<double> animation;
  final double leftCenterX;
  final double rightCenterX;
  final bool showInbound;
  final bool showOutbound;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(width, height),
          painter: _ServerStoreVerticalPainter(
            animation: animation,
            leftCenterX: leftCenterX,
            rightCenterX: rightCenterX,
            showInbound: showInbound,
            showOutbound: showOutbound,
          ),
        ),
      ),
    );
  }
}

/// Compact legend item rendered below sequence diagrams.
class FlowLegendItem extends StatelessWidget {
  const FlowLegendItem({
    super.key,
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: AppDimensions.d10,
          height: AppDimensions.d2,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadii.rounded1,
          ),
        ),
        AppDimensions.w6,
        Text(
          label,
          style: AppTypography.captionTertiary.copyWith(fontSize: 11.0),
        ),
      ],
    );
  }
}

class _HorizontalDualArrowPainter extends CustomPainter {
  final Animation<double> animation;
  final bool showInbound;
  final bool showOutbound;

  _HorizontalDualArrowPainter({
    required this.animation,
    required this.showInbound,
    required this.showOutbound,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const double pattern = 9.0;
    const double dash = 4.5;
    final double offset = (animation.value * 3.0 * pattern) % pattern;

    final Color inColor = showInbound ? AppColors.accentBlue : AppColors.borderSubtle;
    final Color outColor = showOutbound ? AppColors.textPrimary : AppColors.borderSubtle;

    final double topY = size.height * 0.34;
    final double botY = size.height * 0.66;
    const double padX = 6.0;

    _drawStreamingHorizontalArrow(
      canvas: canvas,
      fromX: padX,
      toX: size.width - padX,
      y: topY,
      isRight: true,
      streamOffset: showInbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: inColor,
      strokeWidth: showInbound ? 1.8 : 1.1,
    );

    _drawStreamingHorizontalArrow(
      canvas: canvas,
      fromX: size.width - padX,
      toX: padX,
      y: botY,
      isRight: false,
      streamOffset: showOutbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: outColor,
      strokeWidth: showOutbound ? 1.8 : 1.1,
    );
  }

  void _drawStreamingHorizontalArrow({
    required Canvas canvas,
    required double fromX,
    required double toX,
    required double y,
    required bool isRight,
    required double streamOffset,
    required double pattern,
    required double dash,
    required Color color,
    required double strokeWidth,
  }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const double headMargin = 6.5;
    if (isRight) {
      final double limitX = toX - headMargin;
      double x = fromX + streamOffset - pattern;
      while (x < limitX) {
        final double s = math.max(fromX, x);
        final double e = math.min(limitX, x + dash);
        if (e > s) canvas.drawLine(Offset(s, y), Offset(e, y), paint);
        x += pattern;
      }
      final head = Path()
        ..moveTo(toX, y)
        ..lineTo(toX - 6.0, y - 4.0)
        ..lineTo(toX - 6.0, y + 4.0)
        ..close();
      canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
    } else {
      final double limitX = toX + headMargin;
      double x = fromX - streamOffset + pattern;
      while (x > limitX) {
        final double s = math.min(fromX, x);
        final double e = math.max(limitX, x - dash);
        if (s > e) canvas.drawLine(Offset(s, y), Offset(e, y), paint);
        x -= pattern;
      }
      final head = Path()
        ..moveTo(toX, y)
        ..lineTo(toX + 6.0, y - 4.0)
        ..lineTo(toX + 6.0, y + 4.0)
        ..close();
      canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
    }
  }

  @override
  bool shouldRepaint(covariant _HorizontalDualArrowPainter oldDelegate) {
    return oldDelegate.showInbound != showInbound || oldDelegate.showOutbound != showOutbound;
  }
}

void _drawVerticalDottedArrow({
  required Canvas canvas,
  required double x,
  required double startY,
  required double endY,
  required bool isDown,
  required double streamOffset,
  required double pattern,
  required double dash,
  required Color color,
  required double strokeWidth,
}) {
  final paint = Paint()
    ..color = color
    ..strokeWidth = strokeWidth
    ..strokeCap = StrokeCap.round;

  const double headMargin = 6.5;
  if (isDown) {
    final double limitY = endY - headMargin;
    double y = startY + streamOffset - pattern;
    while (y < limitY) {
      final double s = math.max(startY, y);
      final double e = math.min(limitY, y + dash);
      if (e > s) canvas.drawLine(Offset(x, s), Offset(x, e), paint);
      y += pattern;
    }
    final head = Path()
      ..moveTo(x, endY)
      ..lineTo(x - 4.2, endY - 6.0)
      ..lineTo(x + 4.2, endY - 6.0)
      ..close();
    canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
  } else {
    final double limitY = startY + headMargin;
    double y = endY - streamOffset + pattern;
    while (y > limitY) {
      final double s = math.min(endY, y);
      final double e = math.max(limitY, y - dash);
      if (s > e) canvas.drawLine(Offset(x, s), Offset(x, e), paint);
      y -= pattern;
    }
    final head = Path()
      ..moveTo(x, startY)
      ..lineTo(x - 4.2, startY + 6.0)
      ..lineTo(x + 4.2, startY + 6.0)
      ..close();
    canvas.drawPath(head, Paint()..color = color..style = PaintingStyle.fill);
  }
}

class _SingleVerticalArrowPainter extends CustomPainter {
  final Animation<double> animation;
  final bool isDown;
  final bool isActive;
  final Color color;

  _SingleVerticalArrowPainter({
    required this.animation,
    required this.isDown,
    required this.isActive,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const double pattern = 9.0;
    const double dash = 4.5;
    final double offset = isActive ? (animation.value * 3.0 * pattern) % pattern : 0.0;

    _drawVerticalDottedArrow(
      canvas: canvas,
      x: size.width / 2.0,
      startY: 6.0,
      endY: size.height - 6.0,
      isDown: isDown,
      streamOffset: offset,
      pattern: pattern,
      dash: dash,
      color: color,
      strokeWidth: isActive ? 1.8 : 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _SingleVerticalArrowPainter oldDelegate) {
    return oldDelegate.isDown != isDown ||
        oldDelegate.isActive != isActive ||
        oldDelegate.color != color;
  }
}

class _ServerStoreVerticalPainter extends CustomPainter {
  final Animation<double> animation;
  final double leftCenterX;
  final double rightCenterX;
  final bool showInbound;
  final bool showOutbound;

  _ServerStoreVerticalPainter({
    required this.animation,
    required this.leftCenterX,
    required this.rightCenterX,
    required this.showInbound,
    required this.showOutbound,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const double pattern = 9.0;
    const double dash = 4.5;
    final double offset = (animation.value * 3.0 * pattern) % pattern;

    final Color inColor = showInbound ? AppColors.accentBlue : AppColors.borderSubtle;
    final Color outColor = showOutbound ? AppColors.textPrimary : AppColors.borderSubtle;

    const double padY = 6.0;
    final double startY = padY;
    final double endY = size.height - padY;

    _drawVerticalDottedArrow(
      canvas: canvas,
      x: leftCenterX - 11.0,
      startY: startY,
      endY: endY,
      isDown: true,
      streamOffset: showInbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: inColor,
      strokeWidth: showInbound ? 1.7 : 1.1,
    );
    _drawVerticalDottedArrow(
      canvas: canvas,
      x: leftCenterX + 11.0,
      startY: startY,
      endY: endY,
      isDown: false,
      streamOffset: showOutbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: outColor,
      strokeWidth: showOutbound ? 1.7 : 1.1,
    );

    _drawVerticalDottedArrow(
      canvas: canvas,
      x: rightCenterX - 11.0,
      startY: startY,
      endY: endY,
      isDown: false,
      streamOffset: showInbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: inColor,
      strokeWidth: showInbound ? 1.7 : 1.1,
    );
    _drawVerticalDottedArrow(
      canvas: canvas,
      x: rightCenterX + 11.0,
      startY: startY,
      endY: endY,
      isDown: true,
      streamOffset: showOutbound ? offset : 0.0,
      pattern: pattern,
      dash: dash,
      color: outColor,
      strokeWidth: showOutbound ? 1.7 : 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _ServerStoreVerticalPainter oldDelegate) {
    return oldDelegate.showInbound != showInbound ||
        oldDelegate.showOutbound != showOutbound ||
        oldDelegate.leftCenterX != leftCenterX ||
        oldDelegate.rightCenterX != rightCenterX;
  }
}

/// Zero-allocation streaming dotted border painter that renders continuous
/// edges and complete rounded box corners cleanly.
class FastCornerDottedBorderPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;
  final Color baseBorderColor;
  final double radius;
  final double strokeWidth;
  final bool reverse;

  FastCornerDottedBorderPainter({
    required this.animation,
    required this.color,
    required this.baseBorderColor,
    this.radius = 8.0,
    this.strokeWidth = 1.25,
    this.reverse = false,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    if (w <= 0 || h <= 0) return;

    final double r = radius.clamp(0.0, math.min(w, h) / 2.0);
    final rrect = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(r));

    canvas.drawRRect(
      rrect,
      Paint()
        ..color = baseBorderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.85,
    );

    final double topLen = math.max(0.0, w - 2.0 * r);
    final double sideLen = math.max(0.0, h - 2.0 * r);
    final double arcLen = (math.pi / 2.0) * r;
    final double total = 2.0 * topLen + 2.0 * sideLen + 4.0 * arcLen;
    if (total <= 0) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final int count = (total / 9.0).round().clamp(8, 240);
    final double pattern = total / count;
    final double dash = pattern * 0.45;
    final double phase = (animation.value * 3.0 * pattern) % pattern;
    final double shift = reverse ? (pattern - phase) : phase;

    double d = shift - pattern;
    while (d < total) {
      final double s = math.max(0.0, d);
      final double e = math.min(total, d + dash);
      if (e > s) {
        _drawPerimeterInterval(canvas, w, h, r, topLen, sideLen, arcLen, s, e, paint);
      }
      d += pattern;
    }
  }

  void _drawPerimeterInterval(
    Canvas canvas,
    double w,
    double h,
    double r,
    double topLen,
    double sideLen,
    double arcLen,
    double s,
    double e,
    Paint paint,
  ) {
    final double b1 = topLen;
    final double b2 = b1 + arcLen;
    final double b3 = b2 + sideLen;
    final double b4 = b3 + arcLen;
    final double b5 = b4 + topLen;
    final double b6 = b5 + arcLen;
    final double b7 = b6 + sideLen;
    final double b8 = b7 + arcLen;

    if (topLen > 0 && s < b1 && e > 0.0) {
      final double o0 = math.max(s, 0.0);
      final double o1 = math.min(e, b1);
      if (o1 > o0) canvas.drawLine(Offset(r + o0, 0.0), Offset(r + o1, 0.0), paint);
    }

    if (r > 0 && s < b2 && e > b1) {
      final double o0 = math.max(s, b1) - b1;
      final double o1 = math.min(e, b2) - b1;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(w - 2.0 * r, 0.0, 2.0 * r, 2.0 * r),
          -math.pi / 2.0 + o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }

    if (sideLen > 0 && s < b3 && e > b2) {
      final double o0 = math.max(s, b2) - b2;
      final double o1 = math.min(e, b3) - b2;
      if (o1 > o0) canvas.drawLine(Offset(w, r + o0), Offset(w, r + o1), paint);
    }

    if (r > 0 && s < b4 && e > b3) {
      final double o0 = math.max(s, b3) - b3;
      final double o1 = math.min(e, b4) - b3;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(w - 2.0 * r, h - 2.0 * r, 2.0 * r, 2.0 * r),
          o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }

    if (topLen > 0 && s < b5 && e > b4) {
      final double o0 = math.max(s, b4) - b4;
      final double o1 = math.min(e, b5) - b4;
      if (o1 > o0) canvas.drawLine(Offset(w - r - o0, h), Offset(w - r - o1, h), paint);
    }

    if (r > 0 && s < b6 && e > b5) {
      final double o0 = math.max(s, b5) - b5;
      final double o1 = math.min(e, b6) - b5;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(0.0, h - 2.0 * r, 2.0 * r, 2.0 * r),
          math.pi / 2.0 + o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }

    if (sideLen > 0 && s < b7 && e > b6) {
      final double o0 = math.max(s, b6) - b6;
      final double o1 = math.min(e, b7) - b6;
      if (o1 > o0) canvas.drawLine(Offset(0.0, h - r - o0), Offset(0.0, h - r - o1), paint);
    }

    if (r > 0 && s < b8 && e > b7) {
      final double o0 = math.max(s, b7) - b7;
      final double o1 = math.min(e, b8) - b7;
      if (o1 > o0) {
        canvas.drawArc(
          Rect.fromLTWH(0.0, 0.0, 2.0 * r, 2.0 * r),
          math.pi + o0 / r,
          (o1 - o0) / r,
          false,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant FastCornerDottedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.baseBorderColor != baseBorderColor ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.reverse != reverse;
  }
}
