import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../constants/app_strings.dart';
import '../pages/api_page.dart';
import '../pages/features_page.dart';
import '../pages/mcp_webhooks_page.dart';
import '../pages/schema_page.dart';
import '../routes/app_router.dart';
import '../theme/app_theme.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import 'package:flutter_agentation/flutter_agentation.dart';
import 'agentation_logo.dart';
import 'app_icons.dart';
import 'hover_tile.dart';
import 'native_link_wrapper.dart';
import '../services/pub_dev_service.dart';
import '../theme/app_colors.dart';
import '../utils/breakpoints.dart';
import '../utils/clipboard_helper.dart';

class NavbarSection extends StatelessWidget {
  const NavbarSection({
    super.key,
    this.onNavigate,
    this.isVertical = false,
    this.activeSection = 'overview',
    this.activeSubSection = 'annotation-modes',
    this.onSelectSubSection,
    this.isMobileMenuOpen = false,
    this.onToggleMobileMenu,
  });

  final ValueChanged<String>? onNavigate;
  final bool isVertical;
  final String activeSection;
  final String activeSubSection;
  final ValueChanged<String>? onSelectSubSection;
  final bool isMobileMenuOpen;
  final VoidCallback? onToggleMobileMenu;

  @override
  Widget build(BuildContext context) {
    return SelectionContainer.disabled(
      child: ValueListenableBuilder<PubPackageData>(
        valueListenable: PubDevService.instance.packageNotifier,
        builder: (context, data, _) {
          if (isVertical) {
            return _buildVerticalSidebar(context, data);
          }
          return _buildHorizontalNavbar(context, data);
        },
      ),
    );
  }

