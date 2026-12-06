import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

import '../constants/app_strings.dart';

/// Minimal HTTP client interface decoupling network operations from external packages.
abstract class SimpleHttpClient {
  Future<SimpleHttpResponse> get(Uri uri, {Map<String, String>? headers});
  void close();
}

/// Minimal HTTP response representation.
class SimpleHttpResponse {
  const SimpleHttpResponse(this.statusCode, this.body, {this.headers = const {}});
  final int statusCode;
  final String body;
  final Map<String, String> headers;
}

/// Default HTTP client using `package:http` across Web, Desktop, and Mobile.
class DefaultSimpleHttpClient implements SimpleHttpClient {
  const DefaultSimpleHttpClient();

  @override
  Future<SimpleHttpResponse> get(Uri uri, {Map<String, String>? headers}) async {
    final response = await http.get(uri, headers: headers);
    return SimpleHttpResponse(
      response.statusCode,
      response.body,
      headers: response.headers,
    );
  }

  @override
  void close() {}
}

/// Change item describing a feature or improvement in a package release.
class PackageChange {
  const PackageChange({
    required this.isAdded,
    required this.title,
    required this.description,
  });

  final bool isAdded;
  final String title;
  final String description;
}

/// Release metadata and change items parsed dynamically from CHANGELOG.md.
class PackageRelease {
  const PackageRelease({
    required this.version,
    required this.date,
    required this.badge,
    required this.description,
    required this.changes,
  });

  final String version;
  final String date;
  final String badge;
  final String description;
  final List<PackageChange> changes;
}

/// Data model representing real-time package metrics, changelog, and metadata fetched from pub.dev APIs.
class PubPackageData {
  const PubPackageData({
    required this.name,
    required this.version,
    required this.description,
    required this.repositoryUrl,
    required this.homepageUrl,
    required this.publishedDate,
    required this.grantedPoints,
    required this.maxPoints,
    required this.likeCount,
    required this.downloadCount30Days,
    required this.publisherId,
    required this.platforms,
    required this.isWasmReady,
    required this.dartConstraint,
    required this.flutterConstraint,
    required this.versions,
    required this.releases,
    this.versionDates = const {},
    this.topics = const [],
    this.dependencies = const {},
    this.executables = const {},
    this.scoreTags = const [],
    this.isLoading = false,
    this.error,
  });

  final String name;
  final String version;
  final String description;
  final String repositoryUrl;
  final String homepageUrl;
  final DateTime? publishedDate;
  final int grantedPoints;
  final int maxPoints;
  final int likeCount;
  final int downloadCount30Days;
  final String publisherId;
  final List<String> platforms;
  final bool isWasmReady;
  final String dartConstraint;
  final String flutterConstraint;
  final List<String> versions;
  final List<PackageRelease> releases;
  final Map<String, DateTime> versionDates;
  final List<String> topics;
  final Map<String, String> dependencies;
  final Map<String, String> executables;
  final List<String> scoreTags;
  final bool isLoading;
  final String? error;

  /// Initial empty baseline prior to fetching live pub.dev package & changelog data.
  static final PubPackageData initial = PubPackageData(
    name: 'flutter_agentation',
    version: '1.0.0',
    description:
        'Visual UI feedback, runtime inspection, and Model Context Protocol (MCP) server daemon for Flutter.',
    repositoryUrl: 'https://github.com/bhx20/Flutter-Agentation',
    homepageUrl: 'https://pub.dev/packages/flutter_agentation',
    publishedDate: DateTime.parse('2026-11-02T15:12:26.912328Z'),
    grantedPoints: 150,
    maxPoints: 160,
    likeCount: 9,
    downloadCount30Days: 756,
    publisherId: 'coddynet.com',
    platforms: const ['android', 'ios', 'windows', 'linux', 'macos', 'web'],
    isWasmReady: true,
    dartConstraint: '^3.12.2',
    flutterConstraint: '>=3.16.0',
    versions: const ['1.0.0', '0.1.0'],
    releases: const [],
    versionDates: {
      '1.0.0': DateTime.parse('2026-11-02T15:12:26.912328Z'),
    },
    topics: const ['flutter', 'devtools', 'ui-feedback', 'mcp', 'ai-agents'],
    dependencies: const {'flutter': 'sdk', 'http': '^1.2.0'},
    executables: const {'mcp': 'mcp', 'setupmcp': 'setupmcp'},
    scoreTags: const ['is:dart3-compatible', 'is:wasm-ready', 'license:mit'],
    isLoading: false,
    error: null,
  );

