import 'package_version_file_reader_stub.dart'
    if (dart.library.io) 'package_version_file_reader_io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'version.dart';

/// Provides dynamic access to the package version defined in `pubspec.yaml`.
class PackageVersion {
  PackageVersion._();

  /// Default fallback version matching pubspec.yaml.
  static const String defaultVersion = packageVersion;

  static String _version = defaultVersion;
  static final ValueNotifier<String> versionNotifier = ValueNotifier<String>(
    _version,
  );

  /// Current package version (e.g. '1.0.1').
  static String get current => _version;

  /// Update the current in-memory version.
  static void setVersion(String version) {
    _version = version;
    versionNotifier.value = version;
  }

  /// Parses `version: <value>` from `flutter_agentation`'s `pubspec.yaml` content.
  static String? parseYamlVersion(String yamlContent) {
    final match = RegExp(
      r'^version:\s*([^\s#+]+)',
      multiLine: true,
    ).firstMatch(yamlContent);
    return match?.group(1)?.trim();
  }

  static bool _isAgentationPubspec(String yamlContent) {
    return RegExp(
      r'^name:\s*flutter_agentation\b',
      multiLine: true,
    ).hasMatch(yamlContent);
  }

  /// Attempts to load the version from `pubspec.yaml`.
  ///
  /// Checks rootBundle assets first, then falls back to file system (in unit tests / CLI),
  /// and defaults to [defaultVersion].
  static Future<String> loadFromYaml({AssetBundle? bundle}) async {
    // 1. Try loading from asset bundle
    try {
      final b = bundle ?? rootBundle;
      String? yaml;
      try {
        yaml = await b.loadString('packages/flutter_agentation/pubspec.yaml');
      } catch (_) {
        try {
          yaml = await b.loadString('pubspec.yaml');
        } catch (_) {}
      }

      if (yaml != null && yaml.isNotEmpty && _isAgentationPubspec(yaml)) {
        final parsed = parseYamlVersion(yaml);
        if (parsed != null && parsed.isNotEmpty) {
          _version = parsed;
          versionNotifier.value = _version;
          return _version;
        }
      }
    } catch (_) {}

    // 2. In non-web environments (tests, desktop tools), try reading directly from file system
    if (!kIsWeb) {
      try {
        final candidates = ['pubspec.yaml', '../pubspec.yaml'];
        for (final path in candidates) {
          final content = readPubspecYamlFromFile(path);
          if (content != null &&
              content.isNotEmpty &&
              _isAgentationPubspec(content)) {
            final parsed = parseYamlVersion(content);
            if (parsed != null && parsed.isNotEmpty) {
              _version = parsed;
              versionNotifier.value = _version;
              return _version;
            }
          }
        }
      } catch (_) {}
    }

    return _version;
  }
}
