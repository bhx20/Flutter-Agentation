import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

/// Pixel-perfect vector icons specific to the Agentation example showcase and mockups.
class AppIcons {
  const AppIcons._();

  /// Lock icon matching upstream Agentation URL bar security badge.
  static Widget lock({double size = 14.0, Color color = AppColors.textWhite}) {
    return CustomPaint(
      size: Size(size, size),
      painter: _LockIconPainter(color: color),
    );
  }

  /// Right-pointing forward arrow icon matching modern UI action buttons.
  static Widget arrowRight({double size = 14.0, Color color = AppColors.textWhite}) {
    return CustomPaint(
      size: Size(size, size),
      painter: _ArrowRightIconPainter(color: color),
    );
  }

  /// Minimal GitHub Octocat outline mark matching `agentation.com` sidebar footer.
  static Widget github({
    double size = AppDimensions.d12,
    Color color = AppColors.black20,
  }) {
    return CustomPaint(
      size: Size(size, size),
      painter: _GitHubIconPainter(color: color),
    );
  }

  /// Linux Tux penguin silhouette mark for supported-platform pills.
  static Widget linux({
    double size = AppDimensions.d14,
    Color color = AppColors.platformLinuxCoat,
    Color accentColor = AppColors.platformLinuxAccent,
  }) {
    return CustomPaint(
      size: Size(size, size),
      painter: _LinuxTuxPainter(color: color, accentColor: accentColor),
    );
  }

  /// macOS Finder smiling face icon for supported-platform pills.
  static Widget macFinder({
    double size = AppDimensions.d14,
    Color color = AppColors.platformApple,
    Color leftColor = AppColors.platformMacFinderBlue,
    Color rightColor = AppColors.platformMacFinderLight,
  }) {
    return CustomPaint(
      size: Size(size, size),
      painter: _MacFinderPainter(
        color: color,
        leftColor: leftColor,
        rightColor: rightColor,
      ),
    );
  }
}

class _LockIconPainter extends CustomPainter {
  const _LockIconPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final scale = size.width / 16.0;
    canvas.save();
    canvas.scale(scale);

    // Shackle arch
    final shackle = Path()
      ..moveTo(5.5, 7.5)
      ..lineTo(5.5, 5.0)
      ..arcToPoint(const Offset(10.5, 5.0), radius: const Radius.circular(2.5))
      ..lineTo(10.5, 7.5);
    canvas.drawPath(shackle, strokePaint);

    // Lock body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3.5, 7.5, 9.0, 6.5),
        const Radius.circular(1.5),
      ),
      strokePaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(_LockIconPainter oldDelegate) => oldDelegate.color != color;
}

class _ArrowRightIconPainter extends CustomPainter {
  const _ArrowRightIconPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final scale = size.width / 16.0;
    canvas.save();
    canvas.scale(scale);

    // Stem horizontal line from (3.0, 8.0) to (12.5, 8.0)
    canvas.drawLine(const Offset(3.0, 8.0), const Offset(12.5, 8.0), strokePaint);

    // Arrowhead chevron
    final head = Path()
      ..moveTo(8.5, 4.0)
      ..lineTo(12.5, 8.0)
      ..lineTo(8.5, 12.0);
    canvas.drawPath(head, strokePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_ArrowRightIconPainter oldDelegate) => oldDelegate.color != color;
}

class _GitHubIconPainter extends CustomPainter {
  const _GitHubIconPainter({required this.color});

  final Color color;

