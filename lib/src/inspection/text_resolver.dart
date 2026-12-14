import 'dart:math' as math;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Specialized resolver responsible for extracting primary text content
/// and interactive drag text selections from rendered widgets.
class TextResolver {
  /// Extracts the visible text string from [element] or its nearest text-bearing descendants.
  String? extractText(Element element) {
    // 1. Direct widget inspection
    final directText = _extractFromWidget(element.widget);
    if (directText != null && directText.trim().isNotEmpty) {
      return directText.trim();
    }

    // 2. Child traversal for buttons, labels, and compound widgets
    String? foundText;
    void visitor(Element child) {
      if (foundText != null) return;
      final text = _extractFromWidget(child.widget);
      if (text != null && text.trim().isNotEmpty) {
        foundText = text.trim();
        return;
      }
      child.visitChildren(visitor);
    }

    element.visitChildren(visitor);
    return foundText;
  }

  /// Resolves the character [TextRange] spanned between [globalStart] and
  /// [globalEnd] inside a laid-out [paragraph].
  TextRange? resolveTextRange(
    RenderParagraph paragraph,
    Offset globalStart,
    Offset globalEnd,
  ) {
    if (!paragraph.attached || !paragraph.hasSize) return null;
    final plain = paragraph.text.toPlainText();
    if (plain.isEmpty) return null;

    try {
      final localStart = paragraph.globalToLocal(globalStart);
      final localEnd = paragraph.globalToLocal(globalEnd);
      final posStart = paragraph.getPositionForOffset(localStart).offset;
      final posEnd = paragraph.getPositionForOffset(localEnd).offset;
      final start = math.min(posStart, posEnd).clamp(0, plain.length);
      final end = math.max(posStart, posEnd).clamp(0, plain.length);
      if (end <= start) return null;
      return TextRange(start: start, end: end);
    } catch (_) {
      return null;
    }
  }

  /// Extracts the trimmed substring spanned between [globalStart] and
  /// [globalEnd] inside [paragraph], or null if no characters are selected.
  ///
  /// Strips inline widget placeholder characters (`\uFFFC`) and caps at 500
  /// characters to match upstream Agentation selection output.
  String? extractSelectedText(
    RenderParagraph paragraph,
    Offset globalStart,
    Offset globalEnd,
  ) {
    final range = resolveTextRange(paragraph, globalStart, globalEnd);
    if (range == null) return null;
    final selected = paragraph.text
        .toPlainText()
        .substring(range.start, range.end)
        .replaceAll('\uFFFC', '')
        .trim();
    if (selected.isEmpty) return null;
    return selected.length > 500 ? selected.substring(0, 500) : selected;
  }

  /// Extracts the clean full plain text content of [paragraph], or null if empty.
  String? extractParagraphText(RenderParagraph paragraph) {
    if (!paragraph.attached) return null;
    final cleaned = paragraph.text
        .toPlainText()
        .replaceAll('\uFFFC', '')
        .trim();
    return cleaned.isEmpty ? null : cleaned;
  }

  /// Computes global selection highlight rectangles between [globalStart] and
  /// [globalEnd] inside [paragraph].
  List<Rect> getSelectionBoxes(
    RenderParagraph paragraph,
    Offset globalStart,
    Offset globalEnd,
  ) {
    final range = resolveTextRange(paragraph, globalStart, globalEnd);
    if (range == null) return const [];

    try {
      final boxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: range.start, extentOffset: range.end),
      );
      if (boxes.isEmpty) return const [];
      final origin = paragraph.localToGlobal(Offset.zero);
      return boxes
          .map((b) => b.toRect().shift(origin))
          .where((r) => !r.isEmpty)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  String? _extractFromWidget(Widget widget) {
    if (widget is Text) {
      if (widget.data != null) return widget.data;
      if (widget.textSpan != null) return widget.textSpan!.toPlainText();
    }
    if (widget is RichText) {
      return widget.text.toPlainText();
    }
    if (widget is EditableText) {
      return widget.controller.text;
    }
    return null;
  }
}
