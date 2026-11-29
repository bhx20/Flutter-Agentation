import 'package:flutter/material.dart';
import 'package:example/src/theme/app_dimensions.dart';
import 'package:flutter_agentation/flutter_agentation.dart';

import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_insets.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';
import '../components/app_text.dart';

/// "Try it" interactive demo section + "Animation pause demo" section.
class TryItSection extends StatefulWidget {
  const TryItSection({super.key});

  @override
  State<TryItSection> createState() => _TryItSectionState();
}

class _TryItSectionState extends State<TryItSection> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: AppStrings.tryItInputHint);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── "Try it" Header ──
        Row(
          children: [
            const AppText(
              AppStrings.tryItHeader,
              style: AppTypography.cardTitle,
            ),
            AppDimensions.w16,
            const Expanded(
              child: Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            ),
          ],
        ),
        AppDimensions.h16,

        const Text(
          AppStrings.tryItSubtitle,
          style: AppTypography.bodyMediumLoose,
        ),
        AppDimensions.h20,

        // Demo buttons row
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _DemoButton(
              label: AppStrings.tryItBtnPrimary,
              style: _ButtonStyle.primary,
              onTap: () {
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(
                    content: Text('Primary action clicked! Try annotating this button.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            _DemoButton(
              label: AppStrings.tryItBtnSecondary,
              style: _ButtonStyle.secondary,
              onTap: () {
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(
                    content: Text('Secondary action clicked! Try annotating this button.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            _DemoButton(
              label: AppStrings.tryItBtnModal,
              style: _ButtonStyle.modal,
              onTap: () => _showDemoModal(context),
            ),
            _DemoButton(
              label: AppStrings.tryItBtnShadowModal,
              style: _ButtonStyle.shadowModal,
              onTap: () => _showDemoShadowModal(context),
            ),
          ],
        ),
        AppDimensions.h12,

        // Interactive Demo TextField
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: TextField(
            controller: _textController,
            style: AppTypography.bodyMedium,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              filled: true,
              fillColor: AppColors.cardBackground,
              hintText: AppStrings.tryItInputHint,
              hintStyle: AppTypography.captionMuted,
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadii.rounded6,
                borderSide: const BorderSide(color: AppColors.borderSubtle),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadii.rounded6,
                borderSide: const BorderSide(color: AppColors.accentBlue, width: 1.5),
              ),
            ),
          ),
        ),
        AppDimensions.h12,

        // Example card
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 540),
          padding: AppInsets.all14,
          decoration: BoxDecoration(
            color: AppColors.cardBackgroundAlt,
            borderRadius: AppRadii.rounded8,
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(AppStrings.tryItCardTitle, style: AppTypography.sectionItemTitlePrimary),
              AppDimensions.h6,
              Text.rich(
                TextSpan(
                  style: AppTypography.bodySmallTertiary,
                  children: [
                    const TextSpan(
                        text: AppStrings.tryItCardDesc1),
                    TextSpan(
                      text: AppStrings.tryItCardDescHighlight,
                      style: AppTypography.bodySmallTertiary.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const TextSpan(text: AppStrings.tryItCardDesc2),
                  ],
                ),
              ),
            ],
          ),
        ),

        AppDimensions.h48,

        // ── "Animation pause demo" Header ──
        Row(
          children: [
            const AppText(
              AppStrings.tryItAnimHeader,
              style: AppTypography.cardTitle,
            ),
            AppDimensions.w16,
            const Expanded(
              child: Divider(color: AppColors.borderSubtle, height: AppDimensions.d1),
            ),
          ],
        ),
        AppDimensions.h16,

        // Subtitle with inline pause icon reference (no dark background)
        Text.rich(
          TextSpan(
            style: AppTypography.bodyMediumLoose,
            children: [
              const TextSpan(text: AppStrings.tryItAnimPrefix),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                  child: AgentationIcons.pause(
                    size: 13.0,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const TextSpan(text: AppStrings.tryItAnimToolbar),
              TextSpan(
                text: AppStrings.tryItAnimFreezeHighlight,
                style: AppTypography.bodyMediumLoose.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const TextSpan(text: AppStrings.tryItAnimSuffix),
            ],
          ),
        ),
        AppDimensions.h20,

        // Infinite Linear Loader (automatically pauses/resumes with TickerMode via FreezeOverlay)
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: ClipRRect(
            borderRadius: AppRadii.rounded6,
            child: const LinearProgressIndicator(
              minHeight: 4.0,
              backgroundColor: AppColors.borderSubtle,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentBlue),
              borderRadius: BorderRadius.all(Radius.circular(6.0)),
            ),
          ),
        ),
      ],
    );
  }

  void _showDemoModal(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Modal Annotation Demo'),
        content: const Text(
          'This modal persists within the MaterialApp builder overlay.\n\n'
          'You can activate the Flutter Agentation toolbar and add feedback directly on this dialog!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showDemoShadowModal(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadii.rounded12,
            boxShadow: [
              BoxShadow(
                color: AppColors.accentPurple.withValues(alpha: 0.35),
                blurRadius: 28,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Shadow Modal Demo', style: AppTypography.cardTitle),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Demonstrates deep box-shadows and elevated surfaces for spatial feedback inspection.',
                style: AppTypography.bodyMedium,
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentPurple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Button style enum ──
enum _ButtonStyle { primary, secondary, modal, shadowModal }

class _DemoButton extends StatefulWidget {
  final String label;
  final _ButtonStyle style;
  final VoidCallback onTap;

  const _DemoButton({
    required this.label,
    required this.style,
    required this.onTap,
  });

  @override
  State<_DemoButton> createState() => _DemoButtonState();
}

class _DemoButtonState extends State<_DemoButton> {
  final ValueNotifier<bool> _hovered = ValueNotifier(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _hovered,
      builder: (context, hovered, _) {
        return MouseRegion(
          onEnter: (_) => _hovered.value = true,
          onExit: (_) => _hovered.value = false,
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: widget.onTap,
            child: _buildButton(hovered),
          ),
        );
      },
    );
  }

  Widget _buildButton(bool hovered) {
    switch (widget.style) {
      case _ButtonStyle.primary:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: hovered ? AppColors.accentBlueDark : AppColors.textPrimary,
            borderRadius: AppRadii.rounded6,
          ),
          child: Text(
            widget.label,
            style: AppTypography.button.copyWith(color: AppColors.textWhite),
          ),
        );

      case _ButtonStyle.secondary:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: hovered ? AppColors.borderSubtle : AppColors.cardBackground,
            borderRadius: AppRadii.rounded6,
            border: Border.all(color: AppColors.borderMedium),
          ),
          child: Text(
            widget.label,
            style: AppTypography.button.copyWith(color: AppColors.textPrimary),
          ),
        );

      case _ButtonStyle.modal:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: hovered ? AppColors.accentBlueDark : AppColors.accentBlue,
            borderRadius: AppRadii.rounded6,
          ),
          child: Text(
            widget.label,
            style: AppTypography.button.copyWith(color: AppColors.textWhite),
          ),
        );

      case _ButtonStyle.shadowModal:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: hovered
                ? AppColors.accentPurple.withValues(alpha: 0.85)
                : AppColors.accentPurple,
            borderRadius: AppRadii.rounded6,
            boxShadow: [
              BoxShadow(
                color: AppColors.accentPurple.withValues(alpha: 0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            widget.label,
            style: AppTypography.button.copyWith(color: AppColors.textWhite),
          ),
        );
    }
  }
}

