import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../services/pub_dev_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Release history page matching the clean editorial Agentation changelog design,
/// sourced dynamically from [PubDevService].
class ChangelogPage extends StatelessWidget {
  const ChangelogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return ValueListenableBuilder<PubPackageData>(
      valueListenable: PubDevService.instance.packageNotifier,
      builder: (context, data, _) {
        final releases = data.releases;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Text(
              AppStrings.changelogTitle,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h4,
            const Text(
              AppStrings.changelogSubtitle,
              style: AppTypography.bodySmallTertiary,
            ),
            AppDimensions.h24,
            const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            AppDimensions.h24,

            // ── Releases List ──
            if (releases.isEmpty && data.isLoading)
              const _ChangelogStateCard(isLoading: true)
            else if (releases.isEmpty)
              const _ChangelogStateCard(isLoading: false)
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: releases.length,
                separatorBuilder: (context, index) => const Padding(
                  padding: AppInsets.v28,
                  child: Divider(
                    color: AppColors.borderSubtle,
                    height: AppDimensions.d1,
                  ),
                ),
                itemBuilder: (context, index) {
                  return _ReleaseBlock(release: releases[index]);
                },
              ),
          ],
        );
      },
    );
  }
}

class _ReleaseBlock extends StatelessWidget {
  const _ReleaseBlock({required this.release});

  final PackageRelease release;

  @override
  Widget build(BuildContext context) {
    final addedChanges = release.changes.where((c) => c.isAdded).toList();
    final improvedChanges = release.changes.where((c) => !c.isAdded).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Version + Publish Date Row
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppDimensions.d10,
          runSpacing: AppDimensions.d4,
          children: [
            Text(
              release.version,
              style: AppTypography.cardTitle,
            ),
            if (release.date.isNotEmpty)
              Text(
                release.date,
                style: AppTypography.bodySmallTertiary,
              ),
          ],
        ),
        if (addedChanges.isNotEmpty) ...[
          AppDimensions.h16,
          _ChangelogCategoryGroup(
            label: AppStrings.changelogGroupAdded,
            changes: addedChanges,
          ),
        ],
        if (improvedChanges.isNotEmpty) ...[
          AppDimensions.h16,
          _ChangelogCategoryGroup(
            label: AppStrings.changelogGroupImproved,
            changes: improvedChanges,
          ),
        ],
      ],
    );
  }
}

class _ChangelogCategoryGroup extends StatelessWidget {
  const _ChangelogCategoryGroup({
    required this.label,
    required this.changes,
  });

  final String label;
  final List<PackageChange> changes;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySmallTertiary.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        AppDimensions.h10,
        for (int i = 0; i < changes.length; i++) ...[
          _ChangelogBullet(change: changes[i]),
          if (i < changes.length - 1) AppDimensions.h8,
        ],
      ],
    );
  }
}

class _ChangelogBullet extends StatelessWidget {
  const _ChangelogBullet({required this.change});

  final PackageChange change;

  @override
  Widget build(BuildContext context) {
    final hasExtraDesc =
        change.description != change.title && change.description.isNotEmpty;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: AppInsets.t7r10,
          width: AppDimensions.d4,
          height: AppDimensions.d4,
          decoration: const BoxDecoration(
            color: AppColors.textMuted,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: AppTypography.bodySmallSecondary.copyWith(height: 1.55),
              children: [
                if (hasExtraDesc) ...[
                  TextSpan(
                    text: '${change.title}: ',
                    style: AppTypography.bodySmallSecondary.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      height: 1.55,
                    ),
                  ),
                  ..._buildInlineCodeSpans(change.description),
                ] else
                  ..._buildInlineCodeSpans(change.title),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<InlineSpan> _buildInlineCodeSpans(String text) {
    final spans = <InlineSpan>[];
    final regex = RegExp(r'`([^`]+)`');
    int lastEnd = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: text.substring(lastEnd, match.start)));
      }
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
      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastEnd)));
    }
    return spans;
  }
}

class _ChangelogStateCard extends StatelessWidget {
  const _ChangelogStateCard({required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppInsets.h16v12,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadii.rounded8,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: isLoading
          ? Row(
              children: const [
                SizedBox(
                  width: AppDimensions.d16,
                  height: AppDimensions.d16,
                  child: CircularProgressIndicator(
                    strokeWidth: AppDimensions.d2,
                    color: AppColors.accentBlue,
                  ),
                ),
                AppDimensions.w12,
                Text(
                  AppStrings.changelogLoading,
                  style: AppTypography.bodySmallSecondary,
                ),
              ],
            )
          : Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppDimensions.d12,
              runSpacing: AppDimensions.d8,
              children: [
                const Text(
                  AppStrings.changelogEmpty,
                  style: AppTypography.bodySmallSecondary,
                ),
                OutlinedButton(
                  style: AppTheme.compactOutlinedButton,
                  onPressed: PubDevService.instance.fetchPackageData,
                  child: const Text(
                    AppStrings.changelogRetryBtn,
                    style: AppTypography.buttonSmall,
                  ),
                ),
              ],
            ),
    );
  }
}

typedef ChangelogSection = ChangelogPage;
