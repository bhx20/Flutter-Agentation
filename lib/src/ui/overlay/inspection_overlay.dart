/// Full-screen visual inspection and interaction canvas layer.
///
/// Intercepts pointer events to perform hit-testing, render active element bounding boxes,
/// draw freeform strokes, manage marquee selections, and render annotation markers and cards.
library;

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import '../../core/agentation_controller.dart';
import '../../core/agentation_keymap.dart';
import '../../core/agentation_logger.dart';
import '../../core/agentation_state.dart';
import '../../domain/annotation.dart';
import '../../domain/annotation_status.dart';
import '../../domain/drawing_stroke.dart';
import '../../domain/marker_color.dart';
import '../../domain/pending_placement.dart';
import '../../domain/widget_bounds.dart';
import '../../domain/widget_context.dart';
import '../../domain/widget_identity.dart';
import '../../domain/widget_inspection_result.dart';
import '../modes/area_selection_handler.dart';
import '../modes/draw_canvas_painter.dart';
import '../design/component_palette.dart';
import '../design/rearrange_controller.dart';
import '../design/realistic_skeleton_preview.dart';
import '../design/skeleton_templates.dart';
import '../design/spatial_guide_painter.dart';
import 'annotation_marker.dart';
import 'annotation_popup.dart';
import 'component_placement_dialog.dart';
import 'freeze_overlay.dart';
import 'highlight_style.dart';
import 'placed_component_preview.dart';
import '../../theme/agentation_colors.dart';
import '../../theme/agentation_radii.dart';
import '../../theme/agentation_typography.dart';
import 'widget_highlight.dart';

class _MarkersVisibilityState {
  const _MarkersVisibilityState({
    required this.isVisible,
    required this.isExiting,
    required this.cachedAnnotationsForExit,
  });

  final bool isVisible;
  final bool isExiting;
  final List<Annotation> cachedAnnotationsForExit;
}

/// Overlay widget managing gesture interception, pointer inspection, and multi-mode presentation.
class InspectionOverlay extends StatefulWidget {
  const InspectionOverlay({
    super.key,
    required this.child,
    required this.controller,
    this.highlightStyle = const HighlightStyle(),
    this.onWidgetSelected,
    this.overlayChild,
  });

  /// The underlying host application widget tree.
  final Widget child;

  /// The inspection controller.
  final AgentationController controller;

  /// Presentation styling for highlights.
  final HighlightStyle highlightStyle;

  /// Optional callback invoked when a widget is inspected and selected.
  final void Function(WidgetInspectionResult result)? onWidgetSelected;

  /// Optional widget displayed in the overlay above the gesture layer (e.g. floating toolbar).
  final Widget? overlayChild;

  @override
  State<InspectionOverlay> createState() => _InspectionOverlayState();
}

class _DrawingCanvasState {
  final List<DrawingStroke> completedStrokes;
  final List<Offset> activeStrokePoints;

  const _DrawingCanvasState({
    required this.completedStrokes,
    required this.activeStrokePoints,
  });

  bool get isNotEmpty =>
      completedStrokes.isNotEmpty || activeStrokePoints.isNotEmpty;
}

class _InspectionOverlayState extends State<InspectionOverlay> {
  final GlobalKey _hostAppKey = GlobalKey();
  final AreaSelectionHandler _areaHandler = AreaSelectionHandler();
  final ValueNotifier<_DrawingCanvasState> _drawingNotifier =
      ValueNotifier<_DrawingCanvasState>(
        const _DrawingCanvasState(completedStrokes: [], activeStrokePoints: []),
      );
  final ValueNotifier<WidgetBounds?> _activeMarqueeBoundsNotifier =
      ValueNotifier<WidgetBounds?>(null);
  final ValueNotifier<bool> _showComponentPaletteNotifier = ValueNotifier<bool>(
    true,
  );
  final ValueNotifier<SkeletonTemplate?> _selectedTemplateNotifier =
      ValueNotifier<SkeletonTemplate?>(null);
  final RearrangeController _rearrangeController = RearrangeController();
  final ValueNotifier<WidgetInspectionResult?> _activeRearrangeTargetNotifier =
      ValueNotifier<WidgetInspectionResult?>(null);
  final ValueNotifier<WidgetBounds?> _activeRearrangeBoundsNotifier =
      ValueNotifier<WidgetBounds?>(null);
  final ValueNotifier<Offset?> _draggedTemplateOffsetNotifier =
      ValueNotifier<Offset?>(null);
  Offset? _lastHoverPosition;
  DateTime? _lastHoverTime;
  Timer? _hoverThrottleTimer;
  final ValueNotifier<Offset?> _hoverPositionNotifier = ValueNotifier<Offset?>(
    null,
  );
  final ValueNotifier<String?> _hoveredAnnotationIdNotifier =
      ValueNotifier<String?>(null);
  final ValueNotifier<List<Rect>> _activeTextSelectionRectsNotifier =
      ValueNotifier<List<Rect>>(const []);
  final ValueNotifier<MouseCursor> _hoverCursorNotifier =
      ValueNotifier<MouseCursor>(SystemMouseCursors.precise);
  RenderParagraph? _activeTextParagraph;
  RenderParagraph? _selectedTextParagraph;
  Offset? _selectedTextLocalStart;
  Offset? _selectedTextLocalEnd;
  Timer? _hoverClearTimer;

  void _setHoveredAnnotation(String? id, {bool delayClear = false}) {
    _hoverClearTimer?.cancel();
    if (id != null) {
      _hoveredAnnotationIdNotifier.value = id;
    } else if (delayClear) {
      _hoverClearTimer = Timer(const Duration(milliseconds: 150), () {
        if (mounted) {
          _hoveredAnnotationIdNotifier.value = null;
        }
      });
    } else {
      _hoveredAnnotationIdNotifier.value = null;
    }
  }

  Offset? _pointerDownPosition;
  Offset? _lastDragPosition;
  bool _isDraggingToScroll = false;
  bool _isMarqueeDragging = false;
  ScrollPosition? _dragScrollPosition;

  bool _lastShouldShowMarkers = false;
  Timer? _markersExitTimer;
  late final ValueNotifier<_MarkersVisibilityState> _markersVisibilityNotifier =
      ValueNotifier<_MarkersVisibilityState>(
        _MarkersVisibilityState(
          isVisible: _lastShouldShowMarkers,
          isExiting: false,
          cachedAnnotationsForExit: const [],
        ),
      );

  bool _isTextWidget(WidgetInspectionResult? res) {
    if (res == null) return false;
    final type = res.identity.widgetType;
    return type == 'Text' ||
        type == 'RichText' ||
        type == 'SelectableText' ||
        type == 'EditableText' ||
        type == 'TextField' ||
        type == 'TextFormField';
  }

  bool _isInteractiveControlWidget(String type) {
    return type.contains('Button') ||
        type.contains('Chip') ||
        type == 'Switch' ||
        type == 'Checkbox' ||
        type == 'Radio' ||
        type == 'Slider' ||
        type == 'ListTile' ||
        type == 'Tab';
  }

  ScrollPosition? _findScrollPositionAt(
    Offset position, {
    Axis axis = Axis.vertical,
    double? delta,
  }) {
    try {
      final targetBox = widget.controller.engine.hitTestEngine
          .findTargetRenderBox(
            position,
            rootRenderObject: _hostRenderObject,
            ignoredRenderObjects: widget.controller.engine.ignoredRenderObjects,
          );
      if (targetBox != null) {
        Element? element = widget.controller.engine.elementInspector
            .findElementForRenderObject(
              targetBox,
              rootElement: _hostAppKey.currentContext as Element?,
            );
        Element? currentElement = element;
        ScrollPosition? candidate;
        while (currentElement != null) {
          final scrollable = Scrollable.maybeOf(currentElement);
          if (scrollable != null) {
            final pos = scrollable.position;
            if (pos.axis == axis) {
              if (delta != null) {
                final canScrollDown = pos.pixels < pos.maxScrollExtent;
                final canScrollUp = pos.pixels > pos.minScrollExtent;
                if ((delta > 0 && canScrollDown) ||
                    (delta < 0 && canScrollUp)) {
                  return pos;
                }
                candidate ??= pos;
              } else {
                return pos;
              }
            }
            Element? outsideScrollable;
            scrollable.context.visitAncestorElements((ancestor) {
              outsideScrollable = ancestor;
              return false;
            });
            currentElement = outsideScrollable;
          } else {
            break;
          }
        }
        if (candidate != null) return candidate;
      }
    } catch (_) {}
    return null;
  }

  ScrollPosition? _cachedPrimaryScrollPosition;
  bool _hasSearchedForScrollPosition = false;

  ScrollPosition? _getPrimaryScrollPosition({Axis axis = Axis.vertical}) {
    if (_cachedPrimaryScrollPosition != null &&
        _cachedPrimaryScrollPosition!.axis == axis) {
      try {
        if (_cachedPrimaryScrollPosition!.hasPixels) {
          return _cachedPrimaryScrollPosition;
        }
      } catch (_) {
        _cachedPrimaryScrollPosition = null;
      }
    }

    if (_hasSearchedForScrollPosition) {
      return _cachedPrimaryScrollPosition;
    }

    _hasSearchedForScrollPosition = true;
    _cachedPrimaryScrollPosition = _findAnyScrollPosition(axis: axis);
    return _cachedPrimaryScrollPosition;
  }

  ScrollPosition? _findAnyScrollPosition({Axis axis = Axis.vertical}) {
    ScrollPosition? found;
    final root = _hostAppKey.currentContext as Element?;
    if (root != null && root.mounted) {
      void search(Element el) {
        if (found != null) return;
        final w = el.widget;
        if (w is Scrollable) {
          try {
            final state = (el as StatefulElement).state;
            if (state is ScrollableState) {
              if (state.position.axis == axis) {
                found = state.position;
                return;
              }
            }
          } catch (_) {}
        }
        el.visitChildren(search);
      }

      search(root);
    }
    return found;
  }

