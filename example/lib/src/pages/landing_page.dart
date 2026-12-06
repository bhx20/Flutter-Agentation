import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../components/desktop_scrollbar.dart';
import '../components/footer.dart';
import '../components/navbar.dart';
import '../components/smooth_scroll.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../services/pub_dev_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../utils/breakpoints.dart';
import '../utils/web_loader_controller.dart';
import 'api_page.dart';
import 'changelog_page.dart';
import 'code_mapping_page.dart';
import 'faq_page.dart';
import 'features_page.dart';
import 'installation_page.dart';
import 'interactive_preview_page.dart';
import 'mcp_webhooks_page.dart';
import 'output_page.dart';
import 'overview_page.dart';
import 'pub_dev_page.dart';
import 'schema_page.dart';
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

  final ValueNotifier<String> _activeSubSectionNotifier =
      ValueNotifier<String>(kFeatureSections.first.id);

  late final Map<String, Map<String, GlobalKey>> _sectionKeysByRoute = {
    AppRouter.features: {for (final sec in kFeatureSections) sec.id: GlobalKey()},
    AppRouter.schema: {for (final sec in kSchemaSections) sec.id: GlobalKey()},
    AppRouter.mcp: {for (final sec in kMcpSections) sec.id: GlobalKey()},
    AppRouter.api: {for (final sec in kApiSections) sec.id: GlobalKey()},
  };

  List<DocSubSection> _sectionsForRoute(String route) {
    switch (route) {
      case AppRouter.features:
        return kFeatureSections;
      case AppRouter.schema:
        return kSchemaSections;
      case AppRouter.mcp:
        return kMcpSections;
      case AppRouter.api:
        return kApiSections;
      default:
        return const [];
    }
  }

  bool _isProgrammaticScroll = false;
  String? _lockedClickSectionId;
  int _scrollToken = 0;

  final ScrollController _scrollController = SmoothScrollController(
    damping: 4.2,
    speedMultiplier: 1.35,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scrollController.addListener(_syncSubSectionOnScroll);
    final initialSections = _sectionsForRoute(_activeRouteNotifier.value);
    if (initialSections.isNotEmpty) {
      _activeSubSectionNotifier.value = initialSections.first.id;
    }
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
    _scrollController.removeListener(_syncSubSectionOnScroll);
    _scrollController.dispose();
    _activeRouteNotifier.dispose();
    _activeSubSectionNotifier.dispose();
    _isMobileMenuOpenNotifier.dispose();
    super.dispose();
  }

  void _syncSubSectionOnScroll() {
    final route = _activeRouteNotifier.value;
    final sections = _sectionsForRoute(route);
    if (sections.isEmpty) return;
    if (_isProgrammaticScroll || _lockedClickSectionId != null) return;

    final positions = _scrollController.positions;
    if (positions.length != 1 || !positions.single.hasContentDimensions) return;
    final pos = positions.single;
    final keys = _sectionKeysByRoute[route];
    if (keys == null) return;

    if (pos.pixels <= 16.0) {
      final firstId = sections.first.id;
      if (_activeSubSectionNotifier.value != firstId) {
        _activeSubSectionNotifier.value = firstId;
      }
      return;
    }

    if (pos.pixels >= pos.maxScrollExtent - 8.0 && pos.maxScrollExtent > 0.0) {
      final lastId = sections.last.id;
      if (_activeSubSectionNotifier.value != lastId) {
        _activeSubSectionNotifier.value = lastId;
      }
      return;
    }

    final threshold = math.min(280.0, math.max(160.0, pos.viewportDimension * 0.34));
    String activeId = sections.first.id;
    for (final sec in sections) {
      final ctx = keys[sec.id]?.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top <= threshold) {
        activeId = sec.id;
      } else {
        break;
      }
    }
    if (_activeSubSectionNotifier.value != activeId) {
      _activeSubSectionNotifier.value = activeId;
    }
  }

  void _scrollToSubSection(BuildContext context, String routeKey, String sectionId) {
    final token = ++_scrollToken;
    _isProgrammaticScroll = true;
    _lockedClickSectionId = sectionId;
    _activeSubSectionNotifier.value = sectionId;

    if (_activeRouteNotifier.value != routeKey) {
      _activeRouteNotifier.value = routeKey;
      final positions = _scrollController.positions;
      if (positions.length == 1 && positions.single.hasContentDimensions) {
        positions.single.jumpTo(0);
      }
      AppRouter.updateUrl(routeKey);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || token != _scrollToken) return;
      final targetCtx = _sectionKeysByRoute[routeKey]?[sectionId]?.currentContext;
      final ro = targetCtx?.findRenderObject();
      final positions = _scrollController.positions;
      if (ro != null && positions.length == 1 && positions.single.hasContentDimensions) {
        final pos = positions.single;
        final viewport = RenderAbstractViewport.maybeOf(ro);
        if (viewport != null) {
          final revealed = viewport.getOffsetToReveal(ro, 0.0).offset;
          final targetOffset = (revealed - 28.0).clamp(
            pos.minScrollExtent,
            pos.maxScrollExtent,
          );
          pos
              .animateTo(
                targetOffset,
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
              )
              .whenComplete(() {
            if (mounted && token == _scrollToken) {
              _isProgrammaticScroll = false;
            }
          });
          return;
        }
      }
      if (targetCtx != null) {
        Scrollable.ensureVisible(
          targetCtx,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
          alignment: 0.05,
        ).whenComplete(() {
          if (mounted && token == _scrollToken) {
            _isProgrammaticScroll = false;
          }
        });
      } else {
        _isProgrammaticScroll = false;
      }
    });
  }

  void _forwardPointerScroll(PointerSignalEvent pointerSignal) {
    if (pointerSignal is PointerScrollEvent) {
      if (_lockedClickSectionId != null && !_isProgrammaticScroll) {
        _lockedClickSectionId = null;
      }
      final positions = _scrollController.positions;
      if (positions.length == 1 && positions.single.hasContentDimensions) {
        positions.single.pointerScroll(pointerSignal.scrollDelta.dy);
      }
    }
  }

  void _navigateToRoute(BuildContext context, String targetRoute) {
    final normalized = AppRouter.normalizeRoute(targetRoute);
    _lockedClickSectionId = null;
    _isProgrammaticScroll = false;
    final positions = _scrollController.positions;
    if (normalized == _activeRouteNotifier.value) {
      final sections = _sectionsForRoute(normalized);
      if (sections.isNotEmpty) {
        _activeSubSectionNotifier.value = sections.first.id;
      }
      if (positions.length == 1 && positions.single.hasContentDimensions) {
        positions.single.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
      return;
    }

    final targetSections = _sectionsForRoute(normalized);
    if (targetSections.isNotEmpty) {
      _activeSubSectionNotifier.value = targetSections.first.id;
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
        return FeaturesPage(
          sectionKeys: _sectionKeysByRoute[AppRouter.features]!,
          onNavigate: (r) => _navigateToRoute(context, r),
        );
      case AppRouter.output:
        return OutputPage(
          onNavigateSection: (routeKey, sectionId) =>
              _scrollToSubSection(context, routeKey, sectionId),
        );
      case AppRouter.schema:
        return SchemaPage(
          sectionKeys: _sectionKeysByRoute[AppRouter.schema]!,
          onNavigate: (r) => _navigateToRoute(context, r),
        );
      case AppRouter.mcp:
        return McpWebhooksPage(
          sectionKeys: _sectionKeysByRoute[AppRouter.mcp]!,
        );
      case AppRouter.api:
        return ApiPage(
          sectionKeys: _sectionKeysByRoute[AppRouter.api]!,
        );
      case AppRouter.webhooks:
        return const WebhooksPage();
      case AppRouter.changelog:
        return const ChangelogPage();
      case AppRouter.faq:
        return FaqPage(
          onNavigate: (r) => _navigateToRoute(context, r),
        );
      case AppRouter.pubDev:
        return const PubDevPage();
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
                    final verticalSectionSpacing = isMobileView ? 32.0 : 48.0;
                    final childPage = _buildChildPage(context, activeRoute, verticalSectionSpacing);

                    if (isDesktop) {
                      const double sidebarWidth = 188.0;
                      const double contentWidth = 590.0;
                      const double gap = 48.0;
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
                                      valueListenable: _activeSubSectionNotifier,
                                      builder: (context, activeSubSec, _) {
                                        return NavbarSection(
                                          isVertical: true,
                                          onNavigate: (r) =>
                                              _navigateToRoute(context, r),
                                          activeSection: activeRoute,
                                          activeSubSection: activeSubSec,
                                          onSelectSubSection: (secId) =>
                                              _scrollToSubSection(
                                                context,
                                                activeRoute,
                                                secId,
                                              ),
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
                            child: Listener(
                              behavior: HitTestBehavior.translucent,
                              onPointerSignal: (event) {
                                if (event is PointerScrollEvent &&
                                    _lockedClickSectionId != null &&
                                    !_isProgrammaticScroll) {
                                  _lockedClickSectionId = null;
                                }
                              },
                              onPointerDown: (_) {
                                if (_lockedClickSectionId != null &&
                                    !_isProgrammaticScroll) {
                                  _lockedClickSectionId = null;
                                }
                              },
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
                                  final opening = !isMenuOpen;
                                  _isMobileMenuOpenNotifier.value = opening;
                                  if (opening) {
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      if (!mounted) return;
                                      final positions = _scrollController.positions;
                                      if (positions.length == 1 &&
                                          positions.single.hasContentDimensions &&
                                          positions.single.pixels > 0.0) {
                                        positions.single.animateTo(
                                          0.0,
                                          duration: const Duration(milliseconds: 260),
                                          curve: Curves.easeOutCubic,
                                        );
                                      }
                                    });
                                  }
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
                                    child: Align(
                                      alignment: Alignment.topCenter,
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                          maxWidth: isMobileView ? double.infinity : 680.0,
                                        ),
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
                                                        padding: AppInsets.b20,
                                                        child: ValueListenableBuilder<String>(
                                                          valueListenable: _activeSubSectionNotifier,
                                                          builder: (context, activeSubSec, _) {
                                                            return _MobileMenuView(
                                                              activeRoute: activeRoute,
                                                              activeSubSection: activeSubSec,
                                                              subSections: _sectionsForRoute(activeRoute),
                                                              onNavigate: (r) {
                                                                _isMobileMenuOpenNotifier.value = false;
                                                                _navigateToRoute(context, r);
                                                              },
                                                              onSelectSubSection: (secId) {
                                                                _isMobileMenuOpenNotifier.value = false;
                                                                _scrollToSubSection(
                                                                  context,
                                                                  activeRoute,
                                                                  secId,
                                                                );
                                                              },
                                                            );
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
    required this.activeSubSection,
    required this.subSections,
    required this.onNavigate,
    required this.onSelectSubSection,
  });

  final String activeRoute;
  final String activeSubSection;
  final List<DocSubSection> subSections;
  final ValueChanged<String> onNavigate;
  final ValueChanged<String> onSelectSubSection;

  static const List<_MobileMenuSpec> _items = [
    _MobileMenuSpec(label: AppStrings.navOverview, routeKey: AppRouter.overview),
    _MobileMenuSpec(label: AppStrings.navInstallShort, routeKey: AppRouter.installation),
    _MobileMenuSpec(label: AppStrings.navFeatures, routeKey: AppRouter.features),
    _MobileMenuSpec(label: AppStrings.navOutput, routeKey: AppRouter.output),
    _MobileMenuSpec(label: AppStrings.navSchema, routeKey: AppRouter.schema),
    _MobileMenuSpec(label: AppStrings.navMcp, routeKey: AppRouter.mcp),
    _MobileMenuSpec(label: AppStrings.navApi, routeKey: AppRouter.api),
    _MobileMenuSpec(label: AppStrings.navWebhooks, routeKey: AppRouter.webhooks),
    _MobileMenuSpec(label: AppStrings.navChangelog, routeKey: AppRouter.changelog),
    _MobileMenuSpec(label: AppStrings.navFaq, routeKey: AppRouter.faq),
    _MobileMenuSpec(label: AppStrings.navPubDev, routeKey: AppRouter.pubDev),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: _items.map((spec) {
        final isCurrent = activeRoute == spec.routeKey;
        return Padding(
          padding: AppInsets.b2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () => onNavigate(spec.routeKey),
                borderRadius: AppRadii.rounded8,
                child: Container(
                  width: double.infinity,
                  padding: AppInsets.h14v10,
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? AppColors.demoNeutralBg
                        : AppColors.transparent,
                    borderRadius: AppRadii.rounded8,
                  ),
                  child: Text(
                    spec.label,
                    style: AppTypography.mobileMenuItem.copyWith(
                      fontWeight:
                          isCurrent ? FontWeight.w600 : FontWeight.w500,
                      color: isCurrent
                          ? AppColors.demoGray900
                          : AppColors.demoGray600,
                    ),
                  ),
                ),
              ),
              if (isCurrent && subSections.isNotEmpty)
                Padding(
                  padding: AppInsets.mobileSubNavWrap,
                  child: Wrap(
                    spacing: 6.0,
                    runSpacing: 6.0,
                    children: subSections.map((sec) {
                      final isSubActive = activeSubSection == sec.id;
                      return InkWell(
                        onTap: () => onSelectSubSection(sec.id),
                        borderRadius: AppRadii.rounded6,
                        child: Container(
                          padding: AppInsets.h9v5,
                          decoration: BoxDecoration(
                            color: isSubActive
                                ? AppColors.textPrimary
                                : AppColors.surfaceLight,
                            borderRadius: AppRadii.rounded6,
                            border: Border.all(
                              color: isSubActive
                                  ? AppColors.textPrimary
                                  : AppColors.borderSubtle,
                            ),
                          ),
                          child: Text(
                            sec.title,
                            style: AppTypography.mobileSubNavItem.copyWith(
                              fontWeight: isSubActive
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSubActive
                                  ? AppColors.textWhite
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
            ],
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
