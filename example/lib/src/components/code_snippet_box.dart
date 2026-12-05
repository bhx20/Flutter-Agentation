import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/clipboard_helper.dart';

/// A reusable dual-axis scrollable viewport that automatically renders sleek
/// vertical and horizontal scrollbars whenever its [child] overflows [maxHeight]
/// or the available horizontal width.
class DualAxisScrollView extends StatefulWidget {
  const DualAxisScrollView({
    super.key,
    required this.child,
    this.maxHeight = 320.0,
    this.padding = const EdgeInsets.only(
      left: 16.0,
      right: 48.0,
      top: 14.0,
      bottom: 14.0,
    ),
  });

  final Widget child;
  final double? maxHeight;
  final EdgeInsetsGeometry padding;

  @override
  State<DualAxisScrollView> createState() => _DualAxisScrollViewState();
}

class _DualAxisScrollViewState extends State<DualAxisScrollView> {
  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();

  @override
  void dispose() {
    _verticalController.dispose();
    _horizontalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget scrollContent = SingleChildScrollView(
      controller: _verticalController,
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        controller: _horizontalController,
        scrollDirection: Axis.horizontal,
        padding: widget.padding,
        child: widget.child,
      ),
    );

    final Widget withHorizontalBar = RawScrollbar(
      controller: _horizontalController,
      thumbVisibility: true,
      trackVisibility: true,
      interactive: true,
      thickness: 6.0,
      radius: AppRadii.r4,
      trackRadius: AppRadii.r4,
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
      thumbColor: AppColors.scrollbarThumb,
      trackColor: AppColors.scrollbarTrack,
      trackBorderColor: AppColors.borderSubtle,
      notificationPredicate: (notification) =>
          notification.metrics.axis == Axis.horizontal,
      child: scrollContent,
    );

    final Widget withBothBars = RawScrollbar(
      controller: _verticalController,
      thumbVisibility: true,
      trackVisibility: true,
      interactive: true,
      thickness: 6.0,
      radius: AppRadii.r4,
      trackRadius: AppRadii.r4,
      padding: const EdgeInsets.only(right: 2.0, top: 40.0, bottom: 4.0),
      thumbColor: AppColors.scrollbarThumb,
      trackColor: AppColors.scrollbarTrack,
      trackBorderColor: AppColors.borderSubtle,
      notificationPredicate: (notification) =>
          notification.metrics.axis == Axis.vertical,
      child: withHorizontalBar,
    );

    final Widget fullWidth = SizedBox(
      width: double.infinity,
      child: withBothBars,
    );

    if (widget.maxHeight == null) {
      return fullWidth;
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: widget.maxHeight!),
      child: fullWidth,
    );
  }
}

/// A code snippet box inspired by interactive developer documentation playgrounds.
/// Features syntax-highlighted code rendering, hover border styling,
/// tap-anywhere-to-copy, and automatic vertical/horizontal scrollbars on overflow.
class CodeSnippetBox extends StatefulWidget {
  const CodeSnippetBox({
    super.key,
    required this.code,
    this.label,
    this.showLineNumbers = false,
    this.actionLabel = 'COPY CODE',
    this.copiedLabel = 'COPIED TO CLIPBOARD',
    this.minHeight,
    this.maxHeight = 320.0,
    this.scrollable = true,
  });

  final String code;
  final String? label;
  final bool showLineNumbers;
  final String actionLabel;
  final String copiedLabel;
  final double? minHeight;
  final double? maxHeight;
  final bool scrollable;

  @override
  State<CodeSnippetBox> createState() => _CodeSnippetBoxState();
}