  static const String _svgPath =
      'M6.71356 13.6687C6.71354 13.5709 6.69203 13.4744 6.65053 13.3858C6.60903 13.2973 6.54857 13.219 6.47343 13.1564C6.3983 13.0939 6.31032 13.0486 6.21574 13.0238C6.12115 12.9991 6.02228 12.9954 5.92613 13.0131C5.0534 13.1733 3.95152 13.1974 3.65855 12.3744C3.40308 11.7371 2.97993 11.1808 2.43394 10.7644C2.39498 10.7432 2.35785 10.7189 2.32294 10.6915C2.27515 10.5655 2.19028 10.4569 2.07951 10.38C1.96875 10.3032 1.83729 10.2618 1.70249 10.2612H1.69924C1.52297 10.2611 1.35386 10.3309 1.22891 10.4552C1.10397 10.5796 1.03337 10.7483 1.03257 10.9246C1.02996 11.4682 1.57324 11.8165 1.79364 11.9344C2.05353 12.1955 2.26241 12.5028 2.40952 12.8406C2.65236 13.5229 3.35809 14.5581 5.38674 14.4246C5.3874 14.448 5.38804 14.4702 5.38836 14.4904L5.39129 14.6687C5.39129 14.8456 5.46153 15.0151 5.58655 15.1402C5.71158 15.2652 5.88115 15.3354 6.05796 15.3354C6.23477 15.3354 6.40434 15.2652 6.52936 15.1402C6.65439 15.0151 6.72463 14.8456 6.72463 14.6687L6.72137 14.4565C6.71812 14.3302 6.71356 14.1472 6.71356 13.6687ZM13.8249 3.58471C13.8461 3.50137 13.8669 3.40893 13.8851 3.30476C13.9929 2.56182 13.8989 1.80355 13.613 1.10943C13.5769 1.01894 13.5215 0.937432 13.4505 0.870629C13.3796 0.803826 13.295 0.753341 13.2025 0.722714C12.9652 0.642634 12.0889 0.48508 10.4131 1.55605C9.02014 1.22824 7.57009 1.22824 6.17711 1.55605C4.50816 0.500767 3.63641 0.643967 3.40138 0.719487C3.30663 0.748874 3.21965 0.799091 3.14682 0.866459C3.07399 0.933826 3.01716 1.01664 2.98048 1.10882C2.68869 1.81627 2.59571 2.59 2.7116 3.34645C2.72789 3.43173 2.74546 3.51051 2.76369 3.58277C2.21141 4.3184 1.91723 5.21568 1.92678 6.13551C1.92498 6.34073 1.93443 6.5459 1.9551 6.75009C2.17777 9.81845 4.17776 10.7397 5.5713 11.0561C5.54234 11.1394 5.51597 11.2286 5.49253 11.323C5.45076 11.4945 5.47871 11.6756 5.57026 11.8266C5.66182 11.9775 5.80949 12.086 5.98091 12.1283C6.15233 12.1705 6.3335 12.143 6.4847 12.0519C6.63589 11.9607 6.74477 11.8133 6.78745 11.642C6.82987 11.4199 6.9386 11.2158 7.09931 11.0567C7.19648 10.9717 7.26683 10.8602 7.30181 10.7359C7.33679 10.6115 7.33488 10.4797 7.29632 10.3565C7.25777 10.2332 7.18422 10.1238 7.08463 10.0416C6.98504 9.95937 6.8637 9.90785 6.73537 9.89332C4.43264 9.6303 3.43296 8.69215 3.28257 6.6277C3.26591 6.46419 3.25841 6.29987 3.26011 6.13551C3.24942 5.47995 3.466 4.8409 3.87306 4.32692C3.91397 4.27334 3.95753 4.22184 4.0036 4.17262C4.08522 4.08129 4.1401 3.96923 4.16221 3.84876C4.18432 3.72828 4.1728 3.60404 4.12893 3.48968C4.08396 3.36937 4.04933 3.24543 4.02542 3.11923C3.97111 2.76038 3.98892 2.39429 4.07782 2.04241C4.65724 2.20606 5.20256 2.47243 5.68782 2.82886C5.76806 2.88231 5.85887 2.91788 5.95407 2.93316C6.04927 2.94843 6.14664 2.94306 6.23958 2.91741C7.58698 2.55174 9.00752 2.55197 10.3548 2.91807C10.4483 2.9437 10.5461 2.94877 10.6417 2.93292C10.7373 2.91707 10.8283 2.88069 10.9085 2.82628C11.3915 2.46837 11.9345 2.19961 12.512 2.03266C12.6005 2.3761 12.6203 2.73363 12.5703 3.08474C12.5462 3.2231 12.5084 3.35874 12.4577 3.48969C12.4138 3.60406 12.4023 3.72829 12.4244 3.84877C12.4465 3.96925 12.5014 4.0813 12.583 4.17263C12.6344 4.23057 12.6859 4.29307 12.7321 4.35167C13.1363 4.85695 13.3492 5.48865 13.3334 6.13551C13.3346 6.30858 13.3262 6.48159 13.3083 6.65373C13.1615 8.69084 12.1579 9.62965 9.84442 9.89331C9.71606 9.90793 9.59471 9.95953 9.49513 10.0418C9.39555 10.1241 9.32203 10.2336 9.28351 10.3569C9.24499 10.4802 9.24313 10.6121 9.27816 10.7365C9.31319 10.8608 9.38359 10.9723 9.48081 11.0574C9.64657 11.2207 9.75553 11.433 9.79169 11.6628C9.83674 11.8413 9.85743 12.0251 9.85321 12.2091V13.7651C9.84669 14.1967 9.84669 14.5203 9.84669 14.6687C9.84669 14.8455 9.91692 15.0151 10.0419 15.1401C10.167 15.2651 10.3365 15.3354 10.5134 15.3354C10.6902 15.3354 10.8597 15.2651 10.9848 15.1401C11.1098 15.0151 11.18 14.8455 11.18 14.6687C11.18 14.5242 11.18 14.2071 11.1865 13.7755V12.2091C11.1919 11.9143 11.1572 11.6202 11.0833 11.3347C11.0622 11.241 11.0364 11.1485 11.0059 11.0574C12.02 10.8889 12.9415 10.366 13.6063 9.5818C14.271 8.79757 14.636 7.8029 14.6361 6.77483C14.658 6.56245 14.6683 6.34902 14.6667 6.13551C14.6815 5.21469 14.3849 4.31586 13.8249 3.58472L13.8249 3.58471Z';

