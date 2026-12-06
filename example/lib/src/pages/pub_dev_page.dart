import 'package:flutter/material.dart';

import '../components/app_icons.dart';
import '../components/code_snippet_box.dart';
import '../constants/app_strings.dart';
import '../services/pub_dev_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import '../utils/clipboard_helper.dart';

/// Clean, minimal documentation-style Store Presence page displaying live
/// package metrics, runtime constraints, dependencies, and release history
/// sourced from [PubDevService], styled after [McpWebhooksPage].
class PubDevPage extends StatelessWidget {
  const PubDevPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return ValueListenableBuilder<PubPackageData>(
      valueListenable: PubDevService.instance.packageNotifier,
      builder: (context, data, _) {
        final orderedVersions =
            (data.versions.length > 1 && data.versions.last == data.version)
                ? data.versions.reversed.toList()
                : data.versions;

        final publishedLabel = data.publishedDate != null
            ? '${AppStrings.pubDevPublishedPrefix}${_formatDate(data.publishedDate!)}'
            : null;

        final metrics = [
          (
            label: AppStrings.pubDevMetricLatestVersion,
            value: 'v${data.version}',
          ),
          (
            label: AppStrings.pubDevMetricPoints,
            value: '${data.grantedPoints}/${data.maxPoints}',
          ),
          (
            label: AppStrings.pubDevMetricLikes,
            value: '${data.likeCount}',
          ),
          (
            label: AppStrings.pubDevMetricDownloads,
            value: '${data.downloadCount30Days}',
          ),
          (
            label: AppStrings.pubDevMetricPlatforms,
            value: '${data.platforms.length}/6',
          ),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── 1. Page Header (MCP Page Rhythm) ──
            Text(
              AppStrings.pubDevPageTitle,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h4,
            Text(
              publishedLabel != null
                  ? '${data.name} · v${data.version} · $publishedLabel'
                  : '${data.name} · v${data.version}',
              style: AppTypography.bodySmallTertiary,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.description,
                    style: AppTypography.bodyMediumLoose,
                  ),
                  AppDimensions.h10,
                  const Text(
                    AppStrings.pubDevPageSubtitle,
                    style: AppTypography.bodyMediumLoose,
                  ),
                ],
              ),
            ),
            AppDimensions.h28,
            const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            AppDimensions.h28,

            // ── 2. Package Score & Adoption ──
            const Text(AppStrings.pubDevSectionScore, style: AppTypography.h2),
            AppDimensions.h8,
            const Text(
              AppStrings.pubDevSectionScoreDesc,
              style: AppTypography.bodySmallSecondary,
            ),
            AppDimensions.h16,
            _MinimalMetricsStrip(items: metrics, isMobile: isMobile),
            AppDimensions.h48,

            // ── 3. Install Package ──
            const Text(AppStrings.pubDevSectionInstall, style: AppTypography.h2),
            AppDimensions.h8,
            const Text(
              AppStrings.pubDevSectionInstallDesc,
              style: AppTypography.bodySmallSecondary,
            ),
            AppDimensions.h12,
            CodeSnippetBox(
              label: AppStrings.installStep1CliLabel,
              code: 'flutter pub add ${data.name}',
              maxHeight: null,
            ),
            AppDimensions.h12,
            CodeSnippetBox(
              label: AppStrings.pubDevInstallPubspecTitle,
              code: 'dependencies:\n  ${data.name}: ^${data.version}',
              maxHeight: null,
            ),
            AppDimensions.h48,

            // ── 4. Runtime & Environment ──
            const Text(
              AppStrings.pubDevSectionPlatforms,
              style: AppTypography.h2,
            ),
            AppDimensions.h8,
            const Text(
              AppStrings.pubDevSectionPlatformsDesc,
              style: AppTypography.bodySmallSecondary,
            ),
            AppDimensions.h20,
            _RuntimeEnvironmentBlock(
              dartConstraint: data.dartConstraint,
              flutterConstraint: data.flutterConstraint,
              platforms: data.platforms.map(_capitalize).toList(),
            ),
            AppDimensions.h48,

            // ── 5. Published Versions ──
            const Text(
              AppStrings.pubDevSectionVersions,
              style: AppTypography.h2,
            ),
            AppDimensions.h8,
            const Text(
              AppStrings.pubDevSectionVersionsDesc,
              style: AppTypography.bodySmallSecondary,
            ),
            AppDimensions.h16,
            _VersionsTable(
              packageName: data.name,
              latestVersion: data.version,
              versions: orderedVersions,
              versionDates: data.versionDates,
            ),
          ],
        );
      },
    );
  }

  static String _capitalize(String value) {
    if (value.isEmpty) return value;
    if (value.toLowerCase() == 'ios') return 'iOS';
    if (value.toLowerCase() == 'macos') return 'macOS';
    return value[0].toUpperCase() + value.substring(1);
  }

  static String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final local = date.toLocal();
    return '${months[local.month - 1]} ${local.day}, ${local.year}';
  }
}