class _CodeSnippetBoxState extends State<CodeSnippetBox> {
  final ValueNotifier<bool> _copiedNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _hoveredNotifier = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _copiedNotifier.dispose();
    _hoveredNotifier.dispose();
    super.dispose();
  }

  void _copyToClipboard() {
    ClipboardHelper.copy(context, widget.code);
    _copiedNotifier.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _copiedNotifier.value = false;
      }
    });
  }

  static const TextStyle _codeStyle = TextStyle(
    fontFamily: AppTypography.fontInter,
    fontFamilyFallback: AppTypography.fontInterFallback,
    fontSize: 13.0,
    height: 1.6,
    color: AppColors.textPrimary,
  );

  List<TextSpan> _highlightSyntax(String code) {
    final spans = <TextSpan>[];
    final tokenRegex = RegExp(
      r'((?://|#)[^\n]*)|' // 1: Comments (Dart // and CLI/YAML #)
      r"('(?:\\.|[^'\\])*'|"
      r'"(?:\\.|[^"\\])*")|' // 2: Strings
      r'\b(import|void|main|runApp|class|extends|const|return|override|super|final|Widget|BuildContext|StatelessWidget|StatefulWidget|dependencies|flutter|sdk|title|builder|home|true|false)\b|' // 3: Keywords
      r'\b(\d+(?:\.\d+)*)\b', // 4: Numbers
    );

    int lastIndex = 0;
    for (final match in tokenRegex.allMatches(code)) {
      if (match.start > lastIndex) {
        spans.add(
          TextSpan(
            text: code.substring(lastIndex, match.start),
            style: _codeStyle,
          ),
        );
      }

      if (match.group(1) != null) {
        // Comment: muted italic
        spans.add(
          TextSpan(
            text: match.group(1),
            style: _codeStyle.copyWith(
              color: AppColors.textTertiary,
              fontStyle: FontStyle.italic,
            ),
          ),
        );
      } else if (match.group(2) != null) {
        // String: vivid pink/magenta (matching inspiration UI)
        spans.add(
          TextSpan(
            text: match.group(2),
            style: _codeStyle.copyWith(
              color: const Color(0xFFD946EF),
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      } else if (match.group(3) != null) {
        // Keyword: brand blue
        spans.add(
          TextSpan(
            text: match.group(3),
            style: _codeStyle.copyWith(
              color: AppColors.accentBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      } else if (match.group(4) != null) {
        // Number: sky blue
        spans.add(
          TextSpan(
            text: match.group(4),
            style: _codeStyle.copyWith(color: const Color(0xFF0284C7)),
          ),
        );
      }

      lastIndex = match.end;
    }

    if (lastIndex < code.length) {
      spans.add(TextSpan(text: code.substring(lastIndex), style: _codeStyle));
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle.merge(
      style: const TextStyle(
        fontFamily: AppTypography.fontInter,
        fontFamilyFallback: AppTypography.fontInterFallback,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null && widget.label!.isNotEmpty) ...[
            Text(
              widget.label!,
              style: AppTypography.captionTertiary.copyWith(
                fontFamily: AppTypography.fontInter,
                fontFamilyFallback: AppTypography.fontInterFallback,
              ),
            ),
            AppDimensions.h6,
          ],

        // Outer Code Box — hovers with theme border & copies anywhere on tap
        SelectionContainer.disabled(
          child: ValueListenableBuilder<bool>(
            valueListenable: _copiedNotifier,
            builder: (context, copied, _) {
              return ValueListenableBuilder<bool>(
                valueListenable: _hoveredNotifier,
                builder: (context, isHovered, _) {
                  final Color borderColor = copied
                      ? AppColors.accentGreenBorder
                      : (isHovered
                            ? AppColors.accentBlueBorder
                            : AppColors.accentBlueBorder.withValues(alpha: 0.0));

                  return MouseRegion(
                    onEnter: (_) => _hoveredNotifier.value = true,
                    onExit: (_) => _hoveredNotifier.value = false,
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: _copyToClipboard,
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        curve: Curves.easeOut,
                        width: double.infinity,
                        constraints: widget.minHeight != null
                            ? BoxConstraints(minHeight: widget.minHeight!)
                            : null,
                        decoration: BoxDecoration(
                          color: copied
                              ? AppColors.accentGreenSubtle
                              : AppColors.cardBackgroundAlt,
                          borderRadius: AppRadii.codeBlock,
                          border: Border.all(
                            color: borderColor,
                            width: AppDimensions.d1,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            // Code Area (scrollable dual-axis or intrinsic non-scrolling block)
                            if (widget.scrollable)
                              DualAxisScrollView(
                                maxHeight: widget.maxHeight,
                                padding: const EdgeInsets.only(
                                  left: 16.0,
                                  right: 48.0,
                                  top: 14.0,
                                  bottom: 14.0,
                                ),
                                child: Text.rich(
                                  TextSpan(
                                    children: _highlightSyntax(widget.code),
                                  ),
                                  style: _codeStyle,
                                ),
                              )
                            else
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 16.0,
                                  right: 48.0,
                                  top: 14.0,
                                  bottom: 14.0,
                                ),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: Text.rich(
                                    TextSpan(
                                      children: _highlightSyntax(widget.code),
                                    ),
                                    style: _codeStyle,
                                  ),
                                ),
                              ),

                            // Top-Right Corner Copy Indicator
                            Positioned(
                              top: 8.0,
                              right: 10.0,
                              child: ExcludeSemantics(
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 150),
                                  curve: Curves.easeOut,
                                  width: 28.0,
                                  height: 28.0,
                                  decoration: BoxDecoration(
                                    color: copied
                                        ? AppColors.accentGreenLight
                                        : AppColors.cardBackgroundAlt,
                                    borderRadius: AppRadii.rounded6,
                                  ),
                                  alignment: Alignment.center,
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 150),
                                    transitionBuilder: (child, anim) =>
                                        ScaleTransition(
                                          scale: anim,
                                          child: child,
                                        ),
                                    child: Icon(
                                      copied
                                          ? Icons.check_rounded
                                          : Icons.copy_rounded,
                                      key: ValueKey<bool>(copied),
                                      size: 15.0,
                                      color: copied
                                          ? AppColors.accentGreen
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    ),
    );
  }
}
