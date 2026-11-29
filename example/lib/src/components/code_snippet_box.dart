import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/clipboard_helper.dart';

/// A code snippet box inspired by interactive developer documentation playgrounds.
/// Features a line numbers gutter, syntax-highlighted code rendering,
/// and a prominent copy pill button below the box.
class CodeSnippetBox extends StatefulWidget {
  const CodeSnippetBox({
    super.key,
    required this.code,
    this.label,
    this.showLineNumbers = false,
    this.actionLabel = 'COPY CODE',
    this.copiedLabel = 'COPIED TO CLIPBOARD',
  });

  final String code;
  final String? label;
  final bool showLineNumbers;
  final String actionLabel;
  final String copiedLabel;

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
    fontFamily: 'monospace',
    fontSize: 13.0,
    height: 1.6,
    color: AppColors.textPrimary,
  );

  List<TextSpan> _highlightSyntax(String code) {
    final spans = <TextSpan>[];
    final tokenRegex = RegExp(
      r'(//[^\n]*)|' // 1: Comments
      r"('(?:\\.|[^'\\])*'|" r'"(?:\\.|[^"\\])*")|' // 2: Strings
      r'\b(import|void|main|runApp|class|extends|const|return|override|super|final|Widget|BuildContext|StatelessWidget|StatefulWidget|dependencies|flutter|sdk|title|builder|home|true|false)\b|' // 3: Keywords
      r'\b(\d+(?:\.\d+)*)\b', // 4: Numbers
    );

    int lastIndex = 0;
    for (final match in tokenRegex.allMatches(code)) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(
          text: code.substring(lastIndex, match.start),
          style: _codeStyle,
        ));
      }

      if (match.group(1) != null) {
        // Comment: muted italic
        spans.add(TextSpan(
          text: match.group(1),
          style: _codeStyle.copyWith(
            color: AppColors.textTertiary,
            fontStyle: FontStyle.italic,
          ),
        ));
      } else if (match.group(2) != null) {
        // String: vivid pink/magenta (matching inspiration UI)
        spans.add(TextSpan(
          text: match.group(2),
          style: _codeStyle.copyWith(
            color: const Color(0xFFD946EF),
            fontWeight: FontWeight.w500,
          ),
        ));
      } else if (match.group(3) != null) {
        // Keyword: brand blue
        spans.add(TextSpan(
          text: match.group(3),
          style: _codeStyle.copyWith(
            color: AppColors.accentBlue,
            fontWeight: FontWeight.w600,
          ),
        ));
      } else if (match.group(4) != null) {
        // Number: sky blue
        spans.add(TextSpan(
          text: match.group(4),
          style: _codeStyle.copyWith(
            color: const Color(0xFF0284C7),
          ),
        ));
      }

      lastIndex = match.end;
    }

    if (lastIndex < code.length) {
      spans.add(TextSpan(
        text: code.substring(lastIndex),
        style: _codeStyle,
      ));
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null && widget.label!.isNotEmpty) ...[
          Text(
            widget.label!,
            style: AppTypography.captionTertiary,
          ),
          AppDimensions.h6,
        ],

        // Outer Code Box with Top-Right Copy Button (Gray background, borderless, no line numbers)
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.cardBackgroundAlt,
            borderRadius: AppRadii.rounded8,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Code Area with Syntax Highlighting & Horizontal Scroll
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 48.0,
                  top: 14.0,
                  bottom: 14.0,
                ),
                child: Text.rich(
                  TextSpan(children: _highlightSyntax(widget.code)),
                  style: _codeStyle,
                ),
              ),

              // Top-Right Corner Copy Icon with Hover Box Effect
              Positioned(
                top: 8.0,
                right: 8.0,
                child: SelectionContainer.disabled(
                  child: ExcludeSemantics(
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _copiedNotifier,
                      builder: (context, copied, _) {
                        return ValueListenableBuilder<bool>(
                          valueListenable: _hoveredNotifier,
                          builder: (context, isHovered, _) {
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
                                  width: 28.0,
                                  height: 28.0,
                                  decoration: BoxDecoration(
                                    color: copied
                                        ? AppColors.accentGreen.withValues(alpha: 0.15)
                                        : (isHovered
                                            ? const Color(0xFFE2E8F0)
                                            : Colors.transparent),
                                    borderRadius: BorderRadius.circular(6.0),
                                  ),
                                  alignment: Alignment.center,
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 150),
                                    transitionBuilder: (child, anim) =>
                                        ScaleTransition(scale: anim, child: child),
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
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
