import 'package:flutter/material.dart';

import '../components/code_snippet_box.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';

/// Ordered subsections displayed in [ApiPage] and the left sidebar sub-tree.
const List<DocSubSection> kApiSections = [
  DocSubSection(id: 'overview', title: AppStrings.apiSecOverview),
  DocSubSection(id: 'props', title: AppStrings.apiSecProps),
  DocSubSection(id: 'basic-usage', title: AppStrings.apiSecBasicUsage),
  DocSubSection(id: 'copy-formats', title: AppStrings.apiSecCopyFormats),
  DocSubSection(id: 'identifiers', title: AppStrings.apiSecIdentifiers),
  DocSubSection(id: 'open-in-editor', title: AppStrings.apiSecOpenInEditor),
  DocSubSection(id: 'routing-and-shortcuts', title: AppStrings.apiSecRoutingShortcuts),
  DocSubSection(id: 'annotation-type', title: AppStrings.apiSecAnnotationType),
  DocSubSection(id: 'http-api', title: AppStrings.apiSecHttpApi),
  DocSubSection(id: 'real-time-events', title: AppStrings.apiSecRealTimeEvents),
  DocSubSection(id: 'storage', title: AppStrings.apiSecStorage),
  DocSubSection(id: 'programmatic-usage', title: AppStrings.apiSecProgrammaticUsage),
];

/// Programmatic API & HTTP reference documentation for `flutter_agentation`.
class ApiPage extends StatelessWidget {
  const ApiPage({
    super.key,
    this.sectionKeys = const {},
  });

  final Map<String, GlobalKey> sectionKeys;