  PubPackageData copyWith({
    String? name,
    String? version,
    String? description,
    String? repositoryUrl,
    String? homepageUrl,
    DateTime? publishedDate,
    int? grantedPoints,
    int? maxPoints,
    int? likeCount,
    int? downloadCount30Days,
    String? publisherId,
    List<String>? platforms,
    bool? isWasmReady,
    String? dartConstraint,
    String? flutterConstraint,
    List<String>? versions,
    List<PackageRelease>? releases,
    Map<String, DateTime>? versionDates,
    List<String>? topics,
    Map<String, String>? dependencies,
    Map<String, String>? executables,
    List<String>? scoreTags,
    bool? isLoading,
    String? error,
  }) {
    return PubPackageData(
      name: name ?? this.name,
      version: version ?? this.version,
      description: description ?? this.description,
      repositoryUrl: repositoryUrl ?? this.repositoryUrl,
      homepageUrl: homepageUrl ?? this.homepageUrl,
      publishedDate: publishedDate ?? this.publishedDate,
      grantedPoints: grantedPoints ?? this.grantedPoints,
      maxPoints: maxPoints ?? this.maxPoints,
      likeCount: likeCount ?? this.likeCount,
      downloadCount30Days: downloadCount30Days ?? this.downloadCount30Days,
      publisherId: publisherId ?? this.publisherId,
      platforms: platforms ?? this.platforms,
      isWasmReady: isWasmReady ?? this.isWasmReady,
      dartConstraint: dartConstraint ?? this.dartConstraint,
      flutterConstraint: flutterConstraint ?? this.flutterConstraint,
      versions: versions ?? this.versions,
      releases: releases ?? this.releases,
      versionDates: versionDates ?? this.versionDates,
      topics: topics ?? this.topics,
      dependencies: dependencies ?? this.dependencies,
      executables: executables ?? this.executables,
      scoreTags: scoreTags ?? this.scoreTags,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Service that fetches dynamic package information, metrics, score, and changelog from pub.dev and GitHub.
class PubDevService {
  PubDevService._() {
    packageNotifier = ValueNotifier<PubPackageData>(PubPackageData.initial);
  }

  static final PubDevService instance = PubDevService._();

  static const String packageName = 'flutter_agentation';
  static const String baseUrl = 'https://pub.dev/api';
  static const String changelogRawUrl =
      'https://raw.githubusercontent.com/bhx20/Flutter-Agentation/main/CHANGELOG.md';

  /// Flag to enable or disable automatic network calls (useful for offline environments).
  static bool enableNetworkCalls = true;

  late final ValueNotifier<PubPackageData> packageNotifier;

  PubPackageData get current => packageNotifier.value;

  /// Fetches package details, score, publisher, and CHANGELOG.md dynamically.
  Future<void> fetchPackageData({SimpleHttpClient? client}) async {
    // Avoid triggering unmocked real network calls during widget testing
    if (client == null &&
        (!enableNetworkCalls ||
            WidgetsBinding.instance.runtimeType
                .toString()
                .contains('TestWidgetsFlutterBinding'))) {
      return;
    }

    final httpClient = client ?? const DefaultSimpleHttpClient();
    final shouldCloseClient = client == null;

    packageNotifier.value = current.copyWith(isLoading: true, error: null);

    try {
      // 1. Fetch package details
      final pkgUri = Uri.parse('$baseUrl/packages/$packageName');
      final pkgResponse = await httpClient.get(
        pkgUri,
        headers: {'Accept': 'application/json'},
      );

      String version = current.version;
      String description = current.description;
      String repositoryUrl = current.repositoryUrl;
      DateTime? publishedDate = current.publishedDate;
      String dartConstraint = current.dartConstraint;
      String flutterConstraint = current.flutterConstraint;
      List<String> versions = List.from(current.versions);
      final Map<String, DateTime> versionDates =
          Map<String, DateTime>.from(current.versionDates);
      List<String> topics = List.from(current.topics);
      Map<String, String> dependencies = Map.from(current.dependencies);
      Map<String, String> executables = Map.from(current.executables);

      if (pkgResponse.statusCode == 200) {
        final Map<String, dynamic> pkgJson =
            jsonDecode(pkgResponse.body) as Map<String, dynamic>;
        final latest = pkgJson['latest'] as Map<String, dynamic>?;
        if (latest != null) {
          version = (latest['version'] as String?) ?? version;
          final pubDateStr = latest['published'] as String?;
          if (pubDateStr != null) {
            publishedDate = DateTime.tryParse(pubDateStr) ?? publishedDate;
          }

          final pubspec = latest['pubspec'] as Map<String, dynamic>?;
          if (pubspec != null) {
            description = (pubspec['description'] as String?) ?? description;
            final repo = pubspec['repository'] as String?;
            final home = pubspec['homepage'] as String?;
            if (repo != null && repo.isNotEmpty) {
              repositoryUrl = repo;
            } else if (home != null && home.isNotEmpty) {
              repositoryUrl = home;
            }

            final env = pubspec['environment'] as Map<String, dynamic>?;
            if (env != null) {
              dartConstraint = (env['sdk'] as String?) ?? dartConstraint;
              flutterConstraint =
                  (env['flutter'] as String?) ?? flutterConstraint;
            }

            final rawTopics = pubspec['topics'] as List<dynamic>?;
            if (rawTopics != null && rawTopics.isNotEmpty) {
              topics = rawTopics.map((e) => e.toString()).toList();
            }

            final rawDeps = pubspec['dependencies'] as Map<String, dynamic>?;
            if (rawDeps != null && rawDeps.isNotEmpty) {
              dependencies = rawDeps.map((k, v) {
                if (v is Map && v.containsKey('sdk')) {
                  return MapEntry(k, 'sdk (${v['sdk']})');
                }
                return MapEntry(k, v?.toString() ?? 'any');
              });
            }

            final rawExecs = pubspec['executables'] as Map<String, dynamic>?;
            if (rawExecs != null && rawExecs.isNotEmpty) {
              executables = rawExecs.map(
                (k, v) => MapEntry(k, v?.toString() ?? k),
              );
            }
          }
        }

        final rawVersions = pkgJson['versions'] as List<dynamic>?;
        if (rawVersions != null && rawVersions.isNotEmpty) {
          final parsedVersions = <String>[];
          for (final entry in rawVersions) {
            final map = entry as Map<String, dynamic>;
            final v = map['version'] as String?;
            if (v != null && v.isNotEmpty) {
              parsedVersions.add(v);
              final pubStr = map['published'] as String?;
              final dt = pubStr == null ? null : DateTime.tryParse(pubStr);
              if (dt != null) {
                versionDates[v] = dt;
              }
            }
          }
          if (parsedVersions.isNotEmpty) {
            versions = parsedVersions;
          }
        }
      }

      // 2. Fetch package score
      final scoreUri = Uri.parse('$baseUrl/packages/$packageName/score');
      final scoreResponse = await httpClient.get(
        scoreUri,
        headers: {'Accept': 'application/json'},
      );

      int grantedPoints = current.grantedPoints;
      int maxPoints = current.maxPoints;
      int likeCount = current.likeCount;
      int downloadCount30Days = current.downloadCount30Days;
      List<String> platforms = List.from(current.platforms);
      bool isWasmReady = current.isWasmReady;
      String publisherId = current.publisherId;
      List<String> scoreTags = List.from(current.scoreTags);

      if (scoreResponse.statusCode == 200) {
        final Map<String, dynamic> scoreJson =
            jsonDecode(scoreResponse.body) as Map<String, dynamic>;
        grantedPoints =
            (scoreJson['grantedPoints'] as num?)?.toInt() ?? grantedPoints;
        maxPoints = (scoreJson['maxPoints'] as num?)?.toInt() ?? maxPoints;
        likeCount = (scoreJson['likeCount'] as num?)?.toInt() ?? likeCount;
        downloadCount30Days =
            (scoreJson['downloadCount30Days'] as num?)?.toInt() ??
                downloadCount30Days;

        final tags = (scoreJson['tags'] as List<dynamic>?)
                ?.map((t) => t.toString())
                .toList() ??
            [];
        if (tags.isNotEmpty) {
          scoreTags = tags;
        }

        final foundPlatforms = tags
            .where((t) => t.startsWith('platform:'))
            .map((t) => t.replaceFirst('platform:', ''))
            .toList();
        if (foundPlatforms.isNotEmpty) {
          platforms = foundPlatforms;
        }

        isWasmReady = tags.contains('is:wasm-ready');

        for (final tag in tags) {
          if (tag.startsWith('publisher:')) {
            publisherId = tag.replaceFirst('publisher:', '');
          }
        }
      }

      // 3. Fetch publisher endpoint if available
      try {
        final pubUri = Uri.parse('$baseUrl/packages/$packageName/publisher');
        final pubResponse = await httpClient.get(
          pubUri,
          headers: {'Accept': 'application/json'},
        );
        if (pubResponse.statusCode == 200) {
          final Map<String, dynamic> pubJson =
              jsonDecode(pubResponse.body) as Map<String, dynamic>;
          final id = pubJson['publisherId'] as String?;
          if (id != null && id.isNotEmpty) {
            publisherId = id;
          }
        }
      } catch (_) {
        // Publisher endpoint is optional
      }

      // 4. Fetch dynamic CHANGELOG.md resolved from pub.dev repository metadata
      List<PackageRelease> releases = const [];
      String? changelogError;
      try {
        final changelogUri = _resolveChangelogUri(repositoryUrl);
        final changelogResponse = await httpClient.get(changelogUri);
        if (changelogResponse.statusCode == 200 &&
            changelogResponse.body.isNotEmpty) {
          releases = parseChangelogMarkdown(
            changelogResponse.body,
            latestPublishedDate: publishedDate,
            versionDates: versionDates,
          );
        } else {
          changelogError =
              'Failed to load changelog (HTTP ${changelogResponse.statusCode})';
        }
      } catch (e) {
        changelogError = e.toString();
      }

      // Update state with newly fetched dynamic metrics and changelog
      packageNotifier.value = PubPackageData(
        name: packageName,
        version: version,
        description: description,
        repositoryUrl: repositoryUrl,
        homepageUrl: 'https://pub.dev/packages/$packageName',
        publishedDate: publishedDate,
        grantedPoints: grantedPoints,
        maxPoints: maxPoints,
        likeCount: likeCount,
        downloadCount30Days: downloadCount30Days,
        publisherId: publisherId,
        platforms: platforms,
        isWasmReady: isWasmReady,
        dartConstraint: dartConstraint,
        flutterConstraint: flutterConstraint,
        versions: versions,
        releases: releases,
        versionDates: versionDates,
        topics: topics,
        dependencies: dependencies,
        executables: executables,
        scoreTags: scoreTags,
        isLoading: false,
        error: changelogError,
      );
    } catch (e) {
      if (kDebugMode) {
        print('PubDevService fetch error: $e');
      }
      packageNotifier.value = current.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    } finally {
      if (shouldCloseClient) {
        httpClient.close();
      }
    }
  }

  static Uri _resolveChangelogUri(String repositoryUrl) {
    final ghMatch = RegExp(r'^https?://github\.com/([^/]+)/([^/#?]+)')
        .firstMatch(repositoryUrl.trim());
    if (ghMatch != null) {
      final owner = ghMatch.group(1)!;
      final repo = ghMatch.group(2)!.replaceAll(RegExp(r'\.git$'), '');
      return Uri.parse(
        'https://raw.githubusercontent.com/$owner/$repo/main/CHANGELOG.md',
      );
    }
    return Uri.parse(changelogRawUrl);
  }

  /// Parses Markdown CHANGELOG format into structured [PackageRelease] items.
  static List<PackageRelease> parseChangelogMarkdown(
    String markdown, {
    DateTime? latestPublishedDate,
    Map<String, DateTime> versionDates = const {},
  }) {
    final releases = <PackageRelease>[];
    final lines = markdown.split('\n');
    String currentVersion = '';
    final currentChanges = <PackageChange>[];

    void commitRelease() {
      if (currentVersion.isNotEmpty) {
        final isLatest = releases.isEmpty;
        final normalizedVersion = currentVersion.startsWith('v')
            ? currentVersion.substring(1)
            : currentVersion;
        final matchedDate = versionDates[normalizedVersion] ??
            (isLatest ? latestPublishedDate : null);
        final releaseDate = matchedDate != null
            ? '${_monthName(matchedDate.month)} ${matchedDate.day}, ${matchedDate.year}'
            : '';

        releases.add(
          PackageRelease(
            version: normalizedVersion,
            date: releaseDate,
            badge: isLatest
                ? AppStrings.changelogBadgeLatest
                : AppStrings.changelogBadgeRelease,
            description: currentChanges.isNotEmpty
                ? currentChanges.first.title
                : '${AppStrings.changelogBadgeRelease} $normalizedVersion',
            changes: List.from(currentChanges),
          ),
        );
        currentChanges.clear();
      }
    }

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.startsWith('## ')) {
        commitRelease();
        currentVersion = line.replaceFirst('## ', '').trim();
      } else if (line.startsWith('* ') || line.startsWith('- ')) {
        final bullet = line.substring(2).trim();
        if (bullet.isEmpty) continue;

        // Check if bullet has bold title e.g. **Title**: Description
        final match = RegExp(r'^\*\*(.*?)\*\*:\s*(.*)$').firstMatch(bullet);
        if (match != null) {
          final title = match.group(1) ?? '';
          final desc = match.group(2) ?? '';
          final lower = title.toLowerCase();
          final isAdded = !lower.contains('fix') && !lower.contains('improve');
          currentChanges.add(
            PackageChange(
              isAdded: isAdded,
              title: title,
              description: desc,
            ),
          );
        } else {
          final dotIndex = bullet.indexOf('. ');
          if (dotIndex != -1 && dotIndex < 60) {
            final title = bullet.substring(0, dotIndex).trim();
            final desc = bullet.substring(dotIndex + 2).trim();
            currentChanges.add(
              PackageChange(
                isAdded: !bullet.toLowerCase().contains('fix'),
                title: title,
                description: desc.isNotEmpty ? desc : title,
              ),
            );
          } else {
            currentChanges.add(
              PackageChange(
                isAdded: true,
                title: bullet,
                description: bullet,
              ),
            );
          }
        }
      }
    }
    commitRelease();
    return releases;
  }

  static String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    if (month >= 1 && month <= 12) {
      return months[month - 1];
    }
    return '';
  }
}
