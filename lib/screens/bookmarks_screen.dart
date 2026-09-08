import 'package:flutter/material.dart';
import '../models/ayah.dart';
import '../models/surah.dart';
import '../services/bookmark_service.dart';
import '../services/quran_service.dart';
import '../theme/app_colors.dart';
import 'surah_detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  final BookmarkService bookmarkService;

  const BookmarksScreen({
    super.key,
    required this.bookmarkService,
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
    return AnimatedBuilder(
      animation: bookmarkService,
      builder: (context, _) {
        return FutureBuilder<List<Surah>>(
          future: QuranService().getSurahs(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'خطا در بارگذاری نشان‌ها: ${snapshot.error}',
                  textDirection: TextDirection.rtl,
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final bookmarked = <_BookmarkedAyah>[];
            for (final bookmark in bookmarkService.bookmarks) {
              final matches = snapshot.data!.where(
                (surah) => surah.number == bookmark.surahNumber,
              );
              if (matches.isEmpty) continue;
              final surah = matches.first;
              final ayahs = surah.ayahs.where(
                (ayah) => ayah.number == bookmark.ayahNumber,
              );
              if (ayahs.isNotEmpty) {
                bookmarked.add(_BookmarkedAyah(surah, ayahs.first));
              }
            }

            if (bookmarked.isEmpty) {
              return const Center(
                child: Text(
                  'هنوز آیه‌ای نشان نشده است',
                  textDirection: TextDirection.rtl,
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: bookmarked.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = bookmarked[index];
                return Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SurahDetailScreen(
                            surah: item.surah,
                            initialAyahIndex:
                                item.surah.ayahs.indexOf(item.ayah),
                            bookmarkService: bookmarkService,
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Expanded(
                                child: Text(
                                  '${item.surah.name} - آیه ${_toPersianNumber(item.ayah.number)}',
                                  textDirection: TextDirection.rtl,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                              IconButton(
                                onPressed: () => bookmarkService.toggle(
                                  item.surah.number,
                                  item.ayah.number,
                                ),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 36,
                                  minHeight: 36,
                                ),
                                icon: const Icon(
                                  Icons.bookmark,
                                  color: AppColors.goldDark,
                                ),
                                tooltip: 'حذف نشان',
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.ayah.textAr,
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.ayah.textFa,
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _BookmarkedAyah {
  final Surah surah;
  final Ayah ayah;

  const _BookmarkedAyah(this.surah, this.ayah);
}
