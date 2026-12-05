import 'package:flutter/foundation.dart';

/// Immutable model representing the identity and type classification
/// of an inspected widget.
@immutable
class WidgetIdentity {
  /// The primary identifier for the widget (resolved from target id, key, or type).
  final String id;

  /// String representation of the widget's [Key] if present.
  final String? keyString;

  /// The concrete Dart class name of the widget (e.g. 'ElevatedButton').
  final String widgetType;

  /// Human-readable smart identifier resolved from widget label, text, key,
  /// asset name, or semantics (e.g. `ElevatedButton "Save"` or `Text "Title"`).
  final String? displayName;

  /// Whether this widget was explicitly instrumented with an explicit target identifier.
  final bool isExplicitTarget;

  /// Returns [displayName] when available, otherwise falls back to [widgetType].
  String get smartLabel =>
      (displayName != null && displayName!.isNotEmpty) ? displayName! : widgetType;

  const WidgetIdentity({
    required this.id,
    this.keyString,
    required this.widgetType,
    this.displayName,
    this.isExplicitTarget = false,
  });

  /// Constructs an empty/unknown identity fallback.
  const WidgetIdentity.empty()
      : id = '',
        keyString = null,
        widgetType = 'Unknown',
        displayName = null,
        isExplicitTarget = false;

  /// Converts this identity model into a serializable JSON map.
  Map<String, dynamic> toJson() => {
        'id': id,
        'keyString': keyString,
        'widgetType': widgetType,
        if (displayName != null) 'displayName': displayName,
        'isExplicitTarget': isExplicitTarget,
      };

  /// Factory creating [WidgetIdentity] from a JSON map.
  factory WidgetIdentity.fromJson(Map<String, dynamic> json) {
    return WidgetIdentity(
      id: json['id'] as String? ?? '',
      keyString: json['keyString'] as String?,
      widgetType: json['widgetType'] as String? ?? 'Unknown',
      displayName: json['displayName'] as String?,
      isExplicitTarget: json['isExplicitTarget'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WidgetIdentity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          keyString == other.keyString &&
          widgetType == other.widgetType &&
          displayName == other.displayName &&
          isExplicitTarget == other.isExplicitTarget;

  @override
  int get hashCode =>
      Object.hash(id, keyString, widgetType, displayName, isExplicitTarget);

  @override
  String toString() =>
      'WidgetIdentity(id: $id, type: $widgetType, key: $keyString, explicit: $isExplicitTarget)';
}
