import 'package:flutter/material.dart';

/// Design tokens and semantic color palette matching the Flutter Agentation design system.
/// Engineered with unified slate-tinted neutrals, high-contrast typography,
/// calibrated status accents, and deep obsidian code syntax highlights.
abstract final class AppColors {
  // Page & Background Surfaces
  static const Color pageBackground = Color(0xFFF8FAFC);
  static const Color playgroundBackground = Color(0xFFF1F5F9);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardBackgroundAlt = Color(0xFFF8FAFC);
  static const Color surfaceMuted = Color(0xFFF1F5F9);
  static const Color surfaceLight = Color(0xFFFAFAFA);
  static const Color darkBackground = Color(0xFF0F172A);

  // Borders & Dividers
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color borderMedium = Color(0xFFCBD5E1);
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderStrong = Color(0xFF94A3B8);

  // Scrollbar (Muted Slate / Precision Alignment)
  static const Color scrollbarThumb = Color(0xFF94A3B8);
  static const Color scrollbarThumbHover = Color(0xFF64748B);
  static const Color scrollbarTrack = Color(0xFFF1F5F9);
  static const Color scrollbarBtnIdle = Color(0xFFF1F5F9);
  static const Color scrollbarBtnHover = Color(0xFFE2E8F0);
  static const Color scrollbarBtnPressed = Color(0xFFCBD5E1);
  static const Color scrollbarBorderRail = Color(0xFFE2E8F0);
  static const Color scrollbarBorderButton = Color(0xFFE2E8F0);
  static const Color scrollbarTrackBg = Color(0xFFF8FAFC);
  static const Color scrollbarThumbIdle = Color(0xFFCBD5E1);
  static const Color scrollbarThumbDrag = Color(0xFF64748B);
  static const Color scrollbarArrow = Color(0xFF475569);
  static const Color scrollbarGripIdle = Color(0xFF94A3B8);
  static const Color scrollbarGripActive = Color(0xFF475569);

  // Text Selection
  static const Color textSelection = Color(0xFFE2E8F0);

  // Transparency
  static const Color transparent = Colors.transparent;

  // Typography (High-Contrast Slate Hierarchy)
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textTertiary = Color(0xFF64748B);
  static const Color textEyebrow = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textWhite70 = Color(0xB3FFFFFF);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textHeadingDark = Color(0xFF020617);
  static const Color textCodeDark = Color(0xFF334155);

  // Slate Neutral Palette
  static const Color slateDark = Color(0xFF0F172A);
  static const Color slateCard = Color(0xFF1E293B);
  static const Color slateText = Color(0xFF334155);
  static const Color slateMuted = Color(0xFF64748B);
  static const Color slateBorder = Color(0xFF94A3B8);

  // Accents & Brand: Primary (Electric Indigo-Blue)
  static const Color primaryButton = Color(0xFF2563EB);
  static const Color primaryButtonHover = Color(0xFF1D4ED8);

  // Accents: Blue
  static const Color accentBlue = Color(0xFF2563EB);
  static const Color accentBlueDark = Color(0xFF1D4ED8);
  static const Color accentBlueDot = Color(0xFF3B82F6);
  static const Color accentBlueLight = Color(0xFFDBEAFE);
  static const Color accentBlueBorder = Color(0xFFBFDBFE);
  static const Color accentBlueSubtle = Color(0xFFEFF6FF);
  static const Color accentBlueGlow = Color(0x262563EB);

  // Accents: Green (Vibrant Emerald)
  static const Color accentGreen = Color(0xFF10B981);
  static const Color accentGreenDark = Color(0xFF059669);
  static const Color accentGreenLight = Color(0xFFD1FAE5);
  static const Color accentGreenBorder = Color(0xFFA7F3D0);
  static const Color accentGreenSubtle = Color(0xFFECFDF5);

  // Accents: Purple (Electric Violet)
  static const Color accentPurple = Color(0xFF8B5CF6);
  static const Color accentPurpleSubtle = Color(0xFFF5F3FF);

  // Accents: Amber (Precision Warning / Gold)
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color accentAmberDark = Color(0xFFD97706);
  static const Color accentAmberDeep = Color(0xFFB45309);
  static const Color accentAmberLight = Color(0xFFFEF3C7);
  static const Color accentAmberBorder = Color(0xFFFDE68A);
  static const Color accentAmberSubtle = Color(0xFFFFFBEB);

  // Accents: Red (Crimson Destructive / Error)
  static const Color accentRed = Color(0xFFEF4444);
  static const Color accentRedMedium = Color(0xFFDC2626);
  static const Color accentRedDark = Color(0xFFB91C1C);
  static const Color accentRedLight = Color(0xFFFEE2E2);
  static const Color accentRedSubtle = Color(0xFFFEF2F2);
  static const Color accentRedBorder = Color(0xFFFECACA);

  // Traffic Lights (Window frame macOS style)
  static const Color trafficRed = Color(0xFFFF5F56);
  static const Color trafficYellow = Color(0xFFFFBD2E);
  static const Color trafficGreen = Color(0xFF27C93F);

  // Code & Syntax Highlights (Deep Obsidian Slate)
  static const Color codeBackground = Color(0xFF0F172A);
  static const Color codeText = Color(0xFFF8FAFC);
  static const Color codeKeyword = Color(0xFF60A5FA);
  static const Color codeString = Color(0xFF34D399);
  static const Color codeComment = Color(0xFF94A3B8);
  static const Color codeSnippetBorder = Color(0xFF1E293B);
  static const Color codeSnippetText = Color(0xFFCBD5E1);

