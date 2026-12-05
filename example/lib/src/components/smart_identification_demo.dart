import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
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
  static const double _stageHeight = 322.0;

  static const List<_SidStepSpec> _steps = [
    _SidStepSpec(
      target: _SidTarget.openToBtn,
      cursorPos: Offset(58.0, 286.0),
      highlightRect: Rect.fromLTWH(20.0, 272.0, 76.0, 28.0),
      highlightRadius: 14.0,
      badgeLabel: 'ElevatedButton "Open to"',
      caption: 'Buttons are named by their child Text label or Semantics.',
      badgeAbove: true,
    ),
    _SidStepSpec(
      target: _SidTarget.ctaLink,
      cursorPos: Offset(78.0, 234.0),
      highlightRect: Rect.fromLTWH(18.0, 224.0, 128.0, 18.0),
      highlightRadius: 3.0,
      badgeLabel: 'InkWell#profile_cta_link',
      caption: 'Explicit AgentationTarget IDs take highest priority.',
      badgeAbove: true,
    ),
    _SidStepSpec(
      target: _SidTarget.nameHeading,
      cursorPos: Offset(76.0, 143.0),
      highlightRect: Rect.fromLTWH(18.0, 131.0, 130.0, 22.0),
      highlightRadius: 3.0,
      badgeLabel: 'Text "Sanket Kalathiya"',
      caption: 'Text widgets are identified by their displayed content.',
      badgeAbove: false,
    ),
    _SidStepSpec(
      target: _SidTarget.avatar,
      cursorPos: Offset(58.0, 82.0),
      highlightRect: Rect.fromLTWH(20.0, 44.0, 78.0, 78.0),
      highlightRadius: 39.0,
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
      cursorPos: Offset(280.0, 46.0),
      highlightRect: Rect.fromLTWH(0.0, 0.0, 590.0, 96.0),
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
                url: 'localhost:3000/in/sanket-kalathiya',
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
                                      borderRadius: BorderRadius.circular(
                                        activeSpec.highlightRadius,
                                      ),
                                      border: Border.all(
                                        color: const Color(0xFF3B82F6),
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
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: AppColors.textTertiary,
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
          padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 4.5),
          decoration: BoxDecoration(
            color: const Color(0xFF141416),
            borderRadius: BorderRadius.circular(6.0),
            boxShadow: const [
              BoxShadow(
                color: Color(0x38000000),
                blurRadius: 8.0,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            spec.badgeLabel,
            style: const TextStyle(
              fontFamily: AppTypography.fontInter,
              fontFamilyFallback: AppTypography.fontInterFallback,
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              letterSpacing: -0.1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePage() {
    const Color linkedinBlue = Color(0xFF0A66C2);

    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          // Top misty mountain + glowing green sun banner
          const Positioned(
            left: 0.0,
            right: 0.0,
            top: 0.0,
            height: 96.0,
            child: CustomPaint(painter: _MountainSunriseBannerPainter()),
          ),

          // Top-right banner edit circle button
          Positioned(
            right: 17.0,
            top: 14.0,
            width: 26.0,
            height: 26.0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 4.0,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: const Icon(
                Icons.edit_outlined,
                size: 13.0,
                color: Color(0xFF334155),
              ),
            ),
          ),

          // Avatar overlapping banner
          Positioned(
            left: 20.0,
            top: 44.0,
            width: 78.0,
            height: 78.0,
            child: Container(
              padding: const EdgeInsets.all(3.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 6.0,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const ClipOval(
                child: CustomPaint(painter: _ProfileAvatarPainter()),
              ),
            ),
          ),

          // Right profile edit icon below banner
          const Positioned(
            right: 22.0,
            top: 108.0,
            child: Icon(
              Icons.edit_outlined,
              size: 15.0,
              color: Color(0xFF475569),
            ),
          ),

          // Name + Verified badge + Pronouns
          const Positioned(
            left: 20.0,
            top: 132.0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Sanket Kalathiya',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF191919),
                    height: 1.25,
                  ),
                ),
                SizedBox(width: 6.0),
                Icon(
                  Icons.verified_user_outlined,
                  size: 14.0,
                  color: Color(0xFF4B5563),
                ),
                SizedBox(width: 5.0),
                Text(
                  'He/Him',
                  style: TextStyle(
                    fontSize: 11.0,
                    color: Color(0xFF666666),
                  ),
                ),
              ],
            ),
          ),

          // Headline (3 crisp lines matching screenshot)
          const Positioned(
            left: 20.0,
            right: 20.0,
            top: 157.0,
            child: Text(
              'Software Engineer & Architecture Specialist | 7+ Years Turning\n'
              'Complex Problems into Scalable Systems | AI Engineering •\n'
              'Intelligent Products | Performance & Open Source Builder',
              style: TextStyle(
                fontSize: 10.5,
                height: 1.38,
                color: Color(0xFF1F2937),
              ),
            ),
          ),

          // Location · Contact info
          const Positioned(
            left: 20.0,
            top: 206.0,
            child: Row(
              children: [
                Text(
                  'Gujarat, India  ·  ',
                  style: TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF666666),
                  ),
                ),
                Text(
                  'Contact info',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: linkedinBlue,
                  ),
                ),
              ],
            ),
          ),

          // Learn more about me ↗
          const Positioned(
            left: 20.0,
            top: 226.0,
            child: Row(
              children: [
                Text(
                  'Learn more about me',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: linkedinBlue,
                  ),
                ),
                SizedBox(width: 4.0),
                Icon(
                  Icons.open_in_new_rounded,
                  size: 11.5,
                  color: linkedinBlue,
                ),
              ],
            ),
          ),

          // Followers · Connections
          const Positioned(
            left: 20.0,
            top: 247.0,
            child: Row(
              children: [
                Text(
                  '2,985 followers',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: linkedinBlue,
                  ),
                ),
                Text(
                  '  ·  ',
                  style: TextStyle(fontSize: 10.5, color: Color(0xFF666666)),
                ),
                Text(
                  '500+ connections',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: linkedinBlue,
                  ),
                ),
              ],
            ),
          ),

          // Action buttons row
          Positioned(
            left: 20.0,
            top: 272.0,
            child: Row(
              children: [
                Container(
                  width: 76.0,
                  height: 28.0,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: linkedinBlue,
                    borderRadius: BorderRadius.circular(14.0),
                  ),
                  child: const Text(
                    'Open to',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                Container(
                  height: 28.0,
                  padding: const EdgeInsets.symmetric(horizontal: 13.0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.0),
                    border: Border.all(color: linkedinBlue, width: 1.2),
                  ),
                  child: const Text(
                    'Add section',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: linkedinBlue,
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                Container(
                  height: 28.0,
                  padding: const EdgeInsets.symmetric(horizontal: 13.0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.0),
                    border: Border.all(color: linkedinBlue, width: 1.2),
                  ),
                  child: const Text(
                    'Enhance profile',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: linkedinBlue,
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                Container(
                  width: 28.0,
                  height: 28.0,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF4B5563),
                      width: 1.1,
                    ),
                  ),
                  child: const Icon(
                    Icons.more_horiz,
                    size: 14.0,
                    color: Color(0xFF374151),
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
      ..color = Colors.black
      ..strokeWidth = 1.25;
    final cx = size.width / 2.0;
    final cy = size.height / 2.0;
    canvas.drawLine(Offset(cx, 0.0), Offset(cx, size.height), paint);
    canvas.drawLine(Offset(0.0, cy), Offset(size.width, cy), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MountainSunriseBannerPainter extends CustomPainter {
  const _MountainSunriseBannerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Sky gradient
    final skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFEDF5FC), Color(0xFFDAE9F6)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), skyPaint);

    // Glowing pastel green sunrise dome in upper center
    final sunCenter = Offset(w * 0.50, h * 0.62);
    final sunPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF6EE77B),
          const Color(0xFFA7F3AC).withValues(alpha: 0.72),
          const Color(0xFFDAE9F6).withValues(alpha: 0.0),
        ],
        stops: const [0.25, 0.72, 1.0],
      ).createShader(Rect.fromCircle(center: sunCenter, radius: 66.0));
    canvas.drawCircle(sunCenter, 66.0, sunPaint);

    // Distant mountain layer
    final backMountain = Path()
      ..moveTo(0, h * 0.72)
      ..lineTo(w * 0.16, h * 0.56)
      ..lineTo(w * 0.34, h * 0.68)
      ..lineTo(w * 0.50, h * 0.48)
      ..lineTo(w * 0.66, h * 0.66)
      ..lineTo(w * 0.84, h * 0.52)
      ..lineTo(w, h * 0.64)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      backMountain,
      Paint()..color = const Color(0xFFBDD4EA).withValues(alpha: 0.75),
    );

    // Foreground ridge layer
    final frontMountain = Path()
      ..moveTo(0, h * 0.84)
      ..quadraticBezierTo(w * 0.22, h * 0.62, w * 0.44, h * 0.82)
      ..quadraticBezierTo(w * 0.72, h * 0.65, w, h * 0.80)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      frontMountain,
      Paint()..color = const Color(0xFFE4EFF9),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ProfileAvatarPainter extends CustomPainter {
  const _ProfileAvatarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Warm indoor wall backdrop
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = const Color(0xFFE9DFD3),
    );

    // Soft plant accent on bottom-left
    canvas.drawCircle(
      Offset(w * 0.12, h * 0.76),
      w * 0.18,
      Paint()..color = const Color(0xFF6B7F46).withValues(alpha: 0.45),
    );

    // Dark navy polo shirt shoulders
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.94),
        width: w * 0.76,
        height: h * 0.48,
      ),
      Paint()..color = const Color(0xFF1F2937),
    );

    // Neck
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.68),
        width: w * 0.22,
        height: h * 0.18,
      ),
      Paint()..color = const Color(0xFFD99B6C),
    );

    // Face
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.47),
        width: w * 0.42,
        height: h * 0.48,
      ),
      Paint()..color = const Color(0xFFE2A87C),
    );

    // Beard & mustache contour
    final beard = Path()
      ..moveTo(w * 0.30, h * 0.50)
      ..quadraticBezierTo(w * 0.32, h * 0.72, w * 0.50, h * 0.73)
      ..quadraticBezierTo(w * 0.68, h * 0.72, w * 0.70, h * 0.50)
      ..quadraticBezierTo(w * 0.63, h * 0.62, w * 0.50, h * 0.63)
      ..quadraticBezierTo(w * 0.37, h * 0.62, w * 0.30, h * 0.50)
      ..close();
    canvas.drawPath(beard, Paint()..color = const Color(0xFF1E1B18));

    // Short dark textured hair
    final hair = Path()
      ..moveTo(w * 0.28, h * 0.44)
      ..quadraticBezierTo(w * 0.28, h * 0.20, w * 0.50, h * 0.20)
      ..quadraticBezierTo(w * 0.72, h * 0.20, w * 0.72, h * 0.44)
      ..quadraticBezierTo(w * 0.62, h * 0.33, w * 0.50, h * 0.34)
      ..quadraticBezierTo(w * 0.37, h * 0.34, w * 0.28, h * 0.44)
      ..close();
    canvas.drawPath(hair, Paint()..color = const Color(0xFF181615));

    // Eyes & smile
    final eyePaint = Paint()..color = const Color(0xFF181615);
    canvas.drawCircle(Offset(w * 0.42, h * 0.46), w * 0.024, eyePaint);
    canvas.drawCircle(Offset(w * 0.58, h * 0.46), w * 0.024, eyePaint);

    final smilePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.57),
        width: w * 0.14,
        height: h * 0.06,
      ),
      0.15,
      math.pi - 0.3,
      false,
      smilePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
