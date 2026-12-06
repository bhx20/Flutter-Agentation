import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';

import '../components/app_icons.dart';
import '../components/app_text.dart';
import '../components/inline_doc_link.dart';
import '../components/native_link_wrapper.dart';
import '../constants/app_strings.dart';
import '../routes/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_insets.dart';
import '../theme/app_typography.dart';

/// "Annotation tips", "Open source", and navigation quick-links section.
/// Layout concept mirrors the Best Practices / Licensing / nav-links pattern.
class TipsAndLinksSection extends StatelessWidget {
  const TipsAndLinksSection({
    super.key,
    required this.onNavigate,
  });

  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Annotation Tips ──
        _SectionBlock(
          title: AppStrings.tipsHeader,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _BulletItem(
                label: AppStrings.tipsBullet1Label,
                body: AppStrings.tipsBullet1Desc,
              ),
              AppDimensions.h8,
              _BulletItem(
                label: AppStrings.tipsBullet2Label,
                body: AppStrings.tipsBullet2Desc,
              ),
              AppDimensions.h8,
              _BulletItem(
                label: AppStrings.tipsBullet3Label,
                body: AppStrings.tipsBullet3Desc,
              ),
              AppDimensions.h8,
              _BulletItem(
                label: AppStrings.tipsBullet4Label,
                body: AppStrings.tipsBullet4Desc,
              ),
              AppDimensions.h8,
              _BulletItem(
                label: AppStrings.tipsBullet5Label,
                body: AppStrings.tipsBullet5Desc,
              ),
            ],
          ),
        ),

        AppDimensions.h32,

        // ── Open Source ──
        _SectionBlock(
          title: AppStrings.openSourceHeader,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  style: AppTypography.bodyMediumLoose,
                  children: [
                    const TextSpan(text: AppStrings.openSourceDesc1),
                    TextSpan(
                      text: AppStrings.openSourceHighlight,
                      style: AppTypography.bodyMediumLoose.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const TextSpan(
                        text: AppStrings.openSourceDesc2),
                    const WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: InlineDocLink(
                        label: AppStrings.openSourceContribute,
                        url: AppStrings.githubRepoUrl,
                        baseStyle: AppTypography.bodyMediumLoose,
                        target: LinkTarget.blank,
                      ),
                    ),
                    const TextSpan(
                        text: AppStrings.openSourceDesc3),
                  ],
                ),
              ),
            ],
          ),
        ),

        AppDimensions.h32,
        const Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
        AppDimensions.h24,

        // ── Navigation Quick Links ──
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _NavLink(
              label: AppStrings.quickLinkMcp,
              url: AppRouter.pathFor(AppRouter.mcp),
              onTap: () => onNavigate(AppRouter.mcp),
            ),
            AppDimensions.h12,
            _NavLink(
              label: AppStrings.tipsExploreFeaturesLink,
              url: AppRouter.pathFor(AppRouter.features),
              onTap: () => onNavigate(AppRouter.features),
            ),
            AppDimensions.h12,
            _NavLink(
              label: AppStrings.quickLinkInstall,
              url: AppRouter.pathFor(AppRouter.installation),
              onTap: () => onNavigate(AppRouter.installation),
            ),
          ],
        ),
      ],
    );
  }
}

/// Section with a header + trailing divider + content below.
class _SectionBlock extends StatelessWidget {
  const _SectionBlock({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText(
              title,
              style: AppTypography.cardTitle,
            ),
            AppDimensions.w16,
            const Expanded(
              child: Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            ),
          ],
        ),
        AppDimensions.h16,
        child,
      ],
    );
  }
}

/// A bullet-point item with bold label and body text.
class _BulletItem extends StatelessWidget {
  const _BulletItem({
    required this.label,
    required this.body,
  });

  final String label;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // bullet dot
        Container(
          margin: AppInsets.t7r10,
          width: 5,
          height: 5,
          decoration: const BoxDecoration(
            color: AppColors.textMuted,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: AppTypography.bodyMedium,
              children: [
                TextSpan(
                  text: '$label ',
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextSpan(
                  text: body,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// A nav link with arrow (→) suffix that wraps with [NativeLinkWrapper]
/// for native browser link previews, context menu, and smooth client-side navigation.
class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.url,
    required this.onTap,
  });

  final String label;
  final String url;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  final ValueNotifier<bool> _hovered = ValueNotifier(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NativeLinkWrapper(
      url: widget.url,
      target: LinkTarget.self,
      hoverNotifier: _hovered,
      onTap: widget.onTap,
      child: ValueListenableBuilder<bool>(
        valueListenable: _hovered,
        builder: (context, hovered, _) {
          return Padding(
            padding: AppInsets.v2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                    style: AppTypography.codeMedium.copyWith(
                      color: hovered
                          ? AppColors.primaryButtonHover
                          : AppColors.accentBlue,
                      fontWeight: FontWeight.w500,
                    ),
                    child: Text(
                      widget.label,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                AppDimensions.w8,
                AnimatedSlide(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                  offset: hovered ? const Offset(0.35, 0) : Offset.zero,
                  child: AppIcons.arrowRight(
                    size: AppDimensions.d13,
                    color: hovered
                        ? AppColors.primaryButtonHover
                        : AppColors.accentBlue,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
