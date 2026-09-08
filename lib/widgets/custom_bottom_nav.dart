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

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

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
                    child: _item(
                      index: 1,
                      icon: Icons.favorite,
                      label: 'علاقه‌مندی‌ها',
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: -14,
                    width: (MediaQuery.sizeOf(context).width - 92) / 2,
                    child: _bubbleFor(index: 1),
                  ),
                  Positioned(
                    right: 0,
                    top: -14,
                    width: (MediaQuery.sizeOf(context).width - 92) / 2,
                    child: _bubbleFor(index: 2),
                  ),
                  Positioned(
                    left: 0,
                    top: 20,
                    width: (MediaQuery.sizeOf(context).width - 92) / 2,
                    child: _selectedIcon(index: 1, icon: Icons.favorite),
                  ),
                  Positioned(
                    right: 0,
                    top: 20,
                    width: (MediaQuery.sizeOf(context).width - 92) / 2,
                    child: _selectedIcon(index: 2, icon: Icons.bookmark),
                  ),
                  const SizedBox(width: 92),
                  Expanded(
                    child: _item(
                      index: 2,
                      icon: Icons.bookmark_border,
                      label: 'نشان‌شده‌ها',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final selected = selectedIndex == index;
    return InkWell(
      onTap: () => onTap(index),
      child: SizedBox(
        height: barHeight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(
              icon,
              size: 27,
              color: selected ? AppColors.goldAccent : Colors.white70,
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
            const SizedBox(height: 7),
          ],
        ),
      ),
    );
  }

  Widget _bubbleFor({required int index}) {
    final selected = selectedIndex == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      alignment: Alignment.topCenter,
      height: 54,
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: selected ? AppColors.bgCream : Colors.transparent,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _selectedIcon({required int index, required IconData icon}) {
    if (selectedIndex != index) {
      return const SizedBox.shrink();
    }
    return Center(
      child: Icon(icon, size: 27, color: AppColors.goldDark),
    );
  }
}
