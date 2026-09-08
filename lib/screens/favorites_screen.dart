import 'package:flutter/material.dart';
import '../models/surah.dart';
import '../services/favorite_service.dart';
import '../services/quran_service.dart';
import '../widgets/surah_list_item.dart';
import 'surah_detail_screen.dart';
import '../services/bookmark_service.dart';

class FavoritesScreen extends StatelessWidget {
  final FavoriteService favoriteService;
  final BookmarkService? bookmarkService;

  const FavoritesScreen({
    super.key,
    required this.favoriteService,
    this.bookmarkService,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: favoriteService,
      builder: (context, _) {
        return FutureBuilder<List<Surah>>(
          future: QuranService().getSurahs(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'خطا در بارگذاری محبوب‌ها: ${snapshot.error}',
                  textDirection: TextDirection.rtl,
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final favorites = snapshot.data!
                .where((surah) =>
                    favoriteService.favoriteNumbers.contains(surah.number))
                .toList();

            if (favorites.isEmpty) {
              return const Center(
                child: Text(
                  'هنوز سوره‌ای به علاقه‌مندی‌ها اضافه نشده است',
                  textDirection: TextDirection.rtl,
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final surah = favorites[index];
                return SurahListItem(
                  surah: surah,
                  index: surah.number,
                  isFavorite: true,
                  onFavoriteToggle: () => favoriteService.toggle(surah.number),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => SurahDetailScreen(
                          surah: surah,
                          favoriteService: favoriteService,
                          bookmarkService: bookmarkService,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