  Key? _keyFor(String id) => sectionKeys[id];

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Page Header ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.apiPageTitle,
              style: isMobile ? AppTypography.h3 : AppTypography.h2,
            ),
            AppDimensions.h14,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppDimensions.d720),
              child: const Text(
                AppStrings.apiPageSubtitle,
                style: AppTypography.bodyMediumLoose,
              ),
            ),
          ],
        ),
        AppDimensions.h28,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h28,

        // ── 1. Overview ──
        Text(AppStrings.apiOverviewHeading, key: _keyFor('overview'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiOverviewIntro,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h10,
        for (final bullet in AppStrings.apiOverviewBullets) _ApiBullet(bullet),
        AppDimensions.h40,

        // ── 2. Parameters / Props ──
        Text(AppStrings.apiParametersHeading, key: _keyFor('props'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiParametersDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _ApiSpecTable(
          col1Header: AppStrings.apiColParameter,
          col2Header: AppStrings.apiColTypeDefault,
          col3Header: AppStrings.mcpColDescription,
          col1Width: 160.0,
          col2Width: 148.0,
          rows: AppStrings.apiParameterRows,
        ),
        AppDimensions.h40,

        // ── 3. Basic Usage ──
        Text(AppStrings.apiBasicUsageHeading, key: _keyFor('basic-usage'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiBasicUsageDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.installStep2File,
          code: AppStrings.apiBasicUsageSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 4. Copy Formats ──
        Text(AppStrings.apiCopyFormatsHeading, key: _keyFor('copy-formats'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiCopyFormatsDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.apiCopyFormatsLabel,
          code: AppStrings.apiCopyFormatsSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 5. Identifiers ──
        Text(AppStrings.apiIdentifiersHeading, key: _keyFor('identifiers'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiIdentifiersDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.apiIdentifiersLabel,
          code: AppStrings.apiIdentifiersSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 6. Open in Editor ──
        Text(AppStrings.apiOpenInEditorHeading, key: _keyFor('open-in-editor'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiOpenInEditorDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.apiOpenInEditorLabel,
          code: AppStrings.apiOpenInEditorSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 7. Routing & Shortcuts ──
        Text(AppStrings.apiRoutingHeading, key: _keyFor('routing-and-shortcuts'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiRoutingDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h40,

        // ── 8. Annotation Type ──
        Text(AppStrings.apiAnnotationTypeHeading, key: _keyFor('annotation-type'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiAnnotationTypeDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.mcpDartModelLabel,
          code: AppStrings.apiAnnotationTypeSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 9. HTTP API ──
        Text(AppStrings.apiHttpApiHeading, key: _keyFor('http-api'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiHttpApiDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h16,
        const _ApiSpecTable(
          col1Header: AppStrings.mcpColMethod,
          col2Header: AppStrings.mcpColEndpoint,
          col3Header: AppStrings.mcpColDescription,
          col1Width: 68.0,
          col2Width: 204.0,
          rows: AppStrings.apiHttpRows,
        ),
        AppDimensions.h40,

        // ── 10. Real-Time Events ──
        Text(AppStrings.apiRealTimeHeading, key: _keyFor('real-time-events'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiRealTimeDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.apiSseLabel,
          code: AppStrings.apiSseCurlSnippet,
          maxHeight: null,
        ),
        AppDimensions.h40,

        // ── 11. Storage ──
        Text(AppStrings.apiStorageHeading, key: _keyFor('storage'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiStorageDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h40,

        // ── 12. Programmatic Usage ──
        Text(AppStrings.apiProgrammaticHeading, key: _keyFor('programmatic-usage'), style: AppTypography.h2),
        AppDimensions.h8,
        const Text(
          AppStrings.apiProgrammaticDesc,
          style: AppTypography.bodySmallSecondary,
        ),
        AppDimensions.h12,
        const CodeSnippetBox(
          label: AppStrings.apiProgrammaticLabel,
          code: AppStrings.apiProgrammaticSnippet,
          maxHeight: null,
        ),
      ],
    );
  }
}

class _ApiBullet extends StatelessWidget {
  const _ApiBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppInsets.docStep,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: AppInsets.t6r10,
            width: AppDimensions.d5,
            height: AppDimensions.d5,
            decoration: const BoxDecoration(
              color: AppColors.textTertiary,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTypography.bodySmallSecondary.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

typedef _ApiRow = ({String col1, String col2, String col3});

class _ApiSpecTable extends StatelessWidget {
  const _ApiSpecTable({
    required this.col1Header,
    required this.col2Header,
    required this.col3Header,
    required this.rows,
    required this.col1Width,
    required this.col2Width,
  });

  final String col1Header;
  final String col2Header;
  final String col3Header;
  final List<_ApiRow> rows;
  final double col1Width;
  final double col2Width;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 520.0;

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
                if (!isNarrow) ...[
                  Container(
                    color: AppColors.surfaceLight,
                    padding: AppInsets.h16v10,
                    child: Row(
                      children: [
                        SizedBox(
                          width: col1Width,
                          child: Text(col1Header, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        SizedBox(
                          width: col2Width,
                          child: Text(col2Header, style: AppTypography.overlineMiniMuted),
                        ),
                        AppDimensions.w12,
                        Expanded(
                          child: Text(col3Header, style: AppTypography.overlineMiniMuted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                ],
                ...List.generate(rows.length, (idx) {
                  final row = rows[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: AppInsets.h16v12,
                        child: isNarrow ? _buildMobileRow(row) : _buildDesktopRow(row),
                      ),
                      if (idx < rows.length - 1)
                        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
                    ],
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopRow(_ApiRow row) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: col1Width,
          child: Text(row.col1, style: AppTypography.codeMediumDarkBold),
        ),
        AppDimensions.w12,
        SizedBox(
          width: col2Width,
          child: Text(
            row.col2,
            style: AppTypography.tableMonoCellMuted.copyWith(
              fontSize: 11.0,
              height: 1.45,
            ),
          ),
        ),
        AppDimensions.w12,
        Expanded(
          child: Text(
            row.col3,
            style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow(_ApiRow row) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(row.col1, style: AppTypography.codeMediumDarkBold),
        AppDimensions.h4,
        Text(
          row.col2,
          style: AppTypography.tableMonoCellMuted.copyWith(fontSize: 11.0),
        ),
        AppDimensions.h6,
        Text(
          row.col3,
          style: AppTypography.bodySmallSecondary.copyWith(height: 1.45),
        ),
      ],
    );
  }
}
