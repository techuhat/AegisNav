import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  static const _items = <_NavItemData>[
    _NavItemData(icon: Icons.home, label: 'Dashboard'),
    _NavItemData(icon: Icons.notifications, label: 'Alerts'),
    _NavItemData(icon: Icons.bar_chart, label: 'Analytics'),
    _NavItemData(icon: Icons.settings, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final navTheme = theme.bottomNavigationBarTheme;

    return SafeArea(
      minimum: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : MediaQuery.of(context).size.width;
          final itemWidth = (maxWidth - 16) / _items.length;
          final isCompact = itemWidth < 90;
          final iconSize = isCompact ? 18.0 : 20.0;
          final fontSize = isCompact ? 9.5 : 11.0;

          return Material(
            elevation: 0,
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                color: navTheme.backgroundColor ?? theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: (navTheme.selectedItemColor ?? theme.colorScheme.primary)
                        .withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
              child: Row(
                children: List.generate(_items.length, (index) {
                  final item = _items[index];
                  final isSelected = index == selectedIndex;
                  final selectedColor = navTheme.selectedItemColor ?? theme.colorScheme.primary;
                  final unselectedColor =
                      navTheme.unselectedItemColor ?? theme.colorScheme.onSurfaceVariant;

                  return SizedBox(
                    width: itemWidth,
                    child: _NavButton(
                      data: item,
                      isSelected: isSelected,
                      iconSize: iconSize,
                      fontSize: fontSize,
                      selectedColor: selectedColor,
                      unselectedColor: unselectedColor,
                      onTap: () => onItemTapped(index),
                    ),
                  );
                }),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final _NavItemData data;
  final bool isSelected;
  final double iconSize;
  final double fontSize;
  final Color selectedColor;
  final Color unselectedColor;
  final VoidCallback onTap;

  const _NavButton({
    required this.data,
    required this.isSelected,
    required this.iconSize,
    required this.fontSize,
    required this.selectedColor,
    required this.unselectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
  final highlightColor = selectedColor.withValues(alpha: 0.18);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? highlightColor : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: selectedColor.withValues(alpha: 0.14),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                data.icon,
                size: iconSize,
                color: isSelected ? selectedColor : unselectedColor,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  data.label,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? selectedColor : unselectedColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  final IconData icon;
  final String label;

  const _NavItemData({required this.icon, required this.label});
}
