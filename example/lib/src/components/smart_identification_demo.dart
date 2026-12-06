import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import 'browser_window_frame.dart';

enum _SidTarget { banner, avatar, openToBtn, nameHeading, ctaLink, editBtn }

class _SidStepSpec {
  const _SidStepSpec({
    required this.target,
    required this.cursorPos,
    required this.highlightRect,
    required this.highlightRadius,
    required this.badgeLabel,
    required this.caption,
    this.badgeAbove = true,
  });

  final _SidTarget target;
  final Offset cursorPos;
  final Rect highlightRect;
  final double highlightRadius;
  final String badgeLabel;
  final String caption;
  final bool badgeAbove;
}

class _SidAnimationFrame {
  const _SidAnimationFrame({
    required this.cursor,
    required this.activeTarget,
    required this.showBadge,
    required this.caption,
  });

  final Offset cursor;
  final _SidTarget? activeTarget;
  final bool showBadge;
  final String caption;
}

/// Animated profile mockup demonstrating Flutter Agentation's Smart Identification
/// (`WidgetIdentityResolver`) across buttons, links, text, images, icons, and containers.
class SmartIdentificationDemo extends StatefulWidget {
  const SmartIdentificationDemo({super.key});

  @override
  State<SmartIdentificationDemo> createState() =>
      _SmartIdentificationDemoState();
}

