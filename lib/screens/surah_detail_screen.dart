import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../models/surah.dart';
import '../widgets/ayah_tile.dart';
import '../theme/app_colors.dart';
import '../services/bookmark_service.dart';
import '../services/favorite_service.dart';
import '../widgets/custom_bottom_nav.dart';
import 'home_screen.dart';

/// صفحه جزئیات سوره — می‌تواند روی آیه مشخصی اسکرول کند
class SurahDetailScreen extends StatefulWidget {
  final Surah surah;
  final int? initialAyahIndex;
  final FavoriteService? favoriteService;
  final BookmarkService? bookmarkService;

  const SurahDetailScreen({
    super.key,
    required this.surah,
    this.initialAyahIndex,
    this.favoriteService,
    this.bookmarkService,
  });

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  final Map<int, GlobalKey> _ayahKeys = {};
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    /// ایجاد کلید برای هر آیه
    for (var i = 0; i < widget.surah.ayahs.length; i++) {
      _ayahKeys[i] = GlobalKey();
    }

    /// بعد از ریندر اولیه، اگر آیتم اولیه خواسته شده است، به آن اسکرول کن
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialAyahIndex != null) {
        _scrollToAyah(widget.initialAyahIndex!);
      }
    });
  }

  Future<void> _scrollToAyah(int index) async {
    final key = _ayahKeys[index];
    if (key == null) return;
    final ctx = key.currentContext;
    if (ctx != null) {
      await Scrollable.ensureVisible(ctx,
          alignment: 0.12, duration: const Duration(milliseconds: 300));
    } else {
      /// محاسبه حدودی
      final offset = (index * 120).toDouble();
      _scrollController.animateTo(
          offset.clamp(0, _scrollController.position.maxScrollExtent),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    final surah = widget.surah;
    return AnimatedBuilder(
      animation: Listenable.merge([
        if (widget.favoriteService != null) widget.favoriteService!,
        if (widget.bookmarkService != null) widget.bookmarkService!,
      ]),
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: const SizedBox.shrink(),
          flexibleSpace: Center(
            child: Row(
              textDirection: TextDirection.ltr,
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: widget.favoriteService == null
                      ? null
                      : () => widget.favoriteService!.toggle(surah.number),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  icon: Icon(
                    widget.favoriteService?.favoriteNumbers
                                .contains(surah.number) ==
                            true
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: AppColors.goldAccent,
                  ),
                  tooltip: 'افزودن به علاقه‌مندی‌ها',
                ),
                const SizedBox(width: 6),
                Text(
                  surah.name,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.goldAccent,
                  ),
                ),
                const SizedBox(width: 6),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'lib/assets/numberSvg.png',
                      width: 42,
                      height: 42,
                    ),
                    Text(
                      _toPersianNumber(surah.number),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: ScrollConfiguration(
          behavior: const _SurahScrollBehavior(),
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            itemCount: surah.ayahs.length,
            itemBuilder: (context, index) {
              final ayah = surah.ayahs[index];
              return Container(
                key: _ayahKeys[index],
                child: AyahTile(
                  ayah: ayah,
                  surahNumber: surah.number,
                  isBookmarked: widget.bookmarkService?.contains(
                        surah.number,
                        ayah.number,
                      ) ==
                      true,
                  onBookmarkToggle: widget.bookmarkService == null
                      ? null
                      : () => widget.bookmarkService!.toggle(
                            surah.number,
                            ayah.number,
                          ),
                  onTap: () {
                    /// تپ روی آیه
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('سوره ${surah.name} — آیه ${ayah.number}',
                            textDirection: TextDirection.rtl),
                        duration: const Duration(milliseconds: 800),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const HomeScreen(initialIndex: 0),
              ),
            );
          },
          backgroundColor: AppColors.goldDark,
          foregroundColor: AppColors.bgCream,
          child: const Icon(Icons.menu_book, size: 34),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: CustomBottomNav(
          selectedIndex: 0,
          onTap: (index) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => HomeScreen(initialIndex: index),
              ),
            );
          },
        ),
      ),
    );
  }

  String _toPersianNumber(int number) {
    const digits = '۰۱۲۳۴۵۶۷۸۹';
    return number
        .toString()
        .split('')
        .map((digit) => digits[int.parse(digit)])
        .join();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

class _SurahScrollBehavior extends MaterialScrollBehavior {
  const _SurahScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
      };
}