  Widget _buildVerticalSidebar(BuildContext context, PubPackageData data) {
    return Container(
      width: 188.0,
      color: AppColors.cardBackground,
      child: SingleChildScrollView(
        padding: AppInsets.sidebarVertical,
        child: Center(
          child: SizedBox(
            width: AppDimensions.d160,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo at top
              NativeLinkWrapper(
                url: AppRouter.pathFor(AppRouter.overview),
                target: LinkTarget.self,
                onTap: () => onNavigate?.call(AppRouter.overview),
                child: const AgentationLogo(
                  height: AppDimensions.d24,
                  alignment: Alignment.centerLeft,
                ),
              ),
            AppDimensions.h28,

            // ── Primary Docs Group ──
            _SidebarLink(
              label: AppStrings.navOverview,
              routeKey: AppRouter.overview,
              isActive: activeSection == AppRouter.overview,
              onTap: () => onNavigate?.call(AppRouter.overview),
            ),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navInstallation,
              routeKey: AppRouter.installation,
              isActive: activeSection == AppRouter.installation,
              onTap: () => onNavigate?.call(AppRouter.installation),
            ),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navFeatures,
              routeKey: AppRouter.features,
              isActive: activeSection == AppRouter.features,
              onTap: () => onNavigate?.call(AppRouter.features),
            ),
            if (activeSection == AppRouter.features)
              _buildSubNav(kFeatureSections),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navOutput,
              routeKey: AppRouter.output,
              isActive: activeSection == AppRouter.output,
              onTap: () => onNavigate?.call(AppRouter.output),
            ),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navSchema,
              routeKey: AppRouter.schema,
              isActive: activeSection == AppRouter.schema,
              onTap: () => onNavigate?.call(AppRouter.schema),
            ),
            if (activeSection == AppRouter.schema)
              _buildSubNav(kSchemaSections),

            const SizedBox(height: 24.0),

            // ── Tools Group ──
            const _SidebarGroupHeader(AppStrings.navGroupTools),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navMcp,
              routeKey: AppRouter.mcp,
              isActive: activeSection == AppRouter.mcp,
              onTap: () => onNavigate?.call(AppRouter.mcp),
            ),
            if (activeSection == AppRouter.mcp) _buildSubNav(kMcpSections),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navApi,
              routeKey: AppRouter.api,
              isActive: activeSection == AppRouter.api,
              onTap: () => onNavigate?.call(AppRouter.api),
            ),
            if (activeSection == AppRouter.api) _buildSubNav(kApiSections),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navWebhooks,
              routeKey: AppRouter.webhooks,
              isActive: activeSection == AppRouter.webhooks,
              onTap: () => onNavigate?.call(AppRouter.webhooks),
            ),

            const SizedBox(height: 24.0),

            // ── Resources Group ──
            const _SidebarGroupHeader(AppStrings.navGroupResources),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navChangelog,
              routeKey: AppRouter.changelog,
              isActive: activeSection == AppRouter.changelog,
              onTap: () => onNavigate?.call(AppRouter.changelog),
            ),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navFaq,
              routeKey: AppRouter.faq,
              isActive: activeSection == AppRouter.faq,
              onTap: () => onNavigate?.call(AppRouter.faq),
            ),
            AppDimensions.h6,
            _SidebarLink(
              label: AppStrings.navPubDev,
              routeKey: AppRouter.pubDev,
              isActive: activeSection == AppRouter.pubDev,
              onTap: () => onNavigate?.call(AppRouter.pubDev),
            ),

            AppDimensions.h12,

            // ── Minimal Version & Repository Footer ──
            _SidebarFooterMeta(
              version: data.version,
              homepageUrl: data.homepageUrl,
              repositoryUrl: data.repositoryUrl,
            ),
          ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalNavbar(BuildContext context, PubPackageData data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < Breakpoints.mobileMax;

        return Container(
          width: double.infinity,
          height: AppDimensions.d64,
          decoration: const BoxDecoration(
            color: AppColors.cardBackground,
            border: Border(
              bottom: BorderSide(
                color: AppColors.borderSubtle,
                width: AppDimensions.d1,
              ),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: Breakpoints.maxContentWidth,
              ),
              child: Padding(
                padding: isMobile
                    ? AppInsets.navbarMobile
                    : AppInsets.navbarHorizontal,
                child: Row(
                  children: [
                    // Brand Logo on Left
                    Flexible(
                      child: NativeLinkWrapper(
                        url: AppRouter.pathFor(AppRouter.overview),
                        target: LinkTarget.self,
                        onTap: () => onNavigate?.call(AppRouter.overview),
                        child: Padding(
                          padding: AppInsets.v4,
                          child: AgentationLogo(
                            height: isMobile
                                ? AppDimensions.d24
                                : AppDimensions.d28,
                          ),
                        ),
                      ),
                    ),

                    if (isMobile) ...[
                      const Spacer(),
                      IconButton(
                        key: const ValueKey('mobile_menu_button'),
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, anim) =>
                              ScaleTransition(scale: anim, child: child),
                          child: isMobileMenuOpen
                              ? const Icon(
                                  Icons.close_rounded,
                                  key: ValueKey('close_icon'),
                                  size: 24,
                                  color: AppColors.textPrimary,
                                )
                              : const Icon(
                                  Icons.menu_rounded,
                                  key: ValueKey('drawer_icon'),
                                  size: 24,
                                  color: AppColors.textPrimary,
                                ),
                        ),
                        onPressed: onToggleMobileMenu,
                      ),
                    ] else ...[
                      // Center Navigation Links
                      Expanded(
                        child: Center(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _NavLink(
                                  label: AppStrings.navOverview,
                                  routeKey: AppRouter.overview,
                                  isActive: activeSection == AppRouter.overview,
                                  onTap: () =>
                                      onNavigate?.call(AppRouter.overview),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navInstallation,
                                  routeKey: AppRouter.installation,
                                  isActive:
                                      activeSection == AppRouter.installation,
                                  onTap: () =>
                                      onNavigate?.call(AppRouter.installation),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navFeatures,
                                  routeKey: AppRouter.features,
                                  isActive: activeSection == AppRouter.features,
                                  onTap: () =>
                                      onNavigate?.call(AppRouter.features),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navOutput,
                                  routeKey: AppRouter.output,
                                  isActive: activeSection == AppRouter.output,
                                  onTap: () => onNavigate?.call(AppRouter.output),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navSchema,
                                  routeKey: AppRouter.schema,
                                  isActive: activeSection == AppRouter.schema,
                                  onTap: () => onNavigate?.call(AppRouter.schema),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navMcp,
                                  routeKey: AppRouter.mcp,
                                  isActive: activeSection == AppRouter.mcp,
                                  onTap: () => onNavigate?.call(AppRouter.mcp),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navApi,
                                  routeKey: AppRouter.api,
                                  isActive: activeSection == AppRouter.api,
                                  onTap: () => onNavigate?.call(AppRouter.api),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navWebhooks,
                                  routeKey: AppRouter.webhooks,
                                  isActive: activeSection == AppRouter.webhooks,
                                  onTap: () => onNavigate?.call(AppRouter.webhooks),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navChangelog,
                                  routeKey: AppRouter.changelog,
                                  isActive:
                                      activeSection == AppRouter.changelog,
                                  onTap: () =>
                                      onNavigate?.call(AppRouter.changelog),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navFaq,
                                  routeKey: AppRouter.faq,
                                  isActive: activeSection == AppRouter.faq,
                                  onTap: () => onNavigate?.call(AppRouter.faq),
                                ),
                                AppDimensions.w20,
                                _NavLink(
                                  label: AppStrings.navPubDev,
                                  routeKey: AppRouter.pubDev,
                                  isActive: activeSection == AppRouter.pubDev,
                                  onTap: () =>
                                      onNavigate?.call(AppRouter.pubDev),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Right Action Button: < > GitHub
                      NativeLinkWrapper(
                        url: data.repositoryUrl,
                        target: LinkTarget.blank,
                        child: FilledButton.icon(
                          style: AppTheme.compactPrimaryButton,
                          onPressed: () {
                            ClipboardHelper.copy(
                              context,
                              data.repositoryUrl,
                              successMessage:
                                  'GitHub repository link copied to clipboard',
                            );
                          },
                          icon: AgentationIcons.component(
                            size: AppDimensions.d13,
                            color: AppColors.textWhite,
                          ),
                          label: const Text(
                            'GitHub',
                            style: AppTypography.captionWhite,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSubNav(List<DocSubSection> sections) {
    return Padding(
      padding: AppInsets.sidebarSubList,
      child: _SidebarSubNavList(
        sections: sections,
        activeSectionId: activeSubSection,
        onSelect: (id) => onSelectSubSection?.call(id),
      ),
    );
  }
}

class _SidebarSubNavList extends StatelessWidget {
  const _SidebarSubNavList({
    required this.sections,
    required this.activeSectionId,
    required this.onSelect,
  });

  static const double _itemHeight = 25.0;

  final List<DocSubSection> sections;
  final String activeSectionId;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final foundIdx = sections.indexWhere((s) => s.id == activeSectionId);
    final activeIndex = foundIdx >= 0 ? foundIdx : 0;

    return Stack(
      children: [
        // Continuous subtle vertical hairline track
        Positioned(
          left: 0.0,
          top: 3.0,
          bottom: 3.0,
          width: 1.0,
          child: Container(color: AppColors.borderSubtle),
        ),
        // Smooth sliding dark vertical active indicator bar
        AnimatedPositioned(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          left: 0.0,
          top: (activeIndex * _itemHeight) + 3.0,
          width: 2.0,
          height: _itemHeight - 6.0,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.textPrimary,
              borderRadius: AppRadii.rounded1,
            ),
          ),
        ),
        // Sub-navigation items
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: sections.map((sec) {
            return _SidebarSubLink(
              title: sec.title,
              height: _itemHeight,
              isSelected: sec.id == activeSectionId,
              onTap: () => onSelect(sec.id),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SidebarSubLink extends StatefulWidget {
  const _SidebarSubLink({
    required this.title,
    required this.height,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final double height;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_SidebarSubLink> createState() => _SidebarSubLinkState();
}

class _SidebarSubLinkState extends State<_SidebarSubLink> {
  final ValueNotifier<bool> _hoveredNotifier = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hoveredNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SelectionContainer.disabled(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => _hoveredNotifier.value = true,
        onExit: (_) => _hoveredNotifier.value = false,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: ValueListenableBuilder<bool>(
            valueListenable: _hoveredNotifier,
            builder: (context, isHovered, _) {
              final Color textColor = widget.isSelected || isHovered
                  ? AppColors.textPrimary
                  : AppColors.textTertiary;

              return SizedBox(
                width: double.infinity,
                height: widget.height,
                child: Padding(
                  padding: AppInsets.l10,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 160),
                      curve: Curves.easeOut,
                      style: AppTypography.sidebarSubNav.copyWith(
                        fontSize: 11.5,
                        height: 1.25,
                        color: textColor,
                        fontWeight: widget.isSelected
                            ? FontWeight.w500
                            : FontWeight.w400,
                      ),
                      child: Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SidebarGroupHeader extends StatelessWidget {
  const _SidebarGroupHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppInsets.b2,
      child: Text(
        title,
        style: AppTypography.sidebarGroupHeader,
      ),
    );
  }
}

class _SidebarLink extends StatefulWidget {
  const _SidebarLink({
    required this.label,
    required this.isActive,
    this.routeKey,
    this.onTap,
  });

  final String label;
  final bool isActive;
  final String? routeKey;
  final VoidCallback? onTap;

  @override
  State<_SidebarLink> createState() => _SidebarLinkState();
}

class _SidebarLinkState extends State<_SidebarLink> {
  final ValueNotifier<bool> _isHovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isHovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveUrl =
        widget.routeKey != null ? AppRouter.pathFor(widget.routeKey!) : '';

    return SelectionContainer.disabled(
      child: NativeLinkWrapper(
        url: effectiveUrl,
        target: LinkTarget.self,
        onTap: widget.onTap,
        hoverNotifier: _isHovered,
        child: HoverTile(
          isSelected: widget.isActive,
          onTap: widget.onTap,
          hoverNotifier: _isHovered,
          cursor: SystemMouseCursors.click,
          padding: AppInsets.v3,
          builder: (context, isHovered, isSelected) {
            final Color textColor;
            final FontWeight fontWeight;

            if (isSelected) {
              textColor = AppColors.textPrimary;
              fontWeight = FontWeight.w600;
            } else if (isHovered) {
              textColor = AppColors.textPrimary;
              fontWeight = FontWeight.w500;
            } else {
              textColor = AppColors.textTertiary;
              fontWeight = FontWeight.w400;
            }

            return Text(
              widget.label,
              style: AppTypography.sidebarLink.copyWith(
                fontFamily: AppTypography.fontInter,
                fontFamilyFallback: AppTypography.fontInterFallback,
                fontSize: 13.0,
                letterSpacing: -0.1,
                color: textColor,
                fontWeight: fontWeight,
              ),
            );
          },
          child: const SizedBox.shrink(),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.isActive,
    required this.routeKey,
    this.onTap,
  });

  final String label;
  final bool isActive;
  final String routeKey;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SelectionContainer.disabled(
      child: NativeLinkWrapper(
        url: AppRouter.pathFor(routeKey),
        target: LinkTarget.self,
        onTap: onTap,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Padding(
            padding: AppInsets.h4v4,
            child: Text(
              label,
              style: isActive ? AppTypography.navLinkActive : AppTypography.navLink,
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarFooterMeta extends StatefulWidget {
  const _SidebarFooterMeta({
    required this.version,
    required this.homepageUrl,
    required this.repositoryUrl,
  });

  final String version;
  final String homepageUrl;
  final String repositoryUrl;

  @override
  State<_SidebarFooterMeta> createState() => _SidebarFooterMetaState();
}

class _SidebarFooterMetaState extends State<_SidebarFooterMeta> {
  final ValueNotifier<bool> _versionHovered = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _githubHovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _versionHovered.dispose();
    _githubHovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppInsets.v4,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NativeLinkWrapper(
            url: widget.homepageUrl,
            target: LinkTarget.blank,
            hoverNotifier: _versionHovered,
            onTap: () {
              ClipboardHelper.copy(
                context,
                widget.homepageUrl,
                successMessage: AppStrings.msgPubDevPkgCopied,
              );
            },
            child: ValueListenableBuilder<bool>(
              valueListenable: _versionHovered,
              builder: (context, hovered, _) {
                final color = hovered ? AppColors.black40 : AppColors.black25;
                return Text(
                  'v${widget.version}',
                  style: AppTypography.sidebarFooterVersion.copyWith(
                    color: color,
                    decorationColor: color,
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: AppInsets.h4,
            child: Text('·', style: AppTypography.sidebarFooterDot),
          ),
          NativeLinkWrapper(
            url: widget.repositoryUrl,
            target: LinkTarget.blank,
            tooltip: AppStrings.navGitHub,
            hoverNotifier: _githubHovered,
            onTap: () {
              ClipboardHelper.copy(
                context,
                widget.repositoryUrl,
                successMessage: AppStrings.msgGithubCopied,
              );
            },
            child: ValueListenableBuilder<bool>(
              valueListenable: _githubHovered,
              builder: (context, hovered, _) {
                return AppIcons.github(
                  size: AppDimensions.d12,
                  color: hovered ? AppColors.black40 : AppColors.black20,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

typedef AppNavbar = NavbarSection;
