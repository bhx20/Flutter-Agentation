import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import 'browser_window_frame.dart';

class _RddStepSpec {
  const _RddStepSpec({
    required this.highlightRect,
    required this.highlightRadius,
    required this.components,
    required this.caption,
    this.badgeBelow = true,
  });

  final Rect highlightRect;
  final double highlightRadius;
  final List<String> components;
  final String caption;
  final bool badgeBelow;
}

class _RddFrame {
  const _RddFrame({
    required this.cursor,
    required this.activeIndex,
    required this.showLabel,
    required this.caption,
  });

  final Offset cursor;
  final int? activeIndex;
  final bool showLabel;
  final String caption;
}

/// Animated dashboard mockup demonstrating Flutter Agentation's automatic
/// widget hierarchy detection (`ElementInspector` & `WidgetPathResolver`).
class FlutterDetectionDemo extends StatefulWidget {
  const FlutterDetectionDemo({super.key});

  @override
  State<FlutterDetectionDemo> createState() => _FlutterDetectionDemoState();
}

class _FlutterDetectionDemoState extends State<FlutterDetectionDemo>
    with SingleTickerProviderStateMixin {
  static const double _designWidth = 590.0;
  static const double _stageHeight = 236.0;

  static const List<_RddStepSpec> _steps = [
    _RddStepSpec(
      highlightRect: Rect.fromLTWH(524.0, 10.0, 50.0, 26.0),
      highlightRadius: 6.0,
      components: ['MyApp', 'Header', 'ElevatedButton'],
      caption: 'Hover over any widget to see its Flutter component hierarchy.',
      badgeBelow: true,
    ),
    _RddStepSpec(
      highlightRect: Rect.fromLTWH(56.0, 16.0, 56.0, 14.0),
      highlightRadius: 6.0,
      components: ['MyApp', 'Header', 'NavLink'],
      caption: 'Navigate through components to understand UI structure.',
      badgeBelow: true,
    ),
    _RddStepSpec(
      highlightRect: Rect.fromLTWH(16.0, 62.0, 82.0, 28.0),
      highlightRadius: 6.0,
      components: ['MyApp', 'Sidebar', 'MenuItem'],
      caption: 'Sidebar items show their own widget ancestry.',
      badgeBelow: true,
    ),
    _RddStepSpec(
      highlightRect: Rect.fromLTWH(112.0, 62.0, 462.0, 60.0),
      highlightRadius: 8.0,
      components: ['MyApp', 'Dashboard', 'MetricCard'],
      caption: 'Dashboard cards are detected with their full widget path.',
      badgeBelow: true,
    ),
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

  _RddFrame _evaluate(double t) {
    final int count = _steps.length;
    final double scaled = (t * count).clamp(0.0, count - 0.0001);
    final int idx = scaled.floor();
    final double local = scaled - idx;

    final _RddStepSpec cur = _steps[idx];
    final _RddStepSpec prev = _steps[(idx - 1 + count) % count];

    final Offset cursor;
    if (local < 0.24) {
      final double moveT = Curves.easeOutCubic.transform(local / 0.24);
      cursor = Offset.lerp(
        prev.highlightRect.center,
        cur.highlightRect.center,
        moveT,
      )!;
    } else {
      cursor = cur.highlightRect.center;
    }

    final bool active = local >= 0.24 && local < 0.92;
    return _RddFrame(
      cursor: cursor,
      activeIndex: active ? idx : null,
      showLabel: active,
      caption: cur.caption,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final frame = _evaluate(_controller.value);
        final _RddStepSpec? activeSpec =
            frame.activeIndex != null ? _steps[frame.activeIndex!] : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectionContainer.disabled(
              child: BrowserWindowFrame(
                url: AppStrings.demoDashboardUrl,
                margin: AppInsets.none,
                bodyPadding: AppInsets.none,
                bodyColor: AppColors.demoCanvasWarm,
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
                            // 1. Faux dashboard skeleton layout
                            _buildDashboardSkeleton(),

                            // 2. Blue hover border on active component
                            if (activeSpec != null)
                              Positioned.fromRect(
                                rect: activeSpec.highlightRect,
                                child: IgnorePointer(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.demoSkyBlue
                                          .withValues(alpha: 0.05),
                                      borderRadius: AppRadii.circular(
                                        activeSpec.highlightRadius,
                                      ),
                                      border: Border.all(
                                        color: AppColors.demoSkyBlue,
                                        width: 1.8,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            // 3. Component hierarchy tooltip badge (<MyApp> <Header> <NavLink>)
                            if (frame.showLabel && activeSpec != null)
                              _buildHierarchyBadge(activeSpec),

                            // 4. Crosshair cursor
                            Positioned(
                              left: frame.cursor.dx - 8.5,
                              top: frame.cursor.dy - 8.5,
                              child: IgnorePointer(
                                child: CustomPaint(
                                  size: const Size(17.0, 17.0),
                                  painter: _RddCrosshairPainter(),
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
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: SizedBox(
                key: ValueKey<String>(frame.caption),
                width: double.infinity,
                child: Text(
                  frame.caption,
                  style: AppTypography.bodySmallTertiary.copyWith(
                    fontSize: 12.5,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHierarchyBadge(_RddStepSpec spec) {
    final Rect r = spec.highlightRect;
    final String joined = spec.components.map((c) => '<$c>').join(' ');
    final double approxWidth = (joined.length * 6.5 + 22.0).clamp(110.0, 290.0);
    final double left = (r.center.dx - approxWidth / 2.0)
        .clamp(12.0, _designWidth - approxWidth - 12.0);
    final double top = spec.badgeBelow
        ? math.min(_stageHeight - 32.0, r.bottom + 9.0)
        : math.max(8.0, r.top - 30.0);

    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          padding: AppInsets.h10v5,
          decoration: BoxDecoration(
            color: AppColors.demoDarkCard,
            borderRadius: AppRadii.rounded7,
            boxShadow: const [
              BoxShadow(
                color: AppColors.black22,
                blurRadius: 8.0,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: RichText(
            text: TextSpan(
              style: AppTypography.demoMiniSans.copyWith(
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
              ),
              children: [
                for (int i = 0; i < spec.components.length; i++) ...[
                  if (i > 0) const TextSpan(text: '  '),
                  TextSpan(
                    text: '<',
                    style: AppTypography.demoMiniSans.copyWith(
                      fontSize: 10.5,
                      color: AppColors.white.withValues(alpha: 0.45),
                    ),
                  ),
                  TextSpan(
                    text: spec.components[i],
                    style: AppTypography.demoMiniSans.copyWith(
                      fontSize: 10.5,
                      color: AppColors.white,
                    ),
                  ),
                  TextSpan(
                    text: '>',
                    style: AppTypography.demoMiniSans.copyWith(
                      fontSize: 10.5,
                      color: AppColors.white.withValues(alpha: 0.45),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardSkeleton() {
    return Container(
      color: AppColors.demoCanvasWarm,
      child: Column(
        children: [
          // Header bar
          Container(
            height: 46.0,
            padding: AppInsets.h16,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border(
                bottom: BorderSide(color: AppColors.black.withValues(alpha: 0.06)),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: const BoxDecoration(
                    borderRadius: AppRadii.rounded6,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.demoIndigo, AppColors.accentPurple],
                    ),
                  ),
                ),
                AppDimensions.w20,
                Container(
                  width: 48.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: AppColors.demoIndigo.withValues(alpha: 0.25),
                    borderRadius: AppRadii.rounded4,
                  ),
                ),
                AppDimensions.w12,
                Container(
                  width: 48.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.08),
                    borderRadius: AppRadii.rounded4,
                  ),
                ),
                AppDimensions.w12,
                Container(
                  width: 48.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.08),
                    borderRadius: AppRadii.rounded4,
                  ),
                ),
                const Spacer(),
                Container(
                  width: 50.0,
                  height: 26.0,
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.06),
                    borderRadius: AppRadii.rounded6,
                  ),
                ),
              ],
            ),
          ),

          // Body area: sidebar + main cards
          Expanded(
            child: Padding(
              padding: AppInsets.all16,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 82.0,
                    child: Column(
                      children: [
                        _skeletonRect(height: 28.0, radius: AppRadii.rounded6),
                        AppDimensions.h8,
                        _skeletonRect(height: 28.0, radius: AppRadii.rounded6),
                        AppDimensions.h8,
                        _skeletonRect(height: 28.0, radius: AppRadii.rounded6),
                      ],
                    ),
                  ),
                  AppDimensions.w14,
                  Expanded(
                    child: Column(
                      children: [
                        _skeletonRect(height: 60.0, radius: AppRadii.rounded8),
                        AppDimensions.h12,
                        _skeletonRect(height: 60.0, radius: AppRadii.rounded8),
                      ],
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

  Widget _skeletonRect({required double height, required BorderRadius radius}) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: radius,
        border: Border.all(color: AppColors.black.withValues(alpha: 0.05)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black03,
            blurRadius: 4.0,
            offset: Offset(0, 1),
          ),
        ],
      ),
    );
  }
}

class _RddCrosshairPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.black
      ..strokeWidth = 1.25;
    final cx = size.width / 2.0;
    final cy = size.height / 2.0;
    canvas.drawLine(Offset(cx, 0.0), Offset(cx, size.height), p);
    canvas.drawLine(Offset(0.0, cy), Offset(size.width, cy), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
