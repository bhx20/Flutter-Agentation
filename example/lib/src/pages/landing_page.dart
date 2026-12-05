import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../components/desktop_scrollbar.dart';
import '../components/footer.dart';
import '../components/navbar.dart';
import '../components/smooth_scroll.dart';
import '../routes/app_router.dart';
import '../services/pub_dev_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_insets.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import '../utils/web_loader_controller.dart';
import 'changelog_page.dart';
import 'code_mapping_page.dart';
import 'faq_page.dart';
import 'features_page.dart';
import 'installation_page.dart';
import 'interactive_preview_page.dart';
import 'mcp_webhooks_page.dart';
import 'output_page.dart';
import 'overview_page.dart';
import 'toolbar_platforms_page.dart';
import 'webhooks_page.dart';
import 'workflow_page.dart';

/// Responsive multi-route page shell for Flutter Agentation.
/// Serves as the single parent screen hosting the persistent sidebar/navbar,
/// scrollbar, child route page, and global footer.
class LandingPage extends StatefulWidget {
  const LandingPage({super.key, this.route = AppRouter.overview});

  final String route;

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> with WidgetsBindingObserver {
  static bool _initialLoaderDismissed = false;

  late final ValueNotifier<String> _activeRouteNotifier =
      ValueNotifier<String>(AppRouter.normalizeRoute(widget.route));

  final ValueNotifier<bool> _isMobileMenuOpenNotifier =
      ValueNotifier<bool>(false);

  final ValueNotifier<String> _activeFeatureSectionNotifier =
      ValueNotifier<String>(kFeatureSections.first.id);

  late final Map<String, GlobalKey> _featureSectionKeys = {
    for (final sec in kFeatureSections) sec.id: GlobalKey(),
  };

  final ScrollController _scrollController = SmoothScrollController(
    damping: 4.2,
    speedMultiplier: 1.35,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scrollController.addListener(_syncFeatureSectionOnScroll);
    // Fetch live real-time package metrics from pub.dev APIs
    PubDevService.instance.fetchPackageData();

    if (!_initialLoaderDismissed) {
      _initialLoaderDismissed = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Guarantee LandingPage has completely laid out, painted, and presented
        // pixels to the display buffer before initiating loader fade-out.
        WidgetsBinding.instance.endOfFrame.then((_) {
          dismissWebLoader();
        });
      });
    }
  }

  @override
  void didUpdateWidget(covariant LandingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.route != oldWidget.route) {
      final normalized = AppRouter.normalizeRoute(widget.route);
      if (normalized != _activeRouteNotifier.value) {
        _activeRouteNotifier.value = normalized;
      }
    }
  }

  @override
  Future<bool> didPushRouteInformation(RouteInformation routeInformation) async {
    final location = routeInformation.uri.path;
    final normalized = AppRouter.normalizeRoute(location);
    if (normalized != _activeRouteNotifier.value) {
      _activeRouteNotifier.value = normalized;
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0);
      }
      return true;
    }
    return false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.removeListener(_syncFeatureSectionOnScroll);
    _scrollController.dispose();
    _activeRouteNotifier.dispose();
    _activeFeatureSectionNotifier.dispose();
    _isMobileMenuOpenNotifier.dispose();
    super.dispose();
  }

  void _syncFeatureSectionOnScroll() {
    if (_activeRouteNotifier.value != AppRouter.features) return;
    final positions = _scrollController.positions;
    if (positions.length == 1 &&
        positions.single.hasContentDimensions &&
        positions.single.pixels >= positions.single.maxScrollExtent - 24.0) {
      final lastId = kFeatureSections.last.id;
      if (_activeFeatureSectionNotifier.value != lastId) {
        _activeFeatureSectionNotifier.value = lastId;
      }
      return;
    }

    String activeId = kFeatureSections.first.id;
    for (final sec in kFeatureSections) {
      final ctx = _featureSectionKeys[sec.id]?.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top <= 160.0) {
        activeId = sec.id;
      } else {
        break;
      }
    }
    if (_activeFeatureSectionNotifier.value != activeId) {
      _activeFeatureSectionNotifier.value = activeId;
    }
  }

  void _scrollToFeatureSection(BuildContext context, String sectionId) {
    _activeFeatureSectionNotifier.value = sectionId;
    if (_activeRouteNotifier.value != AppRouter.features) {
      _activeRouteNotifier.value = AppRouter.features;
      AppRouter.updateUrl(AppRouter.features);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final targetCtx = _featureSectionKeys[sectionId]?.currentContext;
      if (targetCtx != null) {
        Scrollable.ensureVisible(
          targetCtx,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
          alignment: 0.05,
        );
      }
    });
  }

  void _forwardPointerScroll(PointerSignalEvent pointerSignal) {
    if (pointerSignal is PointerScrollEvent) {
      final positions = _scrollController.positions;
      if (positions.length == 1 && positions.single.hasContentDimensions) {
        positions.single.pointerScroll(pointerSignal.scrollDelta.dy);
      }
    }
  }

  void _navigateToRoute(BuildContext context, String targetRoute) {
    final normalized = AppRouter.normalizeRoute(targetRoute);
    final positions = _scrollController.positions;
    if (normalized == _activeRouteNotifier.value) {
      if (positions.length == 1 && positions.single.hasContentDimensions) {
        positions.single.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
      return;
    }

    _activeRouteNotifier.value = normalized;

    if (positions.length == 1 && positions.single.hasContentDimensions) {
      positions.single.jumpTo(0);
    }

    AppRouter.updateUrl(normalized);
  }

  /// Resolves the child page widget corresponding to the active route.
  Widget _buildChildPage(BuildContext context, String activeRoute, double verticalSpacing) {
    switch (activeRoute) {
      case AppRouter.installation:
        return const InstallationPage();
      case AppRouter.features:
        return FeaturesPage(sectionKeys: _featureSectionKeys);
      case AppRouter.output:
        return const OutputPage();
      case AppRouter.mcp:
        return const McpWebhooksPage();
      case AppRouter.webhooks:
        return const WebhooksPage();
      case AppRouter.platforms:
        return const ToolbarPlatformsPage();
      case AppRouter.changelog:
        return const ChangelogPage();
      case AppRouter.faq:
        return const FaqPage();
      case AppRouter.preview:
        return const InteractivePreviewPage();
      case AppRouter.workflow:
        return const WorkflowPage();
      case AppRouter.codeMapping:
        return const CodeMappingPage();
      case AppRouter.overview:
      default:
        return OverviewPage(
          verticalSpacing: verticalSpacing,
          onNavigate: (r) => _navigateToRoute(context, r),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _activeRouteNotifier,
      builder: (context, activeRoute, _) {
        return Scaffold(
          backgroundColor: AppColors.cardBackground,
          drawer: null,
          body: SafeArea(
            child: DefaultSelectionStyle(
              selectionColor: AppColors.textSelection,
              cursorColor: AppColors.textPrimary,
              child: SelectionArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final screenWidth = constraints.maxWidth;
                    final isDesktop = screenWidth >= Breakpoints.tabletMax;
                    final isMobileView = screenWidth < Breakpoints.mobileMax;
                    final verticalSectionSpacing = isMobileView ? 32.0 : 40.0;
                    final childPage = _buildChildPage(context, activeRoute, verticalSectionSpacing);

                    if (isDesktop) {
                      const double sidebarWidth = 185.0;
                      const double contentWidth = 590.0;
                      const double gap = 44.0;
                      final double idealLeftMargin =
                          (screenWidth - (sidebarWidth + gap + contentWidth)) / 2;
                      final double leftMargin = idealLeftMargin > 24.0
                          ? idealLeftMargin
                          : 24.0;

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Listener(
                            behavior: HitTestBehavior.opaque,
                            onPointerSignal: _forwardPointerScroll,
                            child: Container(
                              color: AppColors.transparent,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  GestureDetector(
                                     behavior: HitTestBehavior.opaque,
                                     onVerticalDragUpdate: (details) {
                                       final positions = _scrollController.positions;
                                       if (positions.length == 1 && positions.single.hasContentDimensions) {
                                         final pos = positions.single;
                                         pos.jumpTo(
                                           (pos.pixels - details.delta.dy).clamp(
                                             pos.minScrollExtent,
                                             pos.maxScrollExtent,
                                           ),
                                         );
                                       }
                                     },
                                     child: SizedBox(width: leftMargin),
                                   ),
                                  SizedBox(
                                    width: sidebarWidth,
                                    child: ValueListenableBuilder<String>(
                                      valueListenable:
                                          _activeFeatureSectionNotifier,
                                      builder: (context, activeFeatureSec, _) {
                                        return NavbarSection(
                                          isVertical: true,
                                          onNavigate: (r) =>
                                              _navigateToRoute(context, r),
                                          activeSection: activeRoute,
                                          activeFeatureSection:
                                              activeFeatureSec,
                                          onSelectFeatureSection: (secId) =>
                                              _scrollToFeatureSection(
                                                  context, secId),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: gap),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: DesktopScrollbar(
                              key: const ValueKey('desktop_scrollbar_main'),
                              controller: _scrollController,
                              child: SingleChildScrollView(
                                key: const PageStorageKey('main_content_scroll'),
                                controller: _scrollController,
                                physics: const ClampingScrollPhysics(),
                                clipBehavior: Clip.none,
                                padding: AppInsets.modalScroll,
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: contentWidth,
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        childPage,
                                        SizedBox(height: verticalSectionSpacing),
                                        const FooterSection(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }

                    return ValueListenableBuilder<bool>(
                      valueListenable: _isMobileMenuOpenNotifier,
                      builder: (context, isMenuOpen, _) {
                        return Column(
                          children: [
                            Listener(
                              behavior: HitTestBehavior.opaque,
                              onPointerSignal: _forwardPointerScroll,
                              child: NavbarSection(
                                isVertical: false,
                                onNavigate: (r) {
                                  _isMobileMenuOpenNotifier.value = false;
                                  _navigateToRoute(context, r);
                                },
                                activeSection: activeRoute,
                                isMobileMenuOpen: isMenuOpen,
                                onToggleMobileMenu: () {
                                  _isMobileMenuOpenNotifier.value = !isMenuOpen;
                                },
                              ),
                            ),
                            Expanded(
                              child: DesktopScrollbar(
                                key: const ValueKey('desktop_scrollbar_main'),
                                controller: _scrollController,
                                enabled: !isMobileView,
                                child: ScrollConfiguration(
                                  behavior: ScrollConfiguration.of(context).copyWith(
                                    scrollbars: !isMobileView,
                                  ),
                                  child: SingleChildScrollView(
                                    key: const PageStorageKey('main_content_scroll'),
                                    controller: _scrollController,
                                    physics: const ClampingScrollPhysics(),
                                    clipBehavior: Clip.hardEdge,
                                    padding: isMobileView
                                        ? AppInsets.pagePaddingMobile
                                        : AppInsets.pagePaddingDesktop,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        if (isMobileView)
                                          AnimatedSize(
                                            duration: const Duration(milliseconds: 300),
                                            curve: Curves.easeInOutCubic,
                                            alignment: Alignment.topCenter,
                                            clipBehavior: Clip.antiAlias,
                                            child: isMenuOpen
                                                ? Padding(
                                                    padding: const EdgeInsets.only(bottom: 20.0),
                                                    child: _MobileMenuView(
                                                      activeRoute: activeRoute,
                                                      onNavigate: (r) {
                                                        _isMobileMenuOpenNotifier.value = false;
                                                        _navigateToRoute(context, r);
                                                      },
                                                    ),
                                                  )
                                                : const SizedBox.shrink(),
                                          ),
                                        childPage,
                                        SizedBox(height: verticalSectionSpacing),
                                        const FooterSection(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}


class _MobileMenuView extends StatelessWidget {
  const _MobileMenuView({
    required this.activeRoute,
    required this.onNavigate,
  });

  final String activeRoute;
  final ValueChanged<String> onNavigate;

  static const List<_MobileMenuSpec> _items = [
    _MobileMenuSpec(label: 'Overview', routeKey: AppRouter.overview),
    _MobileMenuSpec(label: 'Install', routeKey: AppRouter.installation),
    _MobileMenuSpec(label: 'Features', routeKey: AppRouter.platforms),
    _MobileMenuSpec(label: 'Output', routeKey: AppRouter.codeMapping),
    _MobileMenuSpec(label: 'Schema', routeKey: AppRouter.codeMapping),
    _MobileMenuSpec(label: 'MCP', routeKey: AppRouter.mcp),
    _MobileMenuSpec(label: 'API', routeKey: AppRouter.mcp),
    _MobileMenuSpec(label: 'Webhooks', routeKey: AppRouter.webhooks),
    _MobileMenuSpec(label: 'Changelog', routeKey: AppRouter.changelog),
    _MobileMenuSpec(label: 'Blog', routeKey: AppRouter.overview),
    _MobileMenuSpec(label: 'FAQ', routeKey: AppRouter.faq),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: _items.map((spec) {
        final isCurrent = activeRoute == spec.routeKey;
        return Padding(
          padding: const EdgeInsets.only(bottom: 2.0),
          child: InkWell(
            onTap: () => onNavigate(spec.routeKey),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 14.0,
                vertical: 10.0,
              ),
              decoration: BoxDecoration(
                color: isCurrent
                    ? const Color(0xFFF3F4F6)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                spec.label,
                style: TextStyle(
                  fontFamily: AppTypography.fontSans,
                  fontSize: 14.0,
                  fontWeight:
                      isCurrent ? FontWeight.w600 : FontWeight.w500,
                  color: isCurrent
                      ? const Color(0xFF111827)
                      : const Color(0xFF4B5563),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _MobileMenuSpec {
  const _MobileMenuSpec({required this.label, required this.routeKey});
  final String label;
  final String routeKey;
}