class _SmartIdentificationDemoState extends State<SmartIdentificationDemo>
    with SingleTickerProviderStateMixin {
  static const double _designWidth = 590.0;
  static const double _stageHeight = 338.0;

  static const List<_SidStepSpec> _steps = [
    _SidStepSpec(
      target: _SidTarget.openToBtn,
      cursorPos: Offset(68.0, 304.0),
      highlightRect: Rect.fromLTWH(20.0, 290.0, 96.0, 28.0),
      highlightRadius: 14.0,
      badgeLabel: 'ElevatedButton "View GitHub"',
      caption: 'Buttons are named by their child Text label or Semantics.',
      badgeAbove: true,
    ),
    _SidStepSpec(
      target: _SidTarget.ctaLink,
      cursorPos: Offset(164.0, 269.0),
      highlightRect: Rect.fromLTWH(76.0, 260.0, 178.0, 18.0),
      highlightRadius: 3.0,
      badgeLabel: 'InkWell#featured_project_link',
      caption: 'Explicit AgentationTarget IDs take highest priority.',
      badgeAbove: true,
    ),
    _SidStepSpec(
      target: _SidTarget.nameHeading,
      cursorPos: Offset(76.0, 197.0),
      highlightRect: Rect.fromLTWH(18.0, 185.0, 130.0, 22.0),
      highlightRadius: 3.0,
      badgeLabel: 'Text "Sanket Kalathiya"',
      caption: 'Text widgets are identified by their displayed content.',
      badgeAbove: false,
    ),
    _SidStepSpec(
      target: _SidTarget.avatar,
      cursorPos: Offset(68.0, 130.0),
      highlightRect: Rect.fromLTWH(20.0, 82.0, 96.0, 96.0),
      highlightRadius: 48.0,
      badgeLabel: 'Image[semantic="sanket_avatar"]',
      caption: 'Images and avatars use Semantics labels, asset paths, or Keys.',
      badgeAbove: true,
    ),
    _SidStepSpec(
      target: _SidTarget.editBtn,
      cursorPos: Offset(560.0, 27.0),
      highlightRect: Rect.fromLTWH(547.0, 14.0, 26.0, 26.0),
      highlightRadius: 13.0,
      badgeLabel: 'IconButton "Edit banner"',
      caption: 'IconButtons resolve from tooltip or Semantics labels.',
      badgeAbove: false,
    ),
    _SidStepSpec(
      target: _SidTarget.banner,
      cursorPos: Offset(280.0, 70.0),
      highlightRect: Rect.fromLTWH(0.0, 0.0, 590.0, 148.0),
      highlightRadius: 0.0,
      badgeLabel: 'Container[cover_banner]',
      caption: 'Containers use developer Keys or parent widget class names.',
      badgeAbove: false,
    ),
  ];

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 12600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  _SidAnimationFrame _evaluate(double t) {
    final int count = _steps.length;
    final double scaled = (t * count).clamp(0.0, count - 0.0001);
    final int idx = scaled.floor();
    final double local = scaled - idx;

    final _SidStepSpec cur = _steps[idx];
    final _SidStepSpec prev = _steps[(idx - 1 + count) % count];

    final Offset cursor;
    if (local < 0.24) {
      final double moveT = Curves.easeOutCubic.transform(local / 0.24);
      cursor = Offset.lerp(prev.cursorPos, cur.cursorPos, moveT)!;
    } else {
      cursor = cur.cursorPos;
    }

    final bool active = local >= 0.24 && local < 0.94;
    return _SidAnimationFrame(
      cursor: cursor,
      activeTarget: active ? cur.target : null,
      showBadge: active,
      caption: cur.caption,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final _SidAnimationFrame frame = _evaluate(_controller.value);
        final _SidStepSpec? activeSpec = frame.activeTarget == null
            ? null
            : _steps.firstWhere((s) => s.target == frame.activeTarget);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectionContainer.disabled(
              child: BrowserWindowFrame(
                url: AppStrings.demoProfileUrl,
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
                            // 1. Profile Layout
                            _buildProfilePage(),

                            // 2. Blue hover highlight outline
                            if (activeSpec != null)
                              Positioned.fromRect(
                                rect: activeSpec.highlightRect,
                                child: IgnorePointer(
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 140),
                                    decoration: BoxDecoration(
                                      color: AppColors.accentBlue
                                          .withValues(alpha: 0.05),
                                      borderRadius: AppRadii.circular(
                                        activeSpec.highlightRadius,
                                      ),
                                      border: Border.all(
                                        color: AppColors.demoBrightBlue,
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            // 3. Floating dark smart identifier pill
                            if (frame.showBadge && activeSpec != null)
                              _buildIdentifierTooltip(activeSpec),

                            // 4. Crosshair cursor
                            Positioned(
                              left: frame.cursor.dx - 8.5,
                              top: frame.cursor.dy - 8.5,
                              child: IgnorePointer(
                                child: SizedBox(
                                  width: 17.0,
                                  height: 17.0,
                                  child: CustomPaint(
                                    painter: _CrosshairCursorPainter(),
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

  Widget _buildIdentifierTooltip(_SidStepSpec spec) {
    final Rect r = spec.highlightRect;
    final double approxWidth = (spec.badgeLabel.length * 6.6 + 20.0).clamp(
      96.0,
      260.0,
    );
    final double left = (r.center.dx - approxWidth / 2.0)
        .clamp(12.0, _designWidth - approxWidth - 12.0);
    final double top = spec.badgeAbove
        ? math.max(8.0, r.top - 29.0)
        : math.min(_stageHeight - 30.0, r.bottom + 8.0);

    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          padding: AppInsets.h9v4,
          decoration: BoxDecoration(
            color: AppColors.demoDarkCard,
            borderRadius: AppRadii.rounded6,
            boxShadow: const [
              BoxShadow(
                color: AppColors.black22,
                blurRadius: 8.0,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            spec.badgeLabel,
            style: AppTypography.demoMiniSans.copyWith(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
              letterSpacing: -0.1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePage() {
    const Color linkedinBlue = AppColors.demoLinkedinBlue;

    return Container(
      color: AppColors.white,
      child: Stack(
        children: [
          // Top cover image from assets (4:1 banner framing so white fade meets card cleanly)
          Positioned(
            left: 0.0,
            right: 0.0,
            top: 0.0,
            height: 148.0,
            child: Image.asset(
              'assets/cover image.png',
              fit: BoxFit.cover,
              alignment: const Alignment(0.0, 0.30),
              filterQuality: FilterQuality.high,
              isAntiAlias: true,
            ),
          ),

          // Top-right banner edit circle button
          Positioned(
            right: 17.0,
            top: 14.0,
            width: 26.0,
            height: 26.0,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.92),
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.black08,
                    blurRadius: 4.0,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: const Icon(
                Icons.edit_outlined,
                size: AppDimensions.d13,
                color: AppColors.textCodeDark,
              ),
            ),
          ),

          // Avatar overlapping banner with clean crisp white LinkedIn border
          Positioned(
            left: 20.0,
            top: 82.0,
            width: 96.0,
            height: 96.0,
            child: Container(
              padding: AppInsets.all4,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Transform.scale(
                  scale: 1.15,
                  alignment: const Alignment(0.0, -0.25),
                  child: Image.asset(
                    'assets/profile.png',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0.0, -0.25),
                    filterQuality: FilterQuality.high,
                    isAntiAlias: true,
                  ),
                ),
              ),
            ),
          ),

          // Right profile edit icon below banner
          const Positioned(
            right: 22.0,
            top: 162.0,
            child: Icon(
              Icons.edit_outlined,
              size: AppDimensions.d15,
              color: AppColors.textSecondary,
            ),
          ),

          // Name + Verified badge + Pronouns
          Positioned(
            left: 20.0,
            top: 186.0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  AppStrings.demoProfileName,
                  style: AppTypography.cardTitle.copyWith(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: AppColors.demoDarkCharcoal,
                    height: 1.25,
                    letterSpacing: 0,
                  ),
                ),
                AppDimensions.w6,
                const Icon(
                  Icons.verified_user_outlined,
                  size: AppDimensions.d14,
                  color: AppColors.demoGray600,
                ),
                AppDimensions.w5,
                Text(
                  AppStrings.demoProfilePronouns,
                  style: AppTypography.microTertiary.copyWith(
                    fontSize: 11.0,
                    color: AppColors.demoGray500,
                  ),
                ),
              ],
            ),
          ),

          // Headline (3 crisp lines matching screenshot)
          Positioned(
            left: 20.0,
            right: 20.0,
            top: 211.0,
            child: Text(
              AppStrings.demoProfileHeadline,
              style: AppTypography.demoMiniSans.copyWith(
                fontSize: 10.5,
                height: 1.38,
                color: AppColors.demoGray800,
              ),
            ),
          ),

          // Featured open-source project link
          Positioned(
            left: 20.0,
            top: 262.0,
            child: Row(
              children: [
                Text(
                  AppStrings.demoProfileBuilding,
                  style: AppTypography.microTertiary.copyWith(
                    fontSize: 10.5,
                    color: AppColors.slateMuted,
                  ),
                ),
                Text(
                  AppStrings.demoProfileProject,
                  style: AppTypography.microTertiary.copyWith(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: linkedinBlue,
                  ),
                ),
                AppDimensions.w4,
                const Icon(
                  Icons.open_in_new_rounded,
                  size: 11.5,
                  color: linkedinBlue,
                ),
              ],
            ),
          ),

          // Action buttons row
          Positioned(
            left: 20.0,
            top: 290.0,
            child: Row(
              children: [
                Container(
                  width: 96.0,
                  height: 28.0,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: linkedinBlue,
                    borderRadius: AppRadii.rounded14,
                  ),
                  child: Text(
                    AppStrings.demoProfileActionGithub,
                    style: AppTypography.buttonSmall.copyWith(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ),
                AppDimensions.w8,
                Container(
                  height: 28.0,
                  padding: AppInsets.h13,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: AppRadii.rounded14,
                    border: Border.all(color: linkedinBlue, width: 1.2),
                  ),
                  child: Text(
                    AppStrings.demoProfileActionDocs,
                    style: AppTypography.buttonSmall.copyWith(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: linkedinBlue,
                    ),
                  ),
                ),
                AppDimensions.w8,
                Container(
                  height: 28.0,
                  padding: AppInsets.h13,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: AppRadii.rounded14,
                    border: Border.all(
                      color: AppColors.borderMedium,
                      width: 1.1,
                    ),
                  ),
                  child: Text(
                    AppStrings.demoProfileActionCopy,
                    style: AppTypography.buttonSmall.copyWith(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.slateText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CrosshairCursorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.black
      ..strokeWidth = 1.25;
    final cx = size.width / 2.0;
    final cy = size.height / 2.0;
    canvas.drawLine(Offset(cx, 0.0), Offset(cx, size.height), paint);
    canvas.drawLine(Offset(0.0, cy), Offset(size.width, cy), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
