import 'package:flutter/material.dart';

import '../domain/widget_identity.dart';

/// Optional explicit target widget that developers can wrap around widgets
/// to provide deterministic identity in complex or dynamic applications.
class AgentationTarget extends StatelessWidget {
  /// The explicit identifier assigned to this target.
  final String id;

  /// The child widget.
  final Widget child;

  const AgentationTarget({super.key, required this.id, required this.child});

  @override
  Widget build(BuildContext context) => child;
}

/// Specialized resolver responsible for determining both structural and human-readable
/// smart identity of an inspected widget according to strict priority order.
class WidgetIdentityResolver {
  /// Resolves the [WidgetIdentity] for [element].
  ///
  /// Priority:
  /// 1. Explicit `AgentationTarget` ancestor or self
  /// 2. Explicit `Key` or `ValueKey`
  /// 3. Smart content/semantics/asset/hint display identification
  /// 4. Widget runtime class name fallback
  WidgetIdentity resolveIdentity(
    Element element, {
    RenderObject? renderObject,
  }) {
    final widget = element.widget;
    final typeName = widget.runtimeType.toString();

    // 1. Check for AgentationTarget on widget or immediate ancestors
    String? explicitTargetId;
    if (widget is AgentationTarget) {
      explicitTargetId = widget.id;
    } else {
      element.visitAncestorElements((ancestor) {
        if (ancestor.widget is AgentationTarget) {
          explicitTargetId = (ancestor.widget as AgentationTarget).id;
          return false;
        }
        return true;
      });
    }

    final displayName = _resolveSmartDisplayName(
      element,
      widget: widget,
      typeName: typeName,
      renderObject: renderObject,
      explicitTargetId: explicitTargetId,
    );

    if (explicitTargetId != null) {
      return WidgetIdentity(
        id: explicitTargetId!,
        keyString: widget.key?.toString(),
        widgetType: typeName,
        displayName: displayName,
        isExplicitTarget: true,
      );
    }

    // 2. Check for explicit Key on widget
    final key = widget.key;
    final keyString = key?.toString();

    if (keyString != null && !_isInternalKey(key!)) {
      return WidgetIdentity(
        id: keyString,
        keyString: keyString,
        widgetType: typeName,
        displayName: displayName,
        isExplicitTarget: false,
      );
    }

    // 3. Fallback: Type name with stable positional or element hash
    final id = '${typeName}_${element.hashCode}';
    return WidgetIdentity(
      id: id,
      keyString: keyString,
      widgetType: typeName,
      displayName: displayName,
      isExplicitTarget: false,
    );
  }

