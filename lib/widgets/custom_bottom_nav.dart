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

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SizedBox(
      height: 72 + bottomInset,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _NavBarPainter()),
          ),
          Positioned.fill(
            child: Row(
              textDirection: TextDirection.ltr,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _sideControl(
                  index: 1,
                  activeIcon: Icons.favorite,
                  inactiveIcon: Icons.favorite_border,
                  label: 'علاقه‌مندی‌ها',
                ),
                const SizedBox(width: 80),
                _sideControl(
                  index: 2,
                  activeIcon: Icons.bookmark,
                  inactiveIcon: Icons.bookmark_border,
                  label: 'نشان‌شده‌ها',
                ),
              ],
            ),
          ),
          Positioned(
            top: -24,
            left: 0,
            right: 0,
            child: Center(child: _centerButton()),
          ),
        ],
      ),
    );
  }

  Widget _centerButton() {
    final selected = selectedIndex == 0;
    return GestureDetector(
      onTap: () => onTap(0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: selected ? AppColors.goldDark : AppColors.primaryDark,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? AppColors.goldAccent : AppColors.primaryLight,
            width: 2.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4D000000),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          selected ? Icons.menu_book : Icons.menu_book_outlined,
          color: selected ? Colors.white : Colors.white70,
          size: 28,
        ),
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
      child: SizedBox(
        width: 100,
        height: 72,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Transform.translate(
              offset: const Offset(0, -10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: selected ? AppColors.bgCream : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                children: [
                  Icon(
                    selected ? activeIcon : inactiveIcon,
                    size: 27,
                    color: selected ? AppColors.goldDark : Colors.white70,
                  ),
                  const SizedBox(height: 10),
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
      ),
    );
  }
}

class _NavBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryDark
      ..style = PaintingStyle.fill;
    const radius = 16.0;
    const notchRadius = 40.0;
    final centerX = size.width / 2;
    final path = Path()
      ..moveTo(0, radius)
      ..quadraticBezierTo(0, 0, radius, 0)
      ..lineTo(centerX - notchRadius - 16, 0)
      ..quadraticBezierTo(
        centerX - notchRadius,
        0,
        centerX - notchRadius + 8,
        notchRadius * 0.6,
      )
      ..quadraticBezierTo(
        centerX,
        notchRadius * 1.1,
        centerX + notchRadius - 8,
        notchRadius * 0.6,
      )
      ..quadraticBezierTo(
        centerX + notchRadius,
        0,
        centerX + notchRadius + 16,
        0,
      )
      ..lineTo(size.width - radius, 0)
      ..quadraticBezierTo(size.width, 0, size.width, radius)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _NavBarPainter oldDelegate) => false;
}
