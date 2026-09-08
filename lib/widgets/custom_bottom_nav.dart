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
              child: Row(
                textDirection: TextDirection.ltr,
                children: [
                  Expanded(
                    child: _item(index: 1, label: 'علاقه‌مندی‌ها'),
                  ),
                  const SizedBox(width: centerGap),
                  Expanded(
                    child: _item(index: 2, label: 'نشان‌شده‌ها'),
                  ),
                ],
              ),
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _item({required int index, required String label}) {
    final selected = selectedIndex == index;
    return InkWell(
      onTap: () => onTap(index),
      child: SizedBox(
        height: barHeight,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Text(
              label,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: selected ? AppColors.goldAccent : Colors.white70,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sideControl({
    required int index,
    required IconData activeIcon,
    required IconData inactiveIcon,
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
            child: Icon(
              selected ? activeIcon : inactiveIcon,
              size: 27,
              color: selected ? AppColors.goldDark : Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