  /// Resolves a concise, grep-friendly smart label matching upstream Agentation's
  /// element identification rules adapted for Flutter widgets.
  String? _resolveSmartDisplayName(
    Element element, {
    required Widget widget,
    required String typeName,
    RenderObject? renderObject,
    String? explicitTargetId,
  }) {
    if (explicitTargetId != null && explicitTargetId.trim().isNotEmpty) {
      return '$typeName#$explicitTargetId';
    }

    // IconButton / FloatingActionButton tooltip & semantics
    if (widget is IconButton) {
      final tip = widget.tooltip?.trim();
      if (tip != null && tip.isNotEmpty) {
        return '$typeName "${_clip(tip, 28)}"';
      }
    }
    if (widget is FloatingActionButton) {
      final tip = widget.tooltip?.trim();
      if (tip != null && tip.isNotEmpty) {
        return '$typeName "${_clip(tip, 28)}"';
      }
    }

    // Button / Interactive controls: extract label or child text
    if (widget is ButtonStyleButton ||
        widget is MaterialButton ||
        typeName.contains('Button')) {
      final label =
          _extractShallowText(element, maxDepth: 6) ??
          _extractSemanticsLabel(element, renderObject);
      if (label != null) {
        return '$typeName "${_clip(label, 28)}"';
      }
    }

    // Form Inputs: labelText / hintText / semantics
    if (widget is TextField) {
      final dec = widget.decoration;
      final hint = (dec?.labelText ?? dec?.hintText)?.trim();
      if (hint != null && hint.isNotEmpty) {
        return 'TextField "${_clip(hint, 28)}"';
      }
    }
    if (typeName == 'TextFormField') {
      final decHint = _extractShallowHintOrLabel(element);
      if (decHint != null) {
        return 'TextFormField "${_clip(decHint, 28)}"';
      }
    }

    // Images: semanticLabel, asset filename, or network URL basename
    if (widget is Image) {
      final sem = widget.semanticLabel?.trim();
      if (sem != null && sem.isNotEmpty) {
        return 'Image[semantic="$sem"]';
      }
      final provider = widget.image;
      if (provider is AssetImage) {
        final file = provider.assetName.split('/').last;
        return 'Image[$file]';
      }
      if (provider is NetworkImage) {
        final seg = Uri.tryParse(provider.url)?.pathSegments.lastOrNull;
        if (seg != null && seg.isNotEmpty) {
          return 'Image[$seg]';
        }
      }
    }

    // Icons: semanticLabel
    if (widget is Icon && widget.semanticLabel?.trim().isNotEmpty == true) {
      return 'Icon "${_clip(widget.semanticLabel!.trim(), 24)}"';
    }

    // Text / RichText / SelectableText: quoted content snippet
    if (widget is Text) {
      final t = (widget.data ?? widget.textSpan?.toPlainText())
          ?.replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (t != null && t.isNotEmpty) {
        return 'Text "${_clip(t, 32)}"';
      }
    } else if (widget is RichText) {
      final t = widget.text
          .toPlainText()
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (t.isNotEmpty) {
        return 'Text "${_clip(t, 32)}"';
      }
    }

    // Developer Key (clean ValueKey text without wrapper brackets)
    if (widget.key != null && !_isInternalKey(widget.key!)) {
      final cleanKey = _cleanKeyString(widget.key!);
      if (cleanKey != null) {
        return '$typeName[$cleanKey]';
      }
    }

    // Semantics label fallback
    final semLabel = _extractSemanticsLabel(element, renderObject);
    if (semLabel != null) {
      return '$typeName "${_clip(semLabel, 28)}"';
    }

    return null;
  }

  static String _clip(String value, int maxLen) {
    final cleaned = value.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (cleaned.length <= maxLen) return cleaned;
    return '${cleaned.substring(0, maxLen)}...';
  }

  static String? _cleanKeyString(Key key) {
    if (key is ValueKey) {
      final v = key.value.toString().trim();
      return v.isNotEmpty ? v : null;
    }
    final raw = key.toString().replaceAll(RegExp(r"^\[<'|'>\]$"), '').trim();
    return raw.isNotEmpty ? raw : null;
  }

  static String? _extractShallowText(Element root, {int maxDepth = 5}) {
    String? found;
    void walk(Element el, int depth) {
      if (found != null || depth > maxDepth) return;
      final w = el.widget;
      if (w is Text) {
        final t = (w.data ?? w.textSpan?.toPlainText())?.trim();
        if (t != null && t.isNotEmpty) {
          found = t;
          return;
        }
      } else if (w is RichText) {
        final t = w.text.toPlainText().trim();
        if (t.isNotEmpty) {
          found = t;
          return;
        }
      }
      el.visitChildren((child) => walk(child, depth + 1));
    }

    walk(root, 0);
    return found;
  }

  static String? _extractShallowHintOrLabel(Element root) {
    String? found;
    void walk(Element el, int depth) {
      if (found != null || depth > 6) return;
      if (el.widget is TextField) {
        final dec = (el.widget as TextField).decoration;
        final text = (dec?.labelText ?? dec?.hintText)?.trim();
        if (text != null && text.isNotEmpty) {
          found = text;
          return;
        }
      }
      el.visitChildren((child) => walk(child, depth + 1));
    }

    walk(root, 0);
    return found;
  }

  static String? _extractSemanticsLabel(Element element, RenderObject? ro) {
    if (element.widget is Semantics) {
      final label = (element.widget as Semantics).properties.label?.trim();
      if (label != null && label.isNotEmpty) return label;
    }
    try {
      final node = ro?.debugSemantics;
      final label = node?.label.trim();
      if (label != null && label.isNotEmpty) return label;
    } catch (_) {}
    return null;
  }

  static bool _isInternalKey(Key key) {
    final str = key.toString();
    return str.contains('ink renderer') ||
        str.contains('GlobalKey#') ||
        str.startsWith('[_');
  }
}