  static final Path _cachedPath = _parseSvgPath(_svgPath);

  static Path _parseSvgPath(String d) {
    final path = Path();
    final tokenRegex = RegExp(r'([A-Za-z])|(-?\d*\.?\d+)');
    final tokens = tokenRegex.allMatches(d).map((m) => m.group(0)!).toList();
    double cx = 0;
    double cy = 0;
    String cmd = '';
    int i = 0;

    double nextDouble() => double.parse(tokens[i++]);
    bool hasNumber() =>
        i < tokens.length && !RegExp(r'^[A-Za-z]$').hasMatch(tokens[i]);

    while (i < tokens.length) {
      if (RegExp(r'^[A-Za-z]$').hasMatch(tokens[i])) {
        cmd = tokens[i++];
        if (cmd == 'Z' || cmd == 'z') {
          path.close();
          continue;
        }
      }
      if (!hasNumber()) continue;

      switch (cmd) {
        case 'M':
          cx = nextDouble();
          cy = nextDouble();
          path.moveTo(cx, cy);
          cmd = 'L';
        case 'L':
          cx = nextDouble();
          cy = nextDouble();
          path.lineTo(cx, cy);
        case 'H':
          cx = nextDouble();
          path.lineTo(cx, cy);
        case 'V':
          cy = nextDouble();
          path.lineTo(cx, cy);
        case 'C':
          final x1 = nextDouble();
          final y1 = nextDouble();
          final x2 = nextDouble();
          final y2 = nextDouble();
          cx = nextDouble();
          cy = nextDouble();
          path.cubicTo(x1, y1, x2, y2, cx, cy);
        default:
          i++;
      }
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.save();
    canvas.scale(size.width / 16.0, size.height / 16.0);
    canvas.drawPath(_cachedPath, fillPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GitHubIconPainter oldDelegate) => oldDelegate.color != color;
}

class _LinuxTuxPainter extends CustomPainter {
  const _LinuxTuxPainter({
    required this.color,
    required this.accentColor,
  });

  final Color color;
  final Color accentColor;

  static final Path _bodyPath = _buildBodyPath();
  static final Path _accentPath = _buildAccentPath();

  static Path _buildBodyPath() {
    final head = Path()
      ..addOval(
        Rect.fromCenter(
          center: const Offset(8.0, 4.3),
          width: 5.2,
          height: 4.8,
        ),
      );
    final torso = Path()
      ..addOval(
        Rect.fromCenter(
          center: const Offset(8.0, 9.6),
          width: 8.2,
          height: 8.0,
        ),
      );
    final leftFlipper = Path()
      ..moveTo(4.6, 6.8)
      ..quadraticBezierTo(1.8, 9.4, 3.2, 11.4)
      ..quadraticBezierTo(4.4, 11.4, 4.8, 9.4)
      ..close();
    final rightFlipper = Path()
      ..moveTo(11.4, 6.8)
      ..quadraticBezierTo(14.2, 9.4, 12.8, 11.4)
      ..quadraticBezierTo(11.6, 11.4, 11.2, 9.4)
      ..close();

    var outer = Path.combine(PathOperation.union, head, torso);
    outer = Path.combine(PathOperation.union, outer, leftFlipper);
    outer = Path.combine(PathOperation.union, outer, rightFlipper);

    final cutouts = Path()
      ..addOval(
        Rect.fromCenter(
          center: const Offset(8.0, 10.1),
          width: 4.6,
          height: 5.4,
        ),
      )
      ..addOval(
        Rect.fromCenter(
          center: const Offset(7.0, 3.7),
          width: 1.1,
          height: 1.1,
        ),
      )
      ..addOval(
        Rect.fromCenter(
          center: const Offset(9.0, 3.7),
          width: 1.1,
          height: 1.1,
        ),
      );

    return Path.combine(PathOperation.difference, outer, cutouts);
  }

  static Path _buildAccentPath() {
    return Path()
      ..moveTo(6.9, 4.9)
      ..lineTo(9.1, 4.9)
      ..lineTo(8.0, 6.1)
      ..close()
      ..addOval(
        Rect.fromCenter(
          center: const Offset(5.6, 13.7),
          width: 3.4,
          height: 1.6,
        ),
      )
      ..addOval(
        Rect.fromCenter(
          center: const Offset(10.4, 13.7),
          width: 3.4,
          height: 1.6,
        ),
      );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;
    canvas.save();
    canvas.scale(size.width / 16.0, size.height / 16.0);
    canvas.drawPath(_bodyPath, bodyPaint);
    canvas.drawPath(_accentPath, accentPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LinuxTuxPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.accentColor != accentColor;
}

class _MacFinderPainter extends CustomPainter {
  const _MacFinderPainter({
    required this.color,
    required this.leftColor,
    required this.rightColor,
  });

  final Color color;
  final Color leftColor;
  final Color rightColor;

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    const box = Rect.fromLTWH(2.0, 2.0, 12.0, 12.0);
    final outerRRect = RRect.fromRectAndRadius(box, const Radius.circular(2.6));

    canvas.save();
    canvas.scale(size.width / 16.0, size.height / 16.0);

    // Fill left/right halves cleanly inside the Finder frame
    canvas.save();
    canvas.clipRRect(outerRRect);
    canvas.drawRect(box, Paint()..color = rightColor);
    final leftHalf = Path()
      ..moveTo(2.0, 2.0)
      ..lineTo(8.4, 2.0)
      ..quadraticBezierTo(6.9, 6.2, 6.7, 8.9)
      ..lineTo(8.3, 8.9)
      ..quadraticBezierTo(8.0, 11.4, 8.4, 14.0)
      ..lineTo(2.0, 14.0)
      ..close();
    canvas.drawPath(leftHalf, Paint()..color = leftColor);
    canvas.restore();

    // Outer Finder window border
    canvas.drawRRect(outerRRect, strokePaint);

    // Center split curve (Finder face divide + nose)
    final divide = Path()
      ..moveTo(8.4, 2.0)
      ..quadraticBezierTo(6.9, 6.2, 6.7, 8.9)
      ..lineTo(8.3, 8.9)
      ..quadraticBezierTo(8.0, 11.4, 8.4, 14.0);
    canvas.drawPath(divide, strokePaint);

    // Left & right eyes
    canvas.drawLine(const Offset(5.1, 5.4), const Offset(5.1, 6.9), strokePaint);
    canvas.drawLine(const Offset(10.8, 5.4), const Offset(10.8, 6.9), strokePaint);

    // Smile arc
    final smile = Path()
      ..moveTo(4.7, 10.3)
      ..quadraticBezierTo(8.0, 12.6, 11.3, 10.3);
    canvas.drawPath(smile, strokePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_MacFinderPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.leftColor != leftColor ||
      oldDelegate.rightColor != rightColor;
}
