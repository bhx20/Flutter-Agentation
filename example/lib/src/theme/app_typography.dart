import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

/// Single source of truth typography hierarchy for the Flutter Agentation design system.
/// All typography attributes are strictly derived from [AppDimensions] and [AppColors].
abstract final class AppTypography {
  // Brand Fonts - JetBrains Mono globally, Inter for UI tabs/pills
  static const String fontSans = 'JetBrains Mono';
  static const String fontMono = 'JetBrains Mono';
  static const String fontInter = 'Inter';

  static const List<String> fontInterFallback = [
    'Inter',
    'system-ui',
    '-apple-system',
    'Segoe UI',
    'Roboto',
    'sans-serif',
  ];

  static const List<String> fontMonoFallback = [
    'JetBrains Mono',
    'ui-monospace',
    'SFMono-Regular',
    'Menlo',
    'Monaco',
    'Consolas',
    'Liberation Mono',
    'Courier New',
    'monospace',
  ];

  static const List<String> fontSansFallback = fontMonoFallback;

  // ── Canonical Core Typescale ──
  static const TextStyle display = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontDisplay,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight2,
    height: AppDimensions.lineHeightNormal40,
  );
  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontDisplayMedium,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight2,
    height: AppDimensions.lineHeightNormal40,
  );
  static const TextStyle displayMobile = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontDisplayMobile,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight2,
    height: AppDimensions.lineHeightNormal40,
  );

  static const TextStyle h1 = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontH1,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight5,
    height: AppDimensions.lineHeightTight25,
  );
  static const TextStyle h2 = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontH2,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight3,
    height: AppDimensions.lineHeightNormal30,
  );
  static const TextStyle h3 = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontH3,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight2,
    height: AppDimensions.lineHeightNormal35,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontTitle,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight2,
  );
  static const TextStyle cardTitleMedium = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontTitle,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const TextStyle cardTitleSmall = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle lead = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: AppDimensions.lineHeightLoose50,
  );
  static const TextStyle body = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: AppDimensions.trackingTight08,
    height: AppDimensions.lineHeightNormal45,
  );
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: AppDimensions.trackingTight06,
    height: AppDimensions.lineHeightNormal40,
  );

  static const TextStyle button = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingTight06,
    color: AppColors.textPrimary,
  );
  static const TextStyle buttonSmall = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    letterSpacing: AppDimensions.trackingWide22,
    height: AppDimensions.lineHeightNormal30,
  );
  static const TextStyle overline = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide8,
    color: AppColors.textTertiary,
  );
  static const TextStyle badge = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.slateText,
  );

  static const TextStyle code = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    color: AppColors.textPrimary,
    height: AppDimensions.lineHeightNormal45,
  );
  static const TextStyle codeSmall = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textPrimary,
  );
  static const TextStyle codeMicro = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    color: AppColors.textSecondary,
  );

  // ── Semantic Aliases & Compact Variations ──
  static const TextStyle cardTitleSlate = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    color: AppColors.slateCard,
  );
  static const TextStyle sectionItemTitle = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );
  static const TextStyle sectionItemTitleBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
  );
  static const TextStyle sectionItemTitlePrimary = cardTitleSmall;
  static const TextStyle sectionItemTitlePrimaryBold = cardTitleSmall;
  static const TextStyle itemTitleSmall = buttonSmall;

  static const TextStyle bodyMedium = body;
  static const TextStyle bodyMediumLoose = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: AppDimensions.lineHeightLoose55,
  );
  static const TextStyle bodyMediumLooseAccent = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    color: AppColors.accentBlue,
    height: AppDimensions.lineHeightLoose55,
  );
  static const TextStyle bodyMuted = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
  );
  static const TextStyle bodySmallCodeDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.textCodeDark,
  );
  static const TextStyle bodySmallSecondary = bodySmall;
  static const TextStyle bodySmallTertiary = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    height: AppDimensions.lineHeightNormal45,
  );
  static const TextStyle bodySmallMuted = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static const TextStyle buttonWhite = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingTight06,
    color: AppColors.textWhite,
  );
  static const TextStyle buttonSlate = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingTight06,
    color: AppColors.slateText,
  );
  static const TextStyle buttonBold = button;
  static const TextStyle navLink = body;
  static const TextStyle navLinkActive = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w500,
    color: AppColors.accentBlue,
    letterSpacing: AppDimensions.trackingTight08,
  );
  static const TextStyle sidebarLink = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    letterSpacing: AppDimensions.trackingTight1,
  );

  static const TextStyle badgeBoldSlate = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.slateCard,
  );
  static const TextStyle badgeMicro = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide5,
    color: AppColors.textSecondary,
  );
  static const TextStyle badgeSmall = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.accentBlue,
  );
  static const TextStyle badgeSmallRed = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide5,
    color: AppColors.accentRedMedium,
  );
  static const TextStyle badgeSmallSemiBold = badgeSmall;
  static const TextStyle badgeSmallSpaced = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide5,
    color: AppColors.accentBlue,
  );
  static const TextStyle badgeTag = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
  static const TextStyle badgeTagBold = badgeTag;
  static const TextStyle badgeTagBoldBlue = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.accentBlue,
  );
  static const TextStyle badgeTagMuted = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
  );

  static const TextStyle captionBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const TextStyle captionCodeDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w400,
    color: AppColors.textCodeDark,
  );
  static const TextStyle captionDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
  );
  static const TextStyle captionMuted = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );
  static const TextStyle captionSecondary = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static const TextStyle captionSecondaryLoose = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: AppDimensions.lineHeightNormal45,
  );
  static const TextStyle captionSlateBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w500,
    color: AppColors.slateText,
  );
  static const TextStyle captionTertiary = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
  );
  static const TextStyle captionTertiaryTight = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    height: AppDimensions.lineHeightNormal35,
  );
  static const TextStyle captionWhite = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontCaption,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide22,
    color: AppColors.textWhite,
  );
  static const TextStyle microTertiary = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
  );

  static const TextStyle overlineDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide8,
    color: AppColors.textDark,
  );
  static const TextStyle overlineMini = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide8,
    color: AppColors.textTertiary,
  );
  static const TextStyle overlineMiniMuted = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingWide8,
    color: AppColors.textMuted,
  );

  static const TextStyle metricValue = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMetric,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: AppDimensions.trackingTight3,
  );
  static const TextStyle metricSub = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.accentGreen,
  );
  static const TextStyle metricLabel = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    height: AppDimensions.lineHeightNormal30,
  );

  static const TextStyle footerTitle = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMetric,
    fontWeight: FontWeight.w500,
    letterSpacing: AppDimensions.trackingTight3,
    color: AppColors.textHeadingDark,
  );
  static const TextStyle footerDesc = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    height: AppDimensions.lineHeightNormal33,
    color: AppColors.textSecondary,
  );
  static const TextStyle legalLink = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: AppDimensions.trackingWide22,
  );

  static const TextStyle faqQuestion = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontH3,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );
  static const TextStyle faqAnswer = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontBody,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: AppDimensions.lineHeightLoose55,
  );

  static const TextStyle codeHeader = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMetric,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const TextStyle codeMedium = codeSmall;
  static const TextStyle codeMediumBlue = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.accentBlueDark,
  );
  static const TextStyle codeMediumDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textDark,
    height: AppDimensions.lineHeightNormal45,
  );
  static const TextStyle codeMediumDarkBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
  );
  static const TextStyle codeMediumRed = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.accentRedDark,
  );
  static const TextStyle codeMicroBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
  );
  static const TextStyle codeMicroCodeDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.textCodeDark,
  );
  static const TextStyle codeMicroSecondaryBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
  static const TextStyle codeNano = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontMicro,
    color: AppColors.slateMuted,
  );
  static const TextStyle codeSmallCodeDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textCodeDark,
  );
  static const TextStyle codeSmallDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textDark,
    height: AppDimensions.lineHeightNormal45,
  );
  static const TextStyle codeSmallDarkBold = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
  );
  static const TextStyle codeSmallMuted = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textMuted,
  );
  static const TextStyle codeSmallSecondary = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textSecondary,
  );
  static const TextStyle codeSmallSlateDark = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.slateDark,
  );
  static const TextStyle codeSmallTertiary = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    color: AppColors.textTertiary,
  );
  static const TextStyle codeSnippetTitle = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.codeSnippetText,
  );
  static const TextStyle codeSnippetCopy = TextStyle(
    fontFamily: fontMono,
    fontFamilyFallback: fontMonoFallback,
    fontSize: AppDimensions.fontSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.codeComment,
  );
}