  // Shadows (Slate-Tinted Elevation)
  static const Color shadowSubtle = Color(0x080F172A);
  static const Color shadowLight = Color(0x0D0F172A);
  static const Color shadowMedium = Color(0x1A0F172A);
  static const Color shadowHeavy = Color(0x260F172A);

  // Monochrome & Alpha Opacity Tokens
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color black45 = Color(0x73000000);
  static const Color black03 = Color(0x06000000);
  static const Color black04 = Color(0x08000000);
  static const Color black04Alt = Color(0x0A000000);
  static const Color black05 = Color(0x0D000000);
  static const Color black06 = Color(0x0F000000);
  static const Color black08 = Color(0x14000000);
  static const Color black13 = Color(0x22000000);
  static const Color black20 = Color(0x33000000);
  static const Color black20Slate = Color(0x330F172A);
  static const Color black22 = Color(0x38000000);
  static const Color black25 = Color(0x40000000);
  static const Color black27 = Color(0x45000000);
  static const Color black30 = Color(0x4D000000);
  static const Color black35 = Color(0x59000000);
  static const Color black40 = Color(0x66000000);
  static const Color black55 = Color(0x8C000000);
  static const Color black60 = Color(0x99000000);
  static const Color black65 = Color(0xA6000000);
  static const Color black70 = Color(0xB3000000);
  static const Color black80 = Color(0xCC000000);
  static const Color black85 = Color(0xD9000000);

  static const Color white07 = Color(0x12FFFFFF);
  static const Color white08 = Color(0x14FFFFFF);
  static const Color white20 = Color(0x33FFFFFF);
  static const Color white27 = Color(0x44FFFFFF);
  static const Color white40 = Color(0x66FFFFFF);
  static const Color white53 = Color(0x88FFFFFF);

  // Additional Code Syntax Highlights
  static const Color codeStringMagenta = Color(0xFFD946EF);
  static const Color codeNumberSky = Color(0xFF0284C7);

  // Interactive Showcase & Demo Tokens
  static const Color demoCanvasWarm = Color(0xFFF6F5F4);
  static const Color demoNeutralBg = Color(0xFFF3F4F6);
  static const Color demoDarkVoid = Color(0xFF111215);
  static const Color demoDarkNearBlack = Color(0xFF111111);
  static const Color demoDarkPanel = Color(0xFF121316);
  static const Color demoDarkCard = Color(0xFF141416);
  static const Color demoDarkSurface = Color(0xFF16171B);
  static const Color demoDarkZinc = Color(0xFF18181B);
  static const Color demoDarkCharcoal = Color(0xFF191919);
  static const Color demoDarkOverlay = Color(0xFF1A1A1A);
  static const Color demoDarkMuted = Color(0xFF1A1A1C);
  static const Color demoDarkElevated = Color(0xFF1C1E22);
  static const Color demoDarkBorder = Color(0xFF23252B);
  static const Color demoDarkControl = Color(0xFF27272A);
  static const Color demoDarkHover = Color(0xFF3F3F46);

  static const Color demoGray800 = Color(0xFF1F2937);
  static const Color demoGray900 = Color(0xFF111827);
  static const Color demoGray700 = Color(0xFF333333);
  static const Color demoGray600 = Color(0xFF4B5563);
  static const Color demoGray500 = Color(0xFF666666);
  static const Color demoGray450 = Color(0xFF6C707B);
  static const Color demoGray400 = Color(0xFF787C88);
  static const Color demoGray350 = Color(0xFF8E929E);
  static const Color demoGray300 = Color(0xFFA1A1AA);
  static const Color demoGray250 = Color(0xFFBBBBBB);
  static const Color demoGray200 = Color(0xFFCCCCCC);

  static const Color demoAppleBlue = Color(0xFF007AFF);
  static const Color demoAppleBlue20 = Color(0x33007AFF);
  static const Color demoFlutterBlue = Color(0xFF027DFD);
  static const Color demoDeepBlue = Color(0xFF1565C0);
  static const Color demoLinkedinBlue = Color(0xFF0A66C2);
  static const Color demoSkyBlue = Color(0xFF3C82F7);
  static const Color demoBrightBlue = Color(0xFF3B82F6);
  static const Color demoGreenBright = Color(0xFF22C55E);
  static const Color demoGreen20 = Color(0x3310B981);
  static const Color demoAppleGreen = Color(0xFF34C759);
  static const Color demoIndigo = Color(0xFF6366F1);
  static const Color demoIndigoLight = Color(0xFFE0E7FF);
  static const Color demoIndigoBorder = Color(0xFFC7D2FE);
  static const Color demoLavender = Color(0xFFC084FC);

  // Supported Platform Brand Colors
  static const Color platformAndroid = Color(0xFF34A853);
  static const Color platformApple = Color(0xFF0F172A);
  static const Color platformWindows = Color(0xFF0078D4);
  static const Color platformLinuxCoat = Color(0xFF0F172A);
  static const Color platformLinuxAccent = Color(0xFFF59E0B);
  static const Color platformMacFinderBlue = Color(0xFF3B82F6);
  static const Color platformMacFinderLight = Color(0xFFDBEAFE);
  static const Color platformWeb = Color(0xFF0284C7);
}
