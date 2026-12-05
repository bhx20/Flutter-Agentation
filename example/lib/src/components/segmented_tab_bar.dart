import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';

/// Shared rounded segmented pill tab bar used across example documentation pages.
class SegmentedTabBar extends StatelessWidget {
  const SegmentedTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3.0),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: AppRadii.roundedFull,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(tabs.length, (idx) {
            return _SegmentedTabItem(
              label: tabs[idx],
              isSelected: idx == selectedIndex,
              onTap: () => onSelected(idx),
            );
          }),
        ),
      ),
    );
  }
}

class _SegmentedTabItem extends StatefulWidget {
  const _SegmentedTabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_SegmentedTabItem> createState() => _SegmentedTabItemState();
}

class _SegmentedTabItemState extends State<_SegmentedTabItem> {
  final ValueNotifier<bool> _hoverNotifier = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hoverNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SelectionContainer.disabled(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => _hoverNotifier.value = true,
        onExit: (_) => _hoverNotifier.value = false,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: ValueListenableBuilder<bool>(
            valueListenable: _hoverNotifier,
            builder: (context, isHovered, _) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 5.0,
                ),
                decoration: BoxDecoration(
                  color: widget.isSelected
                      ? AppColors.cardBackground
                      : Colors.transparent,
                  borderRadius: AppRadii.roundedFull,
                  boxShadow: widget.isSelected
                      ? const [
                          BoxShadow(
                            color: AppColors.shadowSubtle,
                            blurRadius: 2.0,
                            offset: Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: AppTypography.fontInter,
                    fontFamilyFallback: AppTypography.fontInterFallback,
                    fontSize: 12.0,
                    letterSpacing: -0.1,
                    fontWeight:
                        widget.isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: widget.isSelected || isHovered
                        ? AppColors.textPrimary
                        : AppColors.textTertiary,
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