class _MinimalMetricsStrip extends StatelessWidget {
  const _MinimalMetricsStrip({
    required this.items,
    required this.isMobile,
  });

  final List<({String label, String value})> items;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppInsets.h16v14,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadii.rounded8,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: isMobile
          ? Wrap(
              spacing: AppDimensions.d24,
              runSpacing: AppDimensions.d16,
              children: [
                for (final item in items)
                  _MetricCell(label: item.label, value: item.value),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final item in items)
                  _MetricCell(label: item.label, value: item.value),
              ],
            ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(value, style: AppTypography.metricValue),
        AppDimensions.h2,
        Text(label, style: AppTypography.metricLabel),
      ],
    );
  }
}

class _HairlineKeyValueRows extends StatelessWidget {
  const _HairlineKeyValueRows({required this.rows});

  final List<({String label, String value})> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < rows.length; i++)
          Container(
            padding: AppInsets.v10,
            decoration: i == rows.length - 1
                ? null
                : const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.black06,
                        width: AppDimensions.d1,
                      ),
                    ),
                  ),
            child: Row(
              children: [
                Text(
                  rows[i].label,
                  style: AppTypography.codeMediumDarkBold,
                ),
                const Spacer(),
                Text(
                  rows[i].value,
                  style: AppTypography.codeSmallCodeDark,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _RuntimeEnvironmentBlock extends StatelessWidget {
  const _RuntimeEnvironmentBlock({
    required this.dartConstraint,
    required this.flutterConstraint,
    required this.platforms,
  });

  final String dartConstraint;
  final String flutterConstraint;
  final List<String> platforms;

  static Widget _buildPlatformIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'android':
        return const Icon(
          Icons.android_rounded,
          size: AppDimensions.d14,
          color: AppColors.platformAndroid,
        );
      case 'ios':
        return const Icon(
          Icons.apple_rounded,
          size: AppDimensions.d15,
          color: AppColors.platformApple,
        );
      case 'windows':
        return const Icon(
          Icons.window_rounded,
          size: AppDimensions.d14,
          color: AppColors.platformWindows,
        );
      case 'linux':
        return AppIcons.linux(size: AppDimensions.d14);
      case 'macos':
        return AppIcons.macFinder(size: AppDimensions.d14);
      case 'web':
      default:
        return const Icon(
          Icons.language_rounded,
          size: AppDimensions.d14,
          color: AppColors.platformWeb,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HairlineKeyValueRows(
          rows: [
            (label: AppStrings.pubDevDartSdkLabel, value: dartConstraint),
            (label: AppStrings.pubDevFlutterSdkLabel, value: flutterConstraint),
          ],
        ),
        if (platforms.isNotEmpty) ...[
          AppDimensions.h24,
          const Text(
            AppStrings.pubDevSupportedPlatformsLabel,
            style: AppTypography.overlineMiniMuted,
          ),
          AppDimensions.h10,
          Wrap(
            spacing: AppDimensions.d8,
            runSpacing: AppDimensions.d8,
            children: [
              for (final platform in platforms)
                Container(
                  padding: AppInsets.h10v5,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceMuted,
                    borderRadius: AppRadii.rounded6,
                    border: Border.all(
                      color: AppColors.borderSubtle,
                      width: AppDimensions.d1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildPlatformIcon(platform),
                      AppDimensions.w6,
                      Text(
                        platform,
                        style: AppTypography.codeSmallCodeDark,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _VersionsTable extends StatelessWidget {
  const _VersionsTable({
    required this.packageName,
    required this.latestVersion,
    required this.versions,
    required this.versionDates,
  });

  final String packageName;
  final String latestVersion;
  final List<String> versions;
  final Map<String, DateTime> versionDates;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadii.rounded8,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: ClipRRect(
        borderRadius: AppRadii.rounded8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.surfaceLight,
              padding: AppInsets.h16v10,
              child: const Row(
                children: [
                  SizedBox(
                    width: AppDimensions.d110,
                    child: Text(
                      AppStrings.pubDevColVersion,
                      style: AppTypography.overlineMiniMuted,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      AppStrings.pubDevColPublished,
                      style: AppTypography.overlineMiniMuted,
                    ),
                  ),
                  Text(
                    AppStrings.pubDevColConstraint,
                    style: AppTypography.overlineMiniMuted,
                  ),
                ],
              ),
            ),
            const Divider(
              color: AppColors.borderSubtle,
              height: AppDimensions.d1,
            ),
            for (int i = 0; i < versions.length; i++) ...[
              _VersionRow(
                packageName: packageName,
                version: versions[i],
                isLatest: versions[i] == latestVersion,
                publishedDate: versionDates[versions[i]],
              ),
              if (i < versions.length - 1)
                const Divider(
                  color: AppColors.borderSubtle,
                  height: AppDimensions.d1,
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _VersionRow extends StatefulWidget {
  const _VersionRow({
    required this.packageName,
    required this.version,
    required this.isLatest,
    this.publishedDate,
  });

  final String packageName;
  final String version;
  final bool isLatest;
  final DateTime? publishedDate;

  @override
  State<_VersionRow> createState() => _VersionRowState();
}

class _VersionRowState extends State<_VersionRow> {
  final ValueNotifier<bool> _copied = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _copied.dispose();
    _hovered.dispose();
    super.dispose();
  }

  Future<void> _copyConstraint() async {
    final snippet = '${widget.packageName}: ^${widget.version}';
    final ok = await ClipboardHelper.copy(
      context,
      snippet,
      successMessage: AppStrings.copiedWithCommand(snippet),
    );
    if (ok && mounted) {
      _copied.value = true;
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) _copied.value = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateText = widget.publishedDate != null
        ? PubDevPage._formatDate(widget.publishedDate!)
        : AppStrings.pubDevUnknownDate;

    return Padding(
      padding: AppInsets.h16v12,
      child: Row(
        children: [
          SizedBox(
            width: AppDimensions.d110,
            child: Text(
              widget.isLatest
                  ? 'v${widget.version} (${AppStrings.pubDevVersionLatest})'
                  : 'v${widget.version}',
              style: widget.isLatest
                  ? AppTypography.codeMediumDarkBold
                  : AppTypography.codeSmall,
            ),
          ),
          Expanded(
            child: Text(
              dateText,
              style: AppTypography.bodySmallTertiary,
            ),
          ),
          SelectionContainer.disabled(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => _hovered.value = true,
              onExit: (_) => _hovered.value = false,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _copyConstraint,
                child: ValueListenableBuilder<bool>(
                  valueListenable: _copied,
                  builder: (context, copied, _) {
                    return ValueListenableBuilder<bool>(
                      valueListenable: _hovered,
                      builder: (context, hovered, _) {
                        return Text(
                          copied
                              ? AppStrings.actionCopied
                              : '${AppStrings.pubDevCopyDepPrefix}${widget.version}',
                          style: AppTypography.bodySmall.copyWith(
                            color: copied
                                ? AppColors.accentGreenDark
                                : (hovered
                                    ? AppColors.accentBlue
                                    : AppColors.textSecondary),
                            decoration: hovered && !copied
                                ? TextDecoration.underline
                                : TextDecoration.none,
                            decorationColor: AppColors.accentBlue,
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
    );
  }
}