  final ValueNotifier<int> _scrollVersion = ValueNotifier<int>(0);
  bool _hasScheduledScrollPostFrameCallback = false;

  void _schedulePostFrameScrollUpdate() {
    if (_hasScheduledScrollPostFrameCallback) return;
    _hasScheduledScrollPostFrameCallback = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _hasScheduledScrollPostFrameCallback = false;
      if (mounted) {
        if (_selectedTextParagraph != null &&
            _selectedTextParagraph!.attached &&
            _selectedTextLocalStart != null &&
            _selectedTextLocalEnd != null) {
          final updatedBoxes = widget.controller.engine.textResolver
              .getSelectionBoxes(
                _selectedTextParagraph!,
                _selectedTextParagraph!.localToGlobal(_selectedTextLocalStart!),
                _selectedTextParagraph!.localToGlobal(_selectedTextLocalEnd!),
              );
          if (updatedBoxes.isNotEmpty) {
            _activeTextSelectionRectsNotifier.value = updatedBoxes;
          }
        }
        _scrollVersion.value++;
      }
    });
  }

  Rect? _findViewportForRenderBox(RenderBox renderBox) {
    if (!renderBox.attached) return null;
    try {
      // Direct render tree walk: locate RenderViewportBase in microseconds without heavy element tree lookups
      RenderObject? cur = renderBox.parent;
      while (cur != null) {
        if (cur is RenderViewportBase && cur.attached && cur.hasSize) {
          return cur.localToGlobal(Offset.zero) & cur.size;
        }
        cur = cur.parent;
      }
    } catch (_) {}
    return null;
  }

  Rect? _findViewportForPosition(ScrollPosition position) {
    try {
      final context = position.context;
      if (context is ScrollableState) {
        final ro = context.context.findRenderObject();
        if (ro is RenderBox && ro.attached && ro.hasSize) {
          return ro.localToGlobal(Offset.zero) & ro.size;
        }
      }
    } catch (_) {}
    return null;
  }

  /// Dynamically computes the pixel-accurate current on-screen coordinates for [annotation],
  /// taking into account live RenderBox position, scroll offsets, and viewport bounds.
  /// Returns null if the annotated element is scrolled completely out of its visible viewport.
  WidgetBounds? _resolveCurrentBounds(Annotation annotation) {
    // 1. Fixed element (e.g. AppBar, bottom navigation bar, floating action button)
    if (annotation.isFixed) {
      return annotation.bounds;
    }

    RenderBox? targetBox;
    ScrollPosition? scrollPos;
    try {
      targetBox = widget.controller.engine.getRenderBox(
        annotation.targetWidget.id,
      );
      if (targetBox != null && targetBox.attached) {
        // Fast-path: locate viewport offset directly in render tree in microseconds
        RenderObject? cur = targetBox.parent;
        while (cur != null) {
          if (cur is RenderViewportBase) {
            final offset = cur.offset;
            if (offset is ScrollPosition) {
              scrollPos = offset;
              break;
            }
          }
          cur = cur.parent;
        }
        if (scrollPos == null) {
          final element = widget.controller.engine.elementInspector
              .findElementForRenderObject(
                targetBox,
                rootElement: _hostAppKey.currentContext as Element?,
              );
          if (element != null && element.mounted) {
            final scrollable = Scrollable.maybeOf(element);
            scrollPos = scrollable?.position;
          }
        }
      }
    } catch (_) {}

    scrollPos ??= _getPrimaryScrollPosition();

    double currentX = annotation.bounds.x;
    double currentY = annotation.bounds.y;
    double currentWidth = annotation.bounds.width;
    double currentHeight = annotation.bounds.height;

    bool hasLiveBox = false;
    if (targetBox != null && targetBox.attached && targetBox.hasSize) {
      try {
        final globalPos = targetBox.localToGlobal(Offset.zero);
        currentX = globalPos.dx;
        currentY = globalPos.dy;
        currentWidth = targetBox.size.width;
        currentHeight = targetBox.size.height;
        hasLiveBox = true;
      } catch (_) {}
    }

    if (scrollPos != null) {
      final deltaY = scrollPos.axis == Axis.vertical
          ? scrollPos.pixels - annotation.scrollY
          : 0.0;
      final deltaX = scrollPos.axis == Axis.horizontal
          ? scrollPos.pixels - annotation.scrollX
          : 0.0;

      // If the target RenderBox is not available or hasn't completed its layout pass
      // for this frame yet, reproject immediately from initial bounds using the scroll delta.
      if (!hasLiveBox ||
          (deltaY != 0.0 && (currentY - annotation.bounds.y).abs() < 0.01)) {
        currentY = annotation.bounds.y - deltaY;
      }
      if (!hasLiveBox ||
          (deltaX != 0.0 && (currentX - annotation.bounds.x).abs() < 0.01)) {
        currentX = annotation.bounds.x - deltaX;
      }

      final viewport = (targetBox != null && targetBox.attached)
          ? _findViewportForRenderBox(targetBox)
          : _findViewportForPosition(scrollPos);
      if (viewport != null) {
        if (currentY + currentHeight < viewport.top ||
            currentY > viewport.bottom ||
            currentX + currentWidth < viewport.left ||
            currentX > viewport.right) {
          return null; // Scrolled out of visible viewport
        }
      }
    }

    return WidgetBounds(
      x: currentX,
      y: currentY,
      width: currentWidth,
      height: currentHeight,
    );
  }

  WidgetInspectionResult? _resolveLiveResult(WidgetInspectionResult? result) {
    if (result == null || !result.isAvailable) return result;
    if (result.context.isFixed) return result;

    RenderBox? targetBox;
    ScrollPosition? scrollPos;
    try {
      targetBox = widget.controller.engine.getRenderBox(result.identity.id);
      if (targetBox != null && targetBox.attached) {
        // Fast-path: locate viewport offset directly in render tree in microseconds
        RenderObject? cur = targetBox.parent;
        while (cur != null) {
          if (cur is RenderViewportBase) {
            final offset = cur.offset;
            if (offset is ScrollPosition) {
              scrollPos = offset;
              break;
            }
          }
          cur = cur.parent;
        }
        if (scrollPos == null) {
          final element = widget.controller.engine.elementInspector
              .findElementForRenderObject(
                targetBox,
                rootElement: _hostAppKey.currentContext as Element?,
              );
          if (element != null && element.mounted) {
            final scrollable = Scrollable.maybeOf(element);
            scrollPos = scrollable?.position;
          }
        }
      }
    } catch (_) {}

    scrollPos ??= _getPrimaryScrollPosition();

    double currentX = result.bounds.x;
    double currentY = result.bounds.y;
    double currentWidth = result.bounds.width;
    double currentHeight = result.bounds.height;

    bool hasLiveBox = false;
    if (targetBox != null && targetBox.attached && targetBox.hasSize) {
      try {
        final globalPos = targetBox.localToGlobal(Offset.zero);
        currentX = globalPos.dx;
        currentY = globalPos.dy;
        currentWidth = targetBox.size.width;
        currentHeight = targetBox.size.height;
        hasLiveBox = true;
      } catch (_) {}
    }

    if (scrollPos != null) {
      final initialScroll = result.context.scrollOffset ?? 0.0;
      final deltaY = scrollPos.axis == Axis.vertical
          ? scrollPos.pixels - initialScroll
          : 0.0;
      final deltaX = scrollPos.axis == Axis.horizontal
          ? scrollPos.pixels - initialScroll
          : 0.0;

      if (!hasLiveBox ||
          (deltaY != 0.0 && (currentY - result.bounds.y).abs() < 0.01)) {
        currentY = result.bounds.y - deltaY;
      }
      if (!hasLiveBox ||
          (deltaX != 0.0 && (currentX - result.bounds.x).abs() < 0.01)) {
        currentX = result.bounds.x - deltaX;
      }

      final viewport = (targetBox != null && targetBox.attached)
          ? _findViewportForRenderBox(targetBox)
          : _findViewportForPosition(scrollPos);
      if (viewport != null) {
        if (currentY + currentHeight < viewport.top ||
            currentY > viewport.bottom ||
            currentX + currentWidth < viewport.left ||
            currentX > viewport.right) {
          return null; // Scrolled out of visible viewport
        }
      }
    }

    Offset? liveTapPosition;
    if (result.tapPosition != null) {
      if (scrollPos != null) {
        final deltaY = scrollPos.axis == Axis.vertical
            ? scrollPos.pixels - (result.context.scrollOffset ?? 0.0)
            : 0.0;
        final deltaX = scrollPos.axis == Axis.horizontal
            ? scrollPos.pixels - (result.context.scrollOffset ?? 0.0)
            : 0.0;
        liveTapPosition = Offset(
          result.tapPosition!.dx - deltaX,
          result.tapPosition!.dy - deltaY,
        );
      } else {
        liveTapPosition = result.tapPosition;
      }
    }

    return WidgetInspectionResult(
      identity: result.identity,
      bounds: WidgetBounds(
        x: currentX,
        y: currentY,
        width: currentWidth,
        height: currentHeight,
      ),
      context: result.context,
      route: result.route,
      text: result.text,
      ancestors: result.ancestors,
      sourceLocation: result.sourceLocation,
      metadata: result.metadata,
      widgetCode: result.widgetCode,
      isAvailable: true,
      tapPosition: liveTapPosition ?? result.tapPosition,
    );
  }

  void _handlePointerSignal(PointerSignalEvent event) {
    if (!widget.controller.isInspecting ||
        widget.controller.isToolbarMinimized) {
      return;
    }
    if (_isEventOnInteractiveOverlay(event.position)) return;
    if (event is PointerScrollEvent) {
      final axis = event.scrollDelta.dx.abs() > event.scrollDelta.dy.abs()
          ? Axis.horizontal
          : Axis.vertical;
      final delta = axis == Axis.vertical
          ? event.scrollDelta.dy
          : event.scrollDelta.dx;
      final scrollPos =
          _findScrollPositionAt(event.position, axis: axis, delta: delta) ??
          _findAnyScrollPosition(axis: axis);
      if (scrollPos != null && delta != 0) {
        try {
          scrollPos.pointerScroll(delta);
        } catch (e) {
          scrollPos.jumpTo(
            (scrollPos.pixels + delta).clamp(
              scrollPos.minScrollExtent,
              scrollPos.maxScrollExtent,
            ),
          );
        }
        _schedulePostFrameScrollUpdate();
      }
    }
  }

  void _handlePointerPanZoomUpdate(PointerPanZoomUpdateEvent event) {
    if (!widget.controller.isInspecting ||
        widget.controller.isToolbarMinimized) {
      return;
    }
    if (_isEventOnInteractiveOverlay(event.position)) return;
    final axis = event.pan.dx.abs() > event.pan.dy.abs()
        ? Axis.horizontal
        : Axis.vertical;
    final delta = axis == Axis.vertical ? -event.pan.dy : -event.pan.dx;
    final scrollPos =
        _findScrollPositionAt(event.position, axis: axis, delta: delta) ??
        _findAnyScrollPosition(axis: axis);
    if (scrollPos != null && delta != 0) {
      try {
        scrollPos.pointerScroll(delta);
      } catch (_) {
        scrollPos.jumpTo(
          (scrollPos.pixels + delta).clamp(
            scrollPos.minScrollExtent,
            scrollPos.maxScrollExtent,
          ),
        );
      }
      _schedulePostFrameScrollUpdate();
    }
  }

  void _clearActiveTextSelection() {
    _selectedTextParagraph = null;
    _selectedTextLocalStart = null;
    _selectedTextLocalEnd = null;
    _activeTextSelectionRectsNotifier.value = const [];
  }

  void _handlePointerCancel(PointerCancelEvent event) {
    _isDraggingToScroll = false;
    _isMarqueeDragging = false;
    _activeTextParagraph = null;
    _clearActiveTextSelection();
    _activeMarqueeBoundsNotifier.value = null;
    _pointerDownPosition = null;
    _lastDragPosition = null;
    _dragScrollPosition = null;
  }

  @override
  void initState() {
    super.initState();
    _lastShouldShowMarkers = widget.controller.shouldShowMarkers;
    _markersVisibilityNotifier.value = _MarkersVisibilityState(
      isVisible: _lastShouldShowMarkers,
      isExiting: false,
      cachedAnnotationsForExit: const [],
    );
    widget.controller.addListener(_handleMarkersVisibilityChange);
  }

  void _handleMarkersVisibilityChange() {
    _showComponentPaletteNotifier.value =
        widget.controller.isLayoutModeOpen ||
        widget.controller.toolMode == AnnotationToolMode.design;
    if (widget.controller.selectedResult == null &&
        _activeTextSelectionRectsNotifier.value.isNotEmpty) {
      _clearActiveTextSelection();
    }
    final shouldShow = widget.controller.shouldShowMarkers;
    if (shouldShow == _lastShouldShowMarkers) return;
    _lastShouldShowMarkers = shouldShow;

    if (shouldShow) {
      _markersExitTimer?.cancel();
      if (!_markersVisibilityNotifier.value.isVisible ||
          _markersVisibilityNotifier.value.isExiting) {
        _markersVisibilityNotifier.value = const _MarkersVisibilityState(
          isVisible: true,
          isExiting: false,
          cachedAnnotationsForExit: [],
        );
      }
    } else {
      if (widget.controller.settings.hideUntilRestart) {
        _markersExitTimer?.cancel();
        _markersVisibilityNotifier.value = const _MarkersVisibilityState(
          isVisible: false,
          isExiting: false,
          cachedAnnotationsForExit: [],
        );
        return;
      }
      if (_markersVisibilityNotifier.value.isVisible) {
        _markersExitTimer?.cancel();
        final currentAnnotations = List<Annotation>.from(
          widget.controller.annotations,
        );
        final count = currentAnnotations.length;
        final maxDelayMs = count > 0 ? (count - 1) * 20 : 0;
        _markersVisibilityNotifier.value = _MarkersVisibilityState(
          isVisible: true,
          isExiting: true,
          cachedAnnotationsForExit: currentAnnotations,
        );

        // 200ms exit animation duration + max delay + 50ms buffer
        final totalExitMs = 200 + maxDelayMs + 50;
        _markersExitTimer = Timer(Duration(milliseconds: totalExitMs), () {
          if (mounted && !_lastShouldShowMarkers) {
            _markersVisibilityNotifier.value = const _MarkersVisibilityState(
              isVisible: false,
              isExiting: false,
              cachedAnnotationsForExit: [],
            );
          }
        });
      }
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleMarkersVisibilityChange);
    _markersExitTimer?.cancel();
    _hoverThrottleTimer?.cancel();
    _hoverClearTimer?.cancel();
    _hoverPositionNotifier.dispose();
    _hoverCursorNotifier.dispose();
    _drawingNotifier.dispose();
    _activeMarqueeBoundsNotifier.dispose();
    _activeTextSelectionRectsNotifier.dispose();
    _showComponentPaletteNotifier.dispose();
    _selectedTemplateNotifier.dispose();
    _activeRearrangeTargetNotifier.dispose();
    _activeRearrangeBoundsNotifier.dispose();
    _draggedTemplateOffsetNotifier.dispose();
    _hoveredAnnotationIdNotifier.dispose();
    _markersVisibilityNotifier.dispose();
    _scrollVersion.dispose();
    super.dispose();
  }

  @override
  void reassemble() {
    super.reassemble();
    _markersExitTimer?.cancel();
    _lastShouldShowMarkers = widget.controller.shouldShowMarkers;
    _markersVisibilityNotifier.value = _MarkersVisibilityState(
      isVisible: _lastShouldShowMarkers,
      isExiting: false,
      cachedAnnotationsForExit: const [],
    );
    _hoverThrottleTimer?.cancel();
    _lastHoverPosition = null;
    _lastHoverTime = null;
    _hoverPositionNotifier.value = null;
    _hoveredAnnotationIdNotifier.value = null;
    _cachedPrimaryScrollPosition = null;
    _hasSearchedForScrollPosition = false;
    _dragScrollPosition = null;
    _isDraggingToScroll = false;
    _isMarqueeDragging = false;
    _activeTextParagraph = null;
    _clearActiveTextSelection();
    _hoverCursorNotifier.value = SystemMouseCursors.precise;
    _activeMarqueeBoundsNotifier.value = null;
    _draggedTemplateOffsetNotifier.value = null;
    widget.controller.clearCaches();
    if (widget.controller.hoveredResult != null) {
      widget.controller.setHoveredResult(null);
    }
  }

  @override
  void didUpdateWidget(InspectionOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleMarkersVisibilityChange);
      widget.controller.addListener(_handleMarkersVisibilityChange);
      _handleMarkersVisibilityChange();
    }
    if ((widget.controller.isLayoutModeOpen ||
            widget.controller.toolMode == AnnotationToolMode.design) &&
        (!oldWidget.controller.isLayoutModeOpen &&
            oldWidget.controller.toolMode != AnnotationToolMode.design)) {
      _showComponentPaletteNotifier.value = true;
    } else if (!widget.controller.isLayoutModeOpen &&
        widget.controller.toolMode != AnnotationToolMode.design &&
        (oldWidget.controller.isLayoutModeOpen ||
            oldWidget.controller.toolMode == AnnotationToolMode.design)) {
      _showComponentPaletteNotifier.value = false;
    }
  }

  RenderObject? get _hostRenderObject =>
      _hostAppKey.currentContext?.findRenderObject();

  bool _isEventOnToolbar(Offset position) {
    final bounds = widget.controller.toolbarBounds;
    if (bounds == null) return false;
    return bounds.inflate(4.0).contains(position);
  }

  bool _isEventOnInteractiveOverlay(Offset position) {
    if (_isEventOnToolbar(position)) return true;
    if (widget.controller.pendingPlacement != null) return true;
    final pBounds = widget.controller.popupBounds;
    if (pBounds != null && pBounds.inflate(8.0).contains(position)) return true;
    final fBounds = widget.controller.flyoutBounds;
    if (fBounds != null && fBounds.inflate(8.0).contains(position)) return true;
    return false;
  }

  RenderParagraph? _findTextParagraphAt(Offset position) {
    return widget.controller.engine.hitTestEngine.findTextParagraphAt(
      position,
      rootRenderObject: _hostRenderObject,
      ignoredRenderObjects: widget.controller.engine.ignoredRenderObjects,
    );
  }

  void _selectMultiGroup(
    List<WidgetInspectionResult> targets, {
    Offset? tapPosition,
  }) {
    if (targets.isEmpty) return;
    double minX = double.infinity;
    double minY = double.infinity;
    double maxX = double.negativeInfinity;
    double maxY = double.negativeInfinity;
    for (final t in targets) {
      minX = math.min(minX, t.bounds.x);
      minY = math.min(minY, t.bounds.y);
      maxX = math.max(maxX, t.bounds.x + t.bounds.width);
      maxY = math.max(maxY, t.bounds.y + t.bounds.height);
    }
    final first = targets.first;
    final groupResult = WidgetInspectionResult(
      identity: WidgetIdentity(
        id: 'multi_${targets.length}_${DateTime.now().millisecondsSinceEpoch}',
        widgetType: 'MultiSelect',
      ),
      bounds: WidgetBounds(
        x: minX,
        y: minY,
        width: maxX - minX,
        height: maxY - minY,
      ),
      context: first.context,
      route: first.route,
      text: '${targets.length} widgets selected',
      ancestors: first.ancestors,
      sourceLocation: first.sourceLocation,
      tapPosition: tapPosition ?? Offset(maxX, minY),
    );
    widget.controller.selectResult(groupResult);
    widget.onWidgetSelected?.call(groupResult);
  }

  void _handlePointerDown(PointerDownEvent event) {
    if (!widget.controller.isInspecting ||
        widget.controller.isToolbarMinimized) {
      return;
    }
    if (_isEventOnInteractiveOverlay(event.position)) return;

    final selectedTemplate = _selectedTemplateNotifier.value;
    if (selectedTemplate != null) {
      final scrollPos =
          _findScrollPositionAt(event.position) ?? _findAnyScrollPosition();
      final treePlacement = widget.controller.engine.resolveTreePlacement(
        event.position,
        rootRenderObject: _hostRenderObject,
        rootElement: _hostAppKey.currentContext as Element?,
      );

      _selectedTemplateNotifier.value = null;
      widget.controller.promptPlacement(
        template: selectedTemplate,
        position: event.position,
        treePlacement: treePlacement,
        scrollPos: scrollPos,
      );
      return;
    }

    final toolMode = widget.controller.toolMode;

    if (toolMode == AnnotationToolMode.design) {
      try {
        final result = widget.controller.engine.inspectAt(
          event.position,
          rootRenderObject: _hostRenderObject,
          rootElement: _hostAppKey.currentContext as Element?,
        );
        if (result.isAvailable) {
          _rearrangeController.startDrag(event.position, bounds: result.bounds);
          _activeRearrangeTargetNotifier.value = result;
          _activeRearrangeBoundsNotifier.value = result.bounds;
          return;
        }
      } catch (_) {}
      return;
    }

    if (toolMode == AnnotationToolMode.area) {
      _areaHandler.onPanStart(event.position);
      _activeMarqueeBoundsNotifier.value = _areaHandler.currentBounds;
      return;
    }

    if (toolMode == AnnotationToolMode.draw) {
      _drawingNotifier.value = _DrawingCanvasState(
        completedStrokes: _drawingNotifier.value.completedStrokes,
        activeStrokePoints: [event.position],
      );
      return;
    }

    // Pointer & MultiSelect modes: prepare for text-range drag, marquee selection, drag-to-scroll, or tap-selection
    _pointerDownPosition = event.position;
    _lastDragPosition = event.position;
    _isDraggingToScroll = false;
    _isMarqueeDragging = false;
    _activeTextParagraph =
        (event.kind == PointerDeviceKind.mouse &&
            toolMode == AnnotationToolMode.pointer &&
            !HardwareKeyboard.instance.isShiftPressed)
        ? _findTextParagraphAt(event.position)
        : null;
    _clearActiveTextSelection();
    _dragScrollPosition =
        _findScrollPositionAt(event.position) ?? _findAnyScrollPosition();
  }

  void _handlePointerMove(PointerMoveEvent event) {
    if (!widget.controller.isInspecting) return;
    if (_isEventOnInteractiveOverlay(event.position)) return;

    final toolMode = widget.controller.toolMode;

    if (toolMode == AnnotationToolMode.area && _areaHandler.isDragging) {
      _areaHandler.onPanUpdate(event.position);
      _activeMarqueeBoundsNotifier.value = _areaHandler.currentBounds;
      return;
    }

    if (toolMode == AnnotationToolMode.design &&
        _rearrangeController.isDragging) {
      _rearrangeController.updateDrag(event.position);
      _activeRearrangeBoundsNotifier.value = _rearrangeController.currentBounds;
      return;
    }

    if (toolMode == AnnotationToolMode.draw &&
        _drawingNotifier.value.activeStrokePoints.isNotEmpty) {
      _drawingNotifier.value = _DrawingCanvasState(
        completedStrokes: _drawingNotifier.value.completedStrokes,
        activeStrokePoints: [
          ..._drawingNotifier.value.activeStrokePoints,
          event.position,
        ],
      );
      return;
    }

    // Drag handling for pointer and multiSelect modes:
    // Mouse drag over text highlights exact text range; otherwise initiates marquee selection.
    // Touch drag initiates natural list scrolling (preserving mobile scroll tests).
    if (_pointerDownPosition != null) {
      final totalDelta = (event.position - _pointerDownPosition!).distance;

      if (event.kind == PointerDeviceKind.mouse &&
          _activeTextParagraph != null &&
          _activeTextParagraph!.attached &&
          !_isMarqueeDragging) {
        final localMove = _activeTextParagraph!.globalToLocal(event.position);
        final hasSelection = _activeTextSelectionRectsNotifier.value.isNotEmpty;
        final tolerance = hasSelection ? 40.0 : 20.0;
        final withinParagraphBand = _activeTextParagraph!.paintBounds
            .inflate(tolerance)
            .contains(localMove);
        if ((withinParagraphBand || hasSelection) && totalDelta > 4.0) {
          final boxes = widget.controller.engine.textResolver.getSelectionBoxes(
            _activeTextParagraph!,
            _pointerDownPosition!,
            event.position,
          );
          if (boxes.isNotEmpty) {
            _activeTextSelectionRectsNotifier.value = boxes;
            return;
          }
        } else if (!withinParagraphBand && !hasSelection && totalDelta > 20.0) {
          // User dragged well outside text paragraph -> switch cleanly to marquee
          _activeTextParagraph = null;
          _activeTextSelectionRectsNotifier.value = const [];
        }
      }

      if (event.kind == PointerDeviceKind.mouse) {
        if (!_isMarqueeDragging && totalDelta > 8.0) {
          _isMarqueeDragging = true;
        }
        if (_isMarqueeDragging) {
          final left = math.min(_pointerDownPosition!.dx, event.position.dx);
          final top = math.min(_pointerDownPosition!.dy, event.position.dy);
          final width = (event.position.dx - _pointerDownPosition!.dx).abs();
          final height = (event.position.dy - _pointerDownPosition!.dy).abs();
          _activeMarqueeBoundsNotifier.value = WidgetBounds(
            x: left,
            y: top,
            width: width,
            height: height,
          );
          return;
        }
      } else if (_dragScrollPosition != null) {
        if (!_isDraggingToScroll && totalDelta > 8.0) {
          _isDraggingToScroll = true;
        }

        if (_isDraggingToScroll && _lastDragPosition != null) {
          final delta = _dragScrollPosition!.axis == Axis.horizontal
              ? event.position.dx - _lastDragPosition!.dx
              : event.position.dy - _lastDragPosition!.dy;
          _lastDragPosition = event.position;
          if (delta != 0) {
            final canScroll = delta > 0
                ? _dragScrollPosition!.pixels >
                      _dragScrollPosition!.minScrollExtent
                : _dragScrollPosition!.pixels <
                      _dragScrollPosition!.maxScrollExtent;
            if (!canScroll) {
              final enclosing = _findScrollPositionAt(
                event.position,
                axis: _dragScrollPosition!.axis,
                delta: -delta,
              );
              if (enclosing != null) {
                _dragScrollPosition = enclosing;
              }
            }
            final target = (_dragScrollPosition!.pixels - delta).clamp(
              _dragScrollPosition!.minScrollExtent,
              _dragScrollPosition!.maxScrollExtent,
            );
            _dragScrollPosition!.jumpTo(target);
            _schedulePostFrameScrollUpdate();
          }
          return;
        }
      }
    }
  }

  void _handlePointerUp(PointerUpEvent event) {
    if (!widget.controller.isInspecting) return;

    final toolMode = widget.controller.toolMode;

    if (toolMode == AnnotationToolMode.design &&
        _rearrangeController.isDragging) {
      final target = _activeRearrangeTargetNotifier.value;
      _activeRearrangeTargetNotifier.value = null;
      _activeRearrangeBoundsNotifier.value = null;

      if (target != null) {
        final treePlacement = widget.controller.engine.resolveTreePlacement(
          event.position,
          draggedIdentity: target.identity,
          rootRenderObject: _hostRenderObject,
          rootElement: _hostAppKey.currentContext as Element?,
        );

        final rearrangeData = _rearrangeController.endDrag(
          relativeTarget: treePlacement.relativeTarget,
          direction: treePlacement.direction,
          parentWidget: treePlacement.parentWidget,
          siblingBefore: treePlacement.siblingBefore,
          siblingAfter: treePlacement.siblingAfter,
          childIndex: treePlacement.childIndex,
          totalChildren: treePlacement.totalChildren,
          treePlacement: treePlacement.description,
        );

        if (rearrangeData.distanceMoved > 5.0) {
          final targetName = target.text?.isNotEmpty == true
              ? "${target.identity.widgetType} ('${target.text}')"
              : target.identity.widgetType;

          final comment = widget.controller.engine.treePlacementResolver
              .formatComment(
                action: 'Move',
                targetLabel: targetName,
                placement: treePlacement,
              );

          widget.controller.createRearrangeAnnotation(
            rearrange: rearrangeData,
            targetIdentity: target.identity,
            comment: comment,
            isFixed: target.context.isFixed,
            scrollY: target.context.scrollOffset,
            metadata: {
              'parentWidget': treePlacement.parentWidget,
              'direction': treePlacement.direction,
              if (treePlacement.relativeTarget != null)
                'relativeTarget': treePlacement.relativeTarget,
              if (treePlacement.siblingBefore != null)
                'siblingBefore': treePlacement.siblingBefore,
              if (treePlacement.siblingAfter != null)
                'siblingAfter': treePlacement.siblingAfter,
              if (treePlacement.childIndex != null)
                'childIndex': treePlacement.childIndex,
              if (treePlacement.parentBreadcrumb != null)
                'parentBreadcrumb': treePlacement.parentBreadcrumb,
              'treePlacement': treePlacement.description,
            },
          );
        }
      } else {
        _rearrangeController.endDrag();
      }
      return;
    }

    if (toolMode == AnnotationToolMode.area && _areaHandler.isDragging) {
      final completed = _areaHandler.onPanEnd();
      _activeMarqueeBoundsNotifier.value = null;

      if (completed != null) {
        final scrollPos =
            _findScrollPositionAt(Offset(completed.x, completed.y)) ??
            _findAnyScrollPosition();
        final centerPos = Offset(
          completed.x + completed.width / 2,
          completed.y + completed.height / 2,
        );
        final underlying = widget.controller.engine.inspectAt(
          centerPos,
          rootRenderObject: _hostRenderObject,
          rootElement: _hostAppKey.currentContext as Element?,
        );

        final String? areaPath =
            underlying.isAvailable && underlying.pathString.isNotEmpty
            ? 'Area in ${underlying.pathString}'
            : null;

        final areaResult = WidgetInspectionResult(
          identity: WidgetIdentity(
            id: 'area_${DateTime.now().millisecondsSinceEpoch}',
            widgetType: 'AreaSelection',
          ),
          bounds: completed,
          context: WidgetContext(
            isFixed: scrollPos == null,
            scrollOffset: scrollPos?.pixels,
            scrollAxis: scrollPos?.axis.name,
          ),
          ancestors: underlying.isAvailable ? underlying.ancestors : const [],
          metadata: {'path': ?areaPath},
          sourceLocation: underlying.isAvailable
              ? underlying.sourceLocation
              : null,
        );
        widget.controller.selectResult(areaResult);
        widget.onWidgetSelected?.call(areaResult);
      }
      return;
    }

    if (toolMode == AnnotationToolMode.draw &&
        _drawingNotifier.value.activeStrokePoints.isNotEmpty) {
      final activeMarkerColor = MarkerColor.findById(
        widget.controller.settings.markerColorId,
      ).color;
      final stroke = DrawingStroke(
        points: List.unmodifiable(_drawingNotifier.value.activeStrokePoints),
        color: activeMarkerColor,
      );
      _drawingNotifier.value = _DrawingCanvasState(
        completedStrokes: [..._drawingNotifier.value.completedStrokes, stroke],
        activeStrokePoints: const [],
      );

      final double minX = stroke.points.map((p) => p.dx).reduce(math.min);
      final double maxX = stroke.points.map((p) => p.dx).reduce(math.max);
      final double minY = stroke.points.map((p) => p.dy).reduce(math.min);
      final double maxY = stroke.points.map((p) => p.dy).reduce(math.max);

      final scrollPos =
          _findScrollPositionAt(Offset(minX, minY)) ?? _findAnyScrollPosition();
      final drawResult = WidgetInspectionResult(
        identity: WidgetIdentity(
          id: 'draw_${DateTime.now().millisecondsSinceEpoch}',
          widgetType: 'FreehandDrawing',
        ),
        bounds: WidgetBounds(
          x: minX,
          y: minY,
          width: math.max(20.0, maxX - minX),
          height: math.max(20.0, maxY - minY),
        ),
        context: WidgetContext(
          isFixed: scrollPos == null,
          scrollOffset: scrollPos?.pixels,
          scrollAxis: scrollPos?.axis.name,
        ),
        ancestors: const [],
      );
      widget.controller.selectResult(drawResult);
      return;
    }

    // Text range selection completion (Text mode)
    final activePara = _activeTextParagraph;
    final selRects = _activeTextSelectionRectsNotifier.value;
    _activeTextParagraph = null;

    if (activePara != null &&
        _pointerDownPosition != null &&
        !_isMarqueeDragging &&
        (event.position - _pointerDownPosition!).distance > 4.0) {
      final selectedText = widget.controller.engine.textResolver
          .extractSelectedText(
            activePara,
            _pointerDownPosition!,
            event.position,
          );
      if (selectedText != null && selectedText.isNotEmpty) {
        final downPos = _pointerDownPosition!;
        _pointerDownPosition = null;
        _lastDragPosition = null;
        _dragScrollPosition = null;

        try {
          final hierarchy = widget.controller.engine.inspectHierarchyAt(
            downPos,
            rootRenderObject: _hostRenderObject,
            rootElement: _hostAppKey.currentContext as Element?,
            targetOverride: activePara,
          );
          final rawPrimary = hierarchy.primaryTarget;
          if (rawPrimary.isAvailable) {
            final fullParaText =
                widget.controller.engine.textResolver.extractParagraphText(
                  activePara,
                ) ??
                rawPrimary.text ??
                selectedText;
            final enriched = rawPrimary.copyWith(
              text: fullParaText,
              tapPosition: event.position,
              metadata: {
                ...rawPrimary.metadata,
                'selectedText': selectedText,
                'elementText': fullParaText,
              },
            );
            _selectedTextParagraph = activePara;
            _selectedTextLocalStart = activePara.globalToLocal(downPos);
            _selectedTextLocalEnd = activePara.globalToLocal(event.position);
            if (selRects.isNotEmpty) {
              _activeTextSelectionRectsNotifier.value = selRects;
            }
            widget.controller.selectTargetHierarchy(enriched, hierarchy);
            widget.onWidgetSelected?.call(enriched);
            return;
          }
        } catch (e, stack) {
          AgentationLogger.error('Text selection failed', e, stack);
        }
      }
    }
    _clearActiveTextSelection();

    // Pointer and MultiSelect modes:
    // If this was a marquee drag selection, check for Multi-Select widgets first, else fall back to AreaSelection
    if (_isMarqueeDragging) {
      final completed = _activeMarqueeBoundsNotifier.value;
      _activeMarqueeBoundsNotifier.value = null;
      _isMarqueeDragging = false;
      _pointerDownPosition = null;
      _lastDragPosition = null;
      _dragScrollPosition = null;

      if (completed != null &&
          completed.width > 20.0 &&
          completed.height > 20.0) {
        final completedRect = Rect.fromLTWH(
          completed.x,
          completed.y,
          completed.width,
          completed.height,
        );
        if (toolMode != AnnotationToolMode.area) {
          final candidateBoxes = widget.controller.engine.hitTestEngine
              .findRenderBoxesInRect(
                completedRect,
                rootRenderObject: _hostRenderObject,
                ignoredRenderObjects:
                    widget.controller.engine.ignoredRenderObjects,
              );
          final collected = <WidgetInspectionResult>[];
          final seenIds = <String>{};
          for (final box in candidateBoxes.take(24)) {
            if (!box.attached || !box.hasSize) continue;
            final center =
                box.localToGlobal(Offset.zero) +
                Offset(box.size.width / 2, box.size.height / 2);
            if (!completedRect.contains(center)) continue;
            final res = widget.controller.engine.inspectAt(
              center,
              rootRenderObject: _hostRenderObject,
              rootElement: _hostAppKey.currentContext as Element?,
            );
            if (res.isAvailable && seenIds.add(res.identity.id)) {
              collected.add(res);
              if (collected.length >= 8) break;
            }
          }
          if (collected.length >= 2) {
            widget.controller.setMultiSelection(collected);
            _selectMultiGroup(collected, tapPosition: event.position);
            return;
          }
        }

        final scrollPos =
            _findScrollPositionAt(Offset(completed.x, completed.y)) ??
            _findAnyScrollPosition();
        final centerPos = Offset(
          completed.x + completed.width / 2,
          completed.y + completed.height / 2,
        );
        final underlying = widget.controller.engine.inspectAt(
          centerPos,
          rootRenderObject: _hostRenderObject,
          rootElement: _hostAppKey.currentContext as Element?,
        );

        final String? areaPath =
            underlying.isAvailable && underlying.pathString.isNotEmpty
            ? 'Area in ${underlying.pathString}'
            : null;

        final areaResult = WidgetInspectionResult(
          identity: WidgetIdentity(
            id: 'area_${DateTime.now().millisecondsSinceEpoch}',
            widgetType: 'AreaSelection',
          ),
          bounds: completed,
          context: WidgetContext(
            isFixed: scrollPos == null,
            scrollOffset: scrollPos?.pixels,
            scrollAxis: scrollPos?.axis.name,
          ),
          ancestors: underlying.isAvailable ? underlying.ancestors : const [],
          metadata: {'path': ?areaPath},
          sourceLocation: underlying.isAvailable
              ? underlying.sourceLocation
              : null,
        );
        widget.controller.selectResult(areaResult);
        widget.onWidgetSelected?.call(areaResult);
        return;
      }
    }

    // If this was a touch scroll drag, finish scrolling without selecting
    if (_isDraggingToScroll) {
      _isDraggingToScroll = false;
      _pointerDownPosition = null;
      _lastDragPosition = null;
      _dragScrollPosition = null;
      return;
    }

    _pointerDownPosition = null;
    _lastDragPosition = null;
    _dragScrollPosition = null;

    if (_isEventOnInteractiveOverlay(event.position)) return;

    // Direct tap selection (or Shift/MultiSelect toggle)
    try {
      final hierarchy = widget.controller.engine.inspectHierarchyAt(
        event.position,
        rootRenderObject: _hostRenderObject,
        rootElement: _hostAppKey.currentContext as Element?,
      );
      final rawPrimary = hierarchy.primaryTarget;
      final primary = rawPrimary.isAvailable
          ? rawPrimary.copyWith(tapPosition: event.position)
          : rawPrimary;

      final bool isShiftPressed = HardwareKeyboard.instance.isShiftPressed;
      if (toolMode == AnnotationToolMode.multiSelect || isShiftPressed) {
        if (primary.isAvailable) {
          widget.controller.toggleMultiSelection(primary);
          final multi = widget.controller.multiSelection;
          if (multi.length >= 2 ||
              (toolMode == AnnotationToolMode.multiSelect &&
                  multi.isNotEmpty)) {
            _selectMultiGroup(multi, tapPosition: event.position);
          } else if (multi.length == 1) {
            widget.controller.selectTargetHierarchy(multi.first, hierarchy);
            widget.onWidgetSelected?.call(multi.first);
          } else {
            widget.controller.clearSelection();
          }
        }
        return;
      }

      if (widget.controller.multiSelection.isNotEmpty) {
        widget.controller.clearMultiSelection();
      }

      if (primary.isAvailable) {
        widget.controller.selectTargetHierarchy(primary, hierarchy);
        widget.onWidgetSelected?.call(primary);
      } else {
        widget.controller.clearSelection();
      }
    } catch (e, stack) {
      AgentationLogger.error(
        'Failed to inspect at ${event.position}',
        e,
        stack,
      );
    }
  }

  void _handlePointerHover(PointerHoverEvent event) {
    if (!widget.controller.isInspecting ||
        widget.controller.isToolbarMinimized) {
      return;
    }
    _hoverPositionNotifier.value = event.position;
    if (_isEventOnInteractiveOverlay(event.position)) {
      _hoverThrottleTimer?.cancel();
      _lastHoverPosition = null;
      _hoverPositionNotifier.value = null;
      if (widget.controller.hoveredResult != null) {
        widget.controller.setHoveredResult(null);
      }
      return;
    }
    if (widget.controller.toolMode == AnnotationToolMode.draw ||
        widget.controller.toolMode == AnnotationToolMode.area ||
        widget.controller.toolMode == AnnotationToolMode.design) {
      return;
    }

    _lastHoverPosition = event.position;

    // Rate-limit hover inspection to at most ~120 FPS (8ms)
    final now = DateTime.now();
    if (_lastHoverTime != null &&
        now.difference(_lastHoverTime!).inMilliseconds < 8) {
      _hoverThrottleTimer?.cancel();
      _hoverThrottleTimer = Timer(const Duration(milliseconds: 8), () {
        if (!mounted || !widget.controller.isInspecting) return;
        _executeHoverInspection(event.position);
      });
      return;
    }

    _lastHoverTime = now;
    _executeHoverInspection(event.position);
  }

  void _executeHoverInspection(Offset position) {
    try {
      var result = widget.controller.engine.inspectAt(
        position,
        rootRenderObject: _hostRenderObject,
        rootElement: _hostAppKey.currentContext as Element?,
        resolveSourceLocation: false,
        lightweight: true,
      );

      bool hoveringTextPara = false;
      if (widget.controller.toolMode == AnnotationToolMode.pointer &&
          !HardwareKeyboard.instance.isShiftPressed &&
          (!result.isAvailable ||
              !_isInteractiveControlWidget(result.identity.widgetType))) {
        final textPara = _findTextParagraphAt(position);
        if (textPara != null && textPara.attached && textPara.hasSize) {
          hoveringTextPara = true;
          if (!result.isAvailable || !_isTextWidget(result)) {
            final paraResult = widget.controller.engine.inspectRenderObject(
              textPara,
              rootElement: _hostAppKey.currentContext as Element?,
              resolveSourceLocation: false,
              lightweight: true,
            );
            if (paraResult.isAvailable) {
              result = paraResult;
            }
          }
        }
      }

      _hoverCursorNotifier.value =
          (hoveringTextPara || _isTextWidget(result)) &&
              widget.controller.toolMode == AnnotationToolMode.pointer &&
              !HardwareKeyboard.instance.isShiftPressed
          ? SystemMouseCursors.text
          : SystemMouseCursors.precise;

      if (result.isAvailable) {
        final current = widget.controller.hoveredResult;
        if (current == null ||
            current.identity.id != result.identity.id ||
            current.bounds != result.bounds) {
          widget.controller.setHoveredResult(result);
        }
      } else {
        if (widget.controller.hoveredResult != null) {
          widget.controller.setHoveredResult(null);
        }
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final currentScreenSize = MediaQuery.maybeSizeOf(context);
    if (currentScreenSize != null) {
      widget.controller.updateScreenSize(currentScreenSize);
    }

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final settings = widget.controller.settings;
        final isInspecting =
            !settings.hideUntilRestart &&
            widget.controller.isInspecting &&
            !widget.controller.isToolbarMinimized;
        final toolMode = widget.controller.toolMode;
        final markerColor = MarkerColor.findById(settings.markerColorId).color;

        final effectiveHighlightStyle =
            (widget.highlightStyle.strokeColor == AgentationColors.indigo ||
                widget.highlightStyle.strokeColor ==
                    AgentationColors.platformBlue)
            ? HighlightStyle(
                strokeColor: markerColor,
                fillColor: markerColor.withValues(alpha: 0.05),
                strokeWidth: widget.highlightStyle.strokeWidth,
                borderRadius: widget.highlightStyle.borderRadius,
                hoverStrokeColor: markerColor.withValues(alpha: 0.6),
                hoverFillColor: markerColor.withValues(alpha: 0.04),
                badgeBackgroundColor: AgentationColors.pureBlack,
                badgeTextColor: AgentationColors.pureWhite,
              )
            : widget.highlightStyle;

        final content = Stack(
          fit: StackFit.expand,
          children: [
            // Underlying application with dynamic animation freezing and paint boundary isolation
            RepaintBoundary(
              child: KeyedSubtree(
                key: _hostAppKey,
                child: FreezeOverlay(
                  controller: widget.controller,
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      final metrics = notification.metrics;
                      if (metrics is ScrollPosition) {
                        _cachedPrimaryScrollPosition = metrics;
                        _hasSearchedForScrollPosition = true;
                      }
                      if (notification is ScrollUpdateNotification ||
                          notification is OverscrollNotification ||
                          notification is ScrollEndNotification ||
                          notification is UserScrollNotification) {
                        _schedulePostFrameScrollUpdate();
                        if (notification is ScrollUpdateNotification &&
                            _lastHoverPosition != null &&
                            widget.controller.isInspecting) {
                          _hoverThrottleTimer?.cancel();
                          _hoverThrottleTimer = Timer(
                            const Duration(milliseconds: 16),
                            () {
                              if (mounted &&
                                  widget.controller.isInspecting &&
                                  _lastHoverPosition != null) {
                                _executeHoverInspection(_lastHoverPosition!);
                              }
                            },
                          );
                        }
                      }
                      return false;
                    },
                    child: widget.child,
                  ),
                ),
              ),
            ),

            // Agentation overlay UI isolated under Flutter's default font
            Positioned.fill(
              child: AgentationDefaultFontScope(
                isDark: settings.isDarkMode,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Gesture interception layer (only active when inspecting)
                    Positioned.fill(
                      child: IgnorePointer(
                        ignoring: !isInspecting,
                        child: ValueListenableBuilder<MouseCursor>(
                          valueListenable: _hoverCursorNotifier,
                          builder: (context, hoverCursor, gestureChild) {
                            return MouseRegion(
                              opaque: settings.blockInteractions,
                              cursor: isInspecting
                                  ? hoverCursor
                                  : MouseCursor.defer,
                              onExit: (_) {
                                _hoverThrottleTimer?.cancel();
                                _lastHoverPosition = null;
                                _hoverPositionNotifier.value = null;
                                _hoverCursorNotifier.value =
                                    SystemMouseCursors.precise;
                                widget.controller.setHoveredResult(null);
                              },
                              child: gestureChild,
                            );
                          },
                          child: GestureDetector(
                            behavior: settings.blockInteractions
                                ? HitTestBehavior.opaque
                                : HitTestBehavior.translucent,
                            onTap: settings.blockInteractions ? () {} : null,
                            child: Listener(
                              behavior: settings.blockInteractions
                                  ? HitTestBehavior.opaque
                                  : HitTestBehavior.translucent,
                              onPointerDown: _handlePointerDown,
                              onPointerMove: _handlePointerMove,
                              onPointerUp: _handlePointerUp,
                              onPointerHover: _handlePointerHover,
                              onPointerCancel: _handlePointerCancel,
                              onPointerSignal: _handlePointerSignal,
                              onPointerPanZoomUpdate:
                                  _handlePointerPanZoomUpdate,
                              child: settings.blockInteractions
                                  ? const ColoredBox(
                                      color: AgentationColors.transparent,
                                    )
                                  : const SizedBox.expand(),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Active freehand drawing canvas
                    if (isInspecting)
                      ValueListenableBuilder<_DrawingCanvasState>(
                        valueListenable: _drawingNotifier,
                        builder: (context, drawingState, _) {
                          if (!drawingState.isNotEmpty) {
                            return const SizedBox.shrink();
                          }
                          return Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: DrawCanvasPainter(
                                  strokes: drawingState.completedStrokes,
                                  currentStrokePoints:
                                      drawingState.activeStrokePoints,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                    // Live dragged text range highlight rects
                    if (isInspecting)
                      ValueListenableBuilder<List<Rect>>(
                        valueListenable: _activeTextSelectionRectsNotifier,
                        builder: (context, textRects, _) {
                          if (textRects.isEmpty) return const SizedBox.shrink();
                          return Positioned.fill(
                            child: IgnorePointer(
                              child: Stack(
                                children: textRects.map((rect) {
                                  return Positioned.fromRect(
                                    rect: rect,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AgentationColors.platformBlue
                                            .withValues(alpha: 0.24),
                                        borderRadius: BorderRadius.circular(
                                          2.0,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          );
                        },
                      ),

                    // In-flight Area marquee drag highlight (green theme matching agentation-main)
                    if (isInspecting)
                      ValueListenableBuilder<WidgetBounds?>(
                        valueListenable: _activeMarqueeBoundsNotifier,
                        builder: (context, activeMarqueeBounds, _) {
                          if (activeMarqueeBounds == null) {
                            return const SizedBox.shrink();
                          }
                          return Positioned(
                            left: activeMarqueeBounds.x,
                            top: activeMarqueeBounds.y,
                            width: activeMarqueeBounds.width,
                            height: activeMarqueeBounds.height,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AgentationColors.success.withValues(
                                    alpha: 0.08,
                                  ),
                                  border: Border.all(
                                    color: AgentationColors.success.withValues(
                                      alpha: 0.6,
                                    ),
                                    width: 2.0,
                                  ),
                                  borderRadius: AgentationRadii.br4,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                    // Hover candidate highlight (skip if already selected)
                    if (isInspecting &&
                        toolMode == AnnotationToolMode.pointer &&
                        widget.controller.hoveredResult != null &&
                        widget.controller.hoveredResult?.identity.id !=
                            widget.controller.selectedResult?.identity.id) ...[
                      RepaintBoundary(
                        key: const ValueKey('agentation_hover_highlight'),
                        child: WidgetHighlight(
                          result: widget.controller.hoveredResult,
                          style: effectiveHighlightStyle,
                          isHover: true,
                          showBadge:
                              false, // Replaced by the floating cursor-following badge
                        ),
                      ),
                      // Floating cursor-following badge (matching agentation-main HoverTooltip)
                      ValueListenableBuilder<Offset?>(
                        valueListenable: _hoverPositionNotifier,
                        builder: (context, hoverPos, _) {
                          if (hoverPos == null || _isMarqueeDragging) {
                            return const SizedBox.shrink();
                          }
                          final screenSize = MediaQuery.of(context).size;
                          final hovered = widget.controller.hoveredResult!;
                          final label = hovered.identity.smartLabel;
                          final left = math.max(
                            8.0,
                            math.min(hoverPos.dx, screenSize.width - 240.0),
                          );
                          final preferredTop = hoverPos.dy - 28.0 - 8.0;
                          final top = math.max(
                            8.0,
                            math.min(preferredTop, screenSize.height - 36.0),
                          );

                          return Positioned(
                            left: left,
                            top: top,
                            child: IgnorePointer(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 260.0,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7.5,
                                    vertical: 3.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AgentationColors
                                        .shadowIntense, // rgba(0, 0, 0, 0.85)
                                    borderRadius: AgentationRadii.br3_5,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.2,
                                      ),
                                      width: 1.0,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: AgentationColors.shadowHeavy,
                                        blurRadius: 4.0,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AgentationTypography.captionSemiBold
                                        .copyWith(
                                          color: Colors.white,
                                          decoration: TextDecoration.none,
                                          letterSpacing: -0.1,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],

                    // Dynamic scroll-aware layers: selection highlight, popup, markers, detail card
                    ValueListenableBuilder<int>(
                      valueListenable: _scrollVersion,
                      builder: (context, version, _) {
                        final liveSelected = _resolveLiveResult(
                          widget.controller.selectedResult,
                        );

                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            // Active selected widget highlight
                            if (!widget.controller.isInactive &&
                                liveSelected != null) ...[
                              () {
                                final isAreaSelection =
                                    liveSelected.identity.widgetType ==
                                    'AreaSelection';
                                final selectionStyle = isAreaSelection
                                    ? HighlightStyle(
                                        strokeColor: AgentationColors.success,
                                        fillColor: AgentationColors.success
                                            .withValues(alpha: 0.08),
                                        strokeWidth: 2.0,
                                        borderRadius: 4.0,
                                      )
                                    : effectiveHighlightStyle;

                                return RepaintBoundary(
                                  key: const ValueKey(
                                    'agentation_selected_highlight',
                                  ),
                                  child: WidgetHighlight(
                                    result: liveSelected,
                                    style: selectionStyle,
                                    isHover: false,
                                    showBadge: false,
                                  ),
                                );
                              }(),
                            ],

                            // Multi-selected items highlights (active in MultiSelect mode OR Shift+Click / group drag)
                            if (isInspecting &&
                                widget.controller.multiSelection.isNotEmpty)
                              for (final selected
                                  in widget.controller.multiSelection) ...[
                                () {
                                  final liveMulti = _resolveLiveResult(
                                    selected,
                                  );
                                  if (liveMulti == null) {
                                    return const SizedBox.shrink();
                                  }
                                  final multiStyle =
                                      widget.controller.multiSelection.length >
                                          1
                                      ? HighlightStyle(
                                          strokeColor: AgentationColors.success,
                                          fillColor: AgentationColors.success
                                              .withValues(alpha: 0.08),
                                          strokeWidth: 1.5,
                                          borderRadius: 4.0,
                                        )
                                      : effectiveHighlightStyle;
                                  return RepaintBoundary(
                                    key: ValueKey(
                                      'agentation_multiselect_${liveMulti.identity.id}',
                                    ),
                                    child: WidgetHighlight(
                                      result: liveMulti,
                                      style: multiStyle,
                                      isHover: false,
                                    ),
                                  );
                                }(),
                              ],

                            // Annotation creation popup when an element is actively selected
                            if (isInspecting && liveSelected != null)
                              Positioned.fill(
                                key: const ValueKey(
                                  'agentation_annotation_popup_layer',
                                ),
                                child: RepaintBoundary(
                                  child: AnnotationPopup(
                                    key: ValueKey(liveSelected.identity.id),
                                    result: liveSelected,
                                    accentColor:
                                        (liveSelected.identity.widgetType ==
                                                'AreaSelection' ||
                                            toolMode ==
                                                AnnotationToolMode.area ||
                                            widget
                                                    .controller
                                                    .multiSelection
                                                    .length >
                                                1)
                                        ? AgentationColors.success
                                        : null,
                                    onClose: widget.controller.clearSelection,
                                  ),
                                ),
                              ),

                            // Numbered spatial annotation markers, hover preview tooltip, and edit dialog
                            ValueListenableBuilder<_MarkersVisibilityState>(
                              valueListenable: _markersVisibilityNotifier,
                              builder: (context, markersState, _) {
                                if (!markersState.isVisible ||
                                    settings.hideUntilRestart) {
                                  return const SizedBox.shrink();
                                }
                                final isMarkersExiting = markersState.isExiting;
                                final cachedAnnotations =
                                    markersState.cachedAnnotationsForExit;
                                return ValueListenableBuilder<String?>(
                                  valueListenable: _hoveredAnnotationIdNotifier,
                                  builder: (context, hoveredId, _) {
                                    final rawAnnotations =
                                        isMarkersExiting &&
                                            widget
                                                .controller
                                                .annotations
                                                .isEmpty
                                        ? cachedAnnotations
                                        : widget.controller.annotations;
                                    final annotationsToRender = rawAnnotations
                                        .where(
                                          (a) =>
                                              a.status !=
                                                  AnnotationStatus.resolved &&
                                              a.status !=
                                                  AnnotationStatus.rejected,
                                        )
                                        .toList();
                                    final totalCount =
                                        annotationsToRender.length;

                                    return Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        // 1. Highlight outline around the hovered annotation element (matching Screenshot 1)
                                        if (!isMarkersExiting &&
                                            hoveredId != null &&
                                            widget
                                                    .controller
                                                    .activeAnnotation ==
                                                null)
                                          ...(() {
                                            final hoveredAnn =
                                                annotationsToRender
                                                    .where(
                                                      (a) => a.id == hoveredId,
                                                    )
                                                    .firstOrNull;
                                            if (hoveredAnn == null) {
                                              return <Widget>[];
                                            }
                                            final hoveredBounds =
                                                _resolveCurrentBounds(
                                                  hoveredAnn,
                                                );
                                            if (hoveredBounds == null) {
                                              return <Widget>[];
                                            }
                                            return <Widget>[
                                              Positioned(
                                                left: hoveredBounds.x,
                                                top: hoveredBounds.y,
                                                width: hoveredBounds.width,
                                                height: hoveredBounds.height,
                                                child: IgnorePointer(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: markerColor
                                                          .withValues(
                                                            alpha: 0.05,
                                                          ),
                                                      border: Border.all(
                                                        color: markerColor
                                                            .withValues(
                                                              alpha: 0.75,
                                                            ),
                                                        width: 1.5,
                                                      ),
                                                      borderRadius:
                                                          AgentationRadii.br4,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ];
                                          })(),

                                        // 1b. Placed Component Live Visual Previews (Design Mode Skeletons)
                                        for (
                                          int i = 0;
                                          i < totalCount;
                                          i++
                                        ) ...[
                                          () {
                                            final ann = annotationsToRender[i];
                                            if (ann.placement == null &&
                                                ann.kind !=
                                                    AnnotationKind.placement) {
                                              return const SizedBox.shrink();
                                            }
                                            final currentBounds =
                                                _resolveCurrentBounds(ann);
                                            if (currentBounds == null) {
                                              return const SizedBox.shrink();
                                            }
                                            final isHovered =
                                                !isMarkersExiting &&
                                                hoveredId == ann.id;
                                            final isSelected =
                                                !isMarkersExiting &&
                                                widget
                                                        .controller
                                                        .activeAnnotation
                                                        ?.id ==
                                                    ann.id;

                                            return Positioned(
                                              key: ValueKey(
                                                'agentation_placement_preview_${ann.id}',
                                              ),
                                              left: currentBounds.x,
                                              top: currentBounds.y,
                                              width: currentBounds.width,
                                              height: currentBounds.height,
                                              child: PlacedComponentPreview(
                                                annotation: ann,
                                                index: i + 1,
                                                isDark: settings.isDarkMode,
                                                accentColor: markerColor,
                                                isHovered: isHovered,
                                                isSelected: isSelected,
                                                onTap: () {
                                                  if (isMarkersExiting) return;
                                                  _hoveredAnnotationIdNotifier
                                                          .value =
                                                      null;
                                                  widget.controller
                                                      .viewAnnotation(ann);
                                                },
                                                onHoverChanged: (hovering) {
                                                  if (isMarkersExiting) return;
                                                  if (hovering) {
                                                    _hoveredAnnotationIdNotifier
                                                            .value =
                                                        ann.id;
                                                  } else if (_hoveredAnnotationIdNotifier
                                                          .value ==
                                                      ann.id) {
                                                    _hoveredAnnotationIdNotifier
                                                            .value =
                                                        null;
                                                  }
                                                },
                                              ),
                                            );
                                          }(),
                                        ],

                                        // 2. The markers
                                        for (
                                          int i = 0;
                                          i < totalCount;
                                          i++
                                        ) ...[
                                          () {
                                            final ann = annotationsToRender[i];
                                            final currentBounds =
                                                _resolveCurrentBounds(ann);
                                            if (currentBounds == null) {
                                              return const SizedBox.shrink();
                                            }
                                            final isArea =
                                                ann.targetWidget.widgetType ==
                                                    'AreaSelection' ||
                                                ann.isMultiSelect;
                                            final effectiveMarkerAccent = isArea
                                                ? AgentationColors.success
                                                : markerColor;
                                            final isHovered =
                                                !isMarkersExiting &&
                                                hoveredId == ann.id;

                                            return AnnotationMarker(
                                              key: ValueKey(
                                                'agentation_marker_${ann.id}',
                                              ),
                                              index: i + 1,
                                              layerIndex: i,
                                              layerSize: totalCount,
                                              isExiting: isMarkersExiting,
                                              annotation: ann,
                                              boundsOverride: currentBounds,
                                              accentColor:
                                                  effectiveMarkerAccent,
                                              isSelected:
                                                  !isMarkersExiting &&
                                                  widget
                                                          .controller
                                                          .activeAnnotation
                                                          ?.id ==
                                                      ann.id,
                                              isHovered: isHovered,
                                              onHoverChanged: (hovering) {
                                                if (isMarkersExiting) return;
                                                _setHoveredAnnotation(
                                                  hovering ? ann.id : null,
                                                  delayClear: !hovering,
                                                );
                                              },
                                              onTap: () {
                                                if (isMarkersExiting) return;
                                                _setHoveredAnnotation(null);
                                                widget.controller
                                                    .viewAnnotation(ann);
                                              },
                                            );
                                          }(),
                                        ],

                                        // 3. Hover Preview Tooltip Card (matching Screenshot 1)
                                        if (!isMarkersExiting &&
                                            hoveredId != null &&
                                            widget
                                                    .controller
                                                    .activeAnnotation ==
                                                null)
                                          ...(() {
                                            final hoveredAnn =
                                                annotationsToRender
                                                    .where(
                                                      (a) => a.id == hoveredId,
                                                    )
                                                    .firstOrNull;
                                            if (hoveredAnn == null) {
                                              return <Widget>[];
                                            }
                                            final hoveredBounds =
                                                _resolveCurrentBounds(
                                                  hoveredAnn,
                                                );
                                            if (hoveredBounds == null) {
                                              return <Widget>[];
                                            }
                                            return <Widget>[
                                              AnnotationHoverPreviewCard(
                                                annotation: hoveredAnn,
                                                bounds: hoveredBounds,
                                                isDark: settings.isDarkMode,
                                                onHoverChanged: (hovering) {
                                                  if (isMarkersExiting) return;
                                                  _setHoveredAnnotation(
                                                    hovering
                                                        ? hoveredAnn.id
                                                        : null,
                                                    delayClear: !hovering,
                                                  );
                                                },
                                                onTap: () {
                                                  _setHoveredAnnotation(null);
                                                  widget.controller
                                                      .viewAnnotation(
                                                        hoveredAnn,
                                                      );
                                                },
                                              ),
                                            ];
                                          })(),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),

                            // Annotation edit dialog (matching Screenshot 2)
                            if (!_markersVisibilityNotifier.value.isExiting &&
                                widget.controller.areCommentsVisible &&
                                widget.controller.activeAnnotation != null &&
                                widget.controller.activeAnnotation!.status !=
                                    AnnotationStatus.resolved &&
                                widget.controller.activeAnnotation!.status !=
                                    AnnotationStatus.rejected) ...[
                              () {
                                final active =
                                    widget.controller.activeAnnotation!;
                                final currentBounds = _resolveCurrentBounds(
                                  active,
                                );
                                if (currentBounds == null) {
                                  return const SizedBox.shrink();
                                }
                                final isActiveArea =
                                    active.targetWidget.widgetType ==
                                        'AreaSelection' ||
                                    active.isMultiSelect;
                                final effectiveCardAccent = isActiveArea
                                    ? AgentationColors.success
                                    : markerColor;
                                return AnnotationDetailCard(
                                  key: ValueKey('agentation_card_${active.id}'),
                                  index:
                                      widget.controller.annotations.indexOf(
                                        active,
                                      ) +
                                      1,
                                  annotation: active,
                                  boundsOverride: currentBounds,
                                  accentColor: effectiveCardAccent,
                                  isDark: settings.isDarkMode,
                                  onClose: () =>
                                      widget.controller.viewAnnotation(null),
                                  onDelete: () => widget.controller
                                      .deleteAnnotation(active.id),
                                );
                              }(),
                            ],
                          ],
                        );
                      },
                    ),

                    // Spatial guide crosshairs when dragging to rearrange in Design Mode
                    if (isInspecting && toolMode == AnnotationToolMode.design)
                      ValueListenableBuilder<WidgetBounds?>(
                        key: const ValueKey('agentation_spatial_guides'),
                        valueListenable: _activeRearrangeBoundsNotifier,
                        builder: (context, rearrangeBounds, _) {
                          if (rearrangeBounds == null) {
                            return const SizedBox.shrink();
                          }
                          return Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: SpatialGuidePainter(
                                  activeBounds: rearrangeBounds,
                                  guideColor: markerColor,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                    // Drop target for dragging wireframe skeletons from the palette
                    if (isInspecting &&
                        (widget.controller.isLayoutModeOpen ||
                            toolMode == AnnotationToolMode.design))
                      Positioned.fill(
                        key: const ValueKey('agentation_skeleton_drop_target'),
                        child: DragTarget<SkeletonTemplate>(
                          onWillAcceptWithDetails: (details) {
                            _draggedTemplateOffsetNotifier.value =
                                details.offset;
                            return true;
                          },
                          onMove: (details) {
                            if (_draggedTemplateOffsetNotifier.value !=
                                details.offset) {
                              _draggedTemplateOffsetNotifier.value =
                                  details.offset;
                            }
                          },
                          onLeave: (data) {
                            _draggedTemplateOffsetNotifier.value = null;
                          },
                          onAcceptWithDetails: (details) {
                            _draggedTemplateOffsetNotifier.value = null;
                            final scrollPos =
                                _findScrollPositionAt(details.offset) ??
                                _findAnyScrollPosition();
                            final treePlacement = widget.controller.engine
                                .resolveTreePlacement(
                                  details.offset,
                                  rootRenderObject: _hostRenderObject,
                                  rootElement:
                                      _hostAppKey.currentContext as Element?,
                                );

                            widget.controller.promptPlacement(
                              template: details.data,
                              position: details.offset,
                              treePlacement: treePlacement,
                              scrollPos: scrollPos,
                            );
                          },
                          builder: (context, candidateData, rejectedData) {
                            if (candidateData.isNotEmpty &&
                                candidateData.first != null) {
                              final template = candidateData.first!;
                              return ValueListenableBuilder<Offset?>(
                                valueListenable: _draggedTemplateOffsetNotifier,
                                builder: (context, dragOffset, _) {
                                  if (dragOffset == null) {
                                    return const SizedBox.shrink();
                                  }
                                  return Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      // Realistic component preview at the canvas drop coordinates
                                      Positioned(
                                        left: dragOffset.dx,
                                        top: dragOffset.dy,
                                        width: template.defaultWidth,
                                        height: template.defaultHeight,
                                        child: IgnorePointer(
                                          child: Opacity(
                                            opacity: 0.85,
                                            child: RealisticSkeletonPreview(
                                              template: template,
                                              accentColor: markerColor,
                                              isDark: settings.isDarkMode,
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Alignment crosshairs and dimension badges
                                      CustomPaint(
                                        painter: SpatialGuidePainter(
                                          activeBounds: WidgetBounds(
                                            x: dragOffset.dx,
                                            y: dragOffset.dy,
                                            width: template.defaultWidth,
                                            height: template.defaultHeight,
                                          ),
                                          guideColor: markerColor,
                                          showFill: false,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ),

                    // Wireframe skeleton palette panel (only shown if no toolbar overlay child manages it)
                    if (widget.overlayChild == null &&
                        isInspecting &&
                        (widget.controller.isLayoutModeOpen ||
                            toolMode == AnnotationToolMode.design))
                      ValueListenableBuilder<bool>(
                        key: const ValueKey('agentation_wireframe_palette'),
                        valueListenable: _showComponentPaletteNotifier,
                        builder: (context, showPalette, _) {
                          if (!showPalette) return const SizedBox.shrink();
                          return Positioned(
                            left: 16.0,
                            top: 72.0,
                            child: ComponentPalette(
                              controller: widget.controller,
                              onSelectTemplate: (template) {
                                _selectedTemplateNotifier.value = template;
                              },
                              onClose: () {
                                _showComponentPaletteNotifier.value = false;
                              },
                            ),
                          );
                        },
                      ),

                    // Additional overlay elements (e.g. toolbar)
                    if (widget.overlayChild != null &&
                        !settings.hideUntilRestart)
                      widget.overlayChild!,

                    // Interactive component placement configuration dialog (modal counter questions on top of everything)
                    ValueListenableBuilder<PendingPlacement?>(
                      valueListenable:
                          widget.controller.pendingPlacementListenable,
                      builder: (context, pending, _) {
                        if (pending == null) return const SizedBox.shrink();
                        return Positioned.fill(
                          key: const ValueKey(
                            'agentation_placement_dialog_layer',
                          ),
                          child: RepaintBoundary(
                            child: ComponentPlacementDialog(
                              pendingPlacement: pending,
                              isDark: settings.isDarkMode,
                              accentColor: markerColor,
                              onConfirm: (placement, comment, metadata) {
                                final scrollPos = pending.scrollPos;
                                widget.controller.createPlacementAnnotation(
                                  placement: placement,
                                  position: pending.position,
                                  comment: comment,
                                  isFixed: scrollPos == null,
                                  scrollY: scrollPos?.pixels,
                                  sourceLocation:
                                      pending.treePlacement.sourceLocation,
                                  sourceFile: pending
                                      .treePlacement
                                      .sourceLocation
                                      ?.fileString,
                                  metadata: metadata,
                                );
                                widget.controller.cancelPlacement();
                              },
                              onCancel: widget.controller.cancelPlacement,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );

        final effectiveContent = Listener(
          behavior: HitTestBehavior.translucent,
          onPointerSignal: _handlePointerSignal,
          onPointerPanZoomUpdate: _handlePointerPanZoomUpdate,
          child: content,
        );

        if (!widget.controller.enableKeyboardShortcuts ||
            context.findAncestorWidgetOfExactType<AgentationShortcuts>() !=
                null) {
          return effectiveContent;
        }
        return AgentationShortcuts(
          controller: widget.controller,
          child: effectiveContent,
        );
      },
    );
  }
}
