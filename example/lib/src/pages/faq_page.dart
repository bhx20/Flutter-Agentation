import 'package:flutter/material.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../components/inline_doc_link.dart';
import '../components/native_link_wrapper.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Frequently Asked Questions page matching `agentation-main/package/example/src/app/faq/page.tsx`:
/// grouped categories (`Basics`, `Usage`, `Output`, `Technical`), hairline-divided accordion rows,
/// single-open expansion, rotating chevron, and rich inline code/icon/link formatting.
class FaqPage extends StatefulWidget {
  const FaqPage({
    super.key,
    this.onNavigate,
  });

  final ValueChanged<String>? onNavigate;

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final ValueNotifier<String?> _openKeyNotifier = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _openKeyNotifier.dispose();
    super.dispose();
  }

  void _toggleKey(String key) {
    _openKeyNotifier.value = _openKeyNotifier.value == key ? null : key;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header (DocHeader pattern) ──
        Text(
          AppStrings.faqTitle,
          style: isMobile
              ? AppTypography.h2
              : AppTypography.faqHeaderTitle,
        ),
        AppDimensions.h4,
        const Text(
          AppStrings.faqSubtitle,
          style: AppTypography.faqHeaderSubtitle,
        ),
        AppDimensions.h24,

        // ── Categorized FAQ Sections ──
        ValueListenableBuilder<String?>(
          valueListenable: _openKeyNotifier,
          builder: (context, openKey, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int catIndex = 0;
                    catIndex < AppStrings.faqCategories.length;
                    catIndex++) ...[
                  if (catIndex > 0) AppDimensions.h32,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.faqCategories[catIndex].title,
                        style: AppTypography.faqCategoryHeading,
                      ),
                      AppDimensions.w12,
                      Expanded(
                        child: Container(
                          height: AppDimensions.d1,
                          color: AppColors.black08,
                        ),
                      ),
                    ],
                  ),
                  AppDimensions.h12,
                  for (int itemIndex = 0;
                      itemIndex <
                          AppStrings.faqCategories[catIndex].items.length;
                      itemIndex++)
                    _FaqToggleItem(
                      question: AppStrings
                          .faqCategories[catIndex].items[itemIndex].question,
                      answer: AppStrings
                          .faqCategories[catIndex].items[itemIndex].answer,
                      isOpen: openKey == '$catIndex-$itemIndex',
                      onToggle: () => _toggleKey('$catIndex-$itemIndex'),
                      onNavigate: widget.onNavigate,
                    ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _FaqToggleItem extends StatefulWidget {
  const _FaqToggleItem({
    required this.question,
    required this.answer,
    required this.isOpen,
    required this.onToggle,
    this.onNavigate,
  });

  final String question;
  final String answer;
  final bool isOpen;
  final VoidCallback onToggle;
  final ValueChanged<String>? onNavigate;

  @override
  State<_FaqToggleItem> createState() => _FaqToggleItemState();
}

class _FaqToggleItemState extends State<_FaqToggleItem> {
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
          SelectionContainer.disabled(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => _hovered.value = true,
              onExit: (_) => _hovered.value = false,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onToggle,
                child: IgnorePointer(
                  child: Padding(
                    padding: AppInsets.v12,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _hovered,
                      builder: (context, hovered, _) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 150),
                                style: AppTypography.faqQuestion.copyWith(
                                  color: (widget.isOpen || hovered)
                                      ? AppColors.textPrimary
                                      : AppColors.black80,
                                ),
                                child: Text(widget.question),
                              ),
                            ),
                            AppDimensions.w16,
                            AnimatedRotation(
                              turns: widget.isOpen ? 0.5 : 0.0,
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOutCubic,
                              child: SizedBox(
                                width: AppDimensions.d16,
                                height: AppDimensions.d16,
                                child: CustomPaint(
                                  painter: _FaqChevronPainter(
                                    color: widget.isOpen
                                        ? AppColors.textTertiary
                                        : AppColors.black30,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: widget.isOpen
                ? Padding(
                    padding: AppInsets.b12,
                    child: _FaqAnswerBody(
                      answer: widget.answer,
                      onNavigate: widget.onNavigate,
                    ),
                  )
                : AppDimensions.none,
          ),
      ],
    );
  }
}

class _FaqChevronPainter extends CustomPainter {
  const _FaqChevronPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppDimensions.d1_5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.25, size.height * 0.375)
      ..lineTo(size.width * 0.5, size.height * 0.625)
      ..lineTo(size.width * 0.75, size.height * 0.375);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _FaqChevronPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _FaqAnswerBody extends StatelessWidget {
  const _FaqAnswerBody({
    required this.answer,
    this.onNavigate,
  });

  final String answer;
  final ValueChanged<String>? onNavigate;

  @override
  Widget build(BuildContext context) {
    final paragraphs = answer.split('\n\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < paragraphs.length; i++) ...[
          if (i > 0) AppDimensions.h12,
          Text.rich(
            TextSpan(
              style: AppTypography.faqAnswer,
              children: _parseInlineTokens(paragraphs[i]),
            ),
          ),
        ],
      ],
    );
  }

  List<InlineSpan> _parseInlineTokens(String text) {
    final spans = <InlineSpan>[];
    final tokenRegex = RegExp(
      r'`([^`]+)`|\[\[icon:(close|pause|gear)\]\]|\[\[link:(route:([a-z]+)|([^|\]]+))\|([^\]]+)\]\]',
    );
    int lastEnd = 0;

    for (final match in tokenRegex.allMatches(text)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: text.substring(lastEnd, match.start)));
      }

      if (match.group(1) != null) {
        // Inline `code` badge
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: Container(
              padding: AppInsets.h4v1,
              decoration: const BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: AppRadii.rounded4,
              ),
              child: Text(
                match.group(1)!,
                style: AppTypography.codeSmallCodeDark,
              ),
            ),
          ),
        );
      } else if (match.group(2) != null) {
        // Inline toolbar icon
        final iconName = match.group(2)!;
        final Widget iconWidget = switch (iconName) {
          'close' => AgentationIcons.close(
              size: AppDimensions.d14,
              color: AppColors.textSecondary,
            ),
          'pause' => AgentationIcons.pause(
              size: AppDimensions.d14,
              color: AppColors.textSecondary,
            ),
          _ => AgentationIcons.gear(
              size: AppDimensions.d14,
              color: AppColors.textSecondary,
            ),
        };
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: AppInsets.h2,
              child: iconWidget,
            ),
          ),
        );
      } else {
        // Inline link (internal route or external URL)
        final routeKey = match.group(4);
        final rawUrl = match.group(5);
        final label = match.group(6)!;

        if (routeKey != null) {
          final targetRoute = routeKey == 'install'
              ? AppRouter.installation
              : routeKey;
          spans.add(
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: InlineDocLink(
                label: label,
                url: AppRouter.pathFor(targetRoute),
                baseStyle: AppTypography.faqAnswer,
                onTap: onNavigate == null ? null : () => onNavigate!(targetRoute),
              ),
            ),
          );
        } else if (rawUrl != null) {
          spans.add(
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: InlineDocLink(
                label: label,
                url: rawUrl,
                baseStyle: AppTypography.faqAnswer,
                target: LinkTarget.blank,
              ),
            ),
          );
        }
      }

      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastEnd)));
    }
    return spans;
  }
}

typedef FaqSection = FaqPage;
