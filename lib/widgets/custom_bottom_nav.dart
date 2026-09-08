import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const double barHeight = 70;
  static const double centerGap = 92;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final sideWidth = (MediaQuery.sizeOf(context).width - centerGap) / 2;

    return SizedBox(
      height: barHeight + bottomInset,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          BottomAppBar(
            color: AppColors.primaryDark,
            elevation: 8,
            shape: const CircularNotchedRectangle(),
            notchMargin: 8,
            child: SizedBox(
              height: barHeight,
              child: const SizedBox.expand(),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            width: sideWidth,
            height: barHeight,
            child: _sideControl(
              index: 1,
              activeIcon: Icons.favorite,
              inactiveIcon: Icons.favorite_border,
              label: 'علاقه‌مندی‌ها',
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            width: sideWidth,
            height: barHeight,
            child: _sideControl(
              index: 2,
              activeIcon: Icons.bookmark,
              inactiveIcon: Icons.bookmark_border,
              label: 'نشان‌شده‌ها',
            ),
          ),
        ],
      ),
    );
  }

  Widget _sideControl({
    required int index,
    required IconData activeIcon,
    required IconData inactiveIcon,
    required String label,
  }) {
    final selected = selectedIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => onTap(index),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Transform.translate(
            offset: const Offset(0, -14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: selected ? AppColors.bgCream : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 13),
            child: Column(
              children: [
                Icon(
                  selected ? activeIcon : inactiveIcon,
                  size: 27,
                  color: selected ? AppColors.goldDark : Colors.white70,
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: selected ? AppColors.goldAccent : Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
