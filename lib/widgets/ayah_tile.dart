import 'package:flutter/material.dart';
import '../models/ayah.dart';
import '../theme/app_colors.dart';

// یک ویجت ساده برای نمایش هر آیه
class AyahTile extends StatelessWidget {
  final Ayah ayah;
  final VoidCallback? onTap;
  final bool isBookmarked;
  final VoidCallback? onBookmarkToggle;
  final int? surahNumber;

  const AyahTile({
    super.key,
    required this.ayah,
    this.onTap,
    this.isBookmarked = false,
    this.onBookmarkToggle,
    this.surahNumber,
  });

  String _toPersianNumber(int number) {
    const digits = '۰۱۲۳۴۵۶۷۸۹';
    return number
        .toString()
        .split('')
        .map((digit) => digits[int.parse(digit)])
        .join();
  }

  @override
  Widget build(BuildContext context) {
    // استایل‌ها
    final arabicStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 1.6,
        );
    final faStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: Colors.grey[800],
          height: 1.4,
        );

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              textDirection: TextDirection.rtl,
              children: [
                Text(
                  'آیه ${_toPersianNumber(ayah.number)}',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.grey[700]),
                  textDirection: TextDirection.rtl,
                ),
                const Spacer(),
                IconButton(
                  onPressed: onBookmarkToggle,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark
                        : Icons.bookmark_border,
                    color: isBookmarked
                        ? AppColors.goldDark
                        : AppColors.textGrey,
                    size: 22,
                  ),
                  tooltip: isBookmarked
                      ? 'حذف نشان'
                      : 'افزودن به نشان‌ها',
                ),
              ],
            ),
            const SizedBox(height: 6),
            // متن عربی
            Text(
              ayah.textAr,
              style: arabicStyle,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 8),
            // ترجمه فارسی
            Text(
              ayah.textFa,
              style: faStyle,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 6),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
