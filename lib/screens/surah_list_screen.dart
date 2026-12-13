import 'package:flutter/material.dart';
import '../models/surah.dart';
import '../services/quran_service.dart';
import '../widgets/surah_list_item.dart';
import '../theme/app_colors.dart';
import 'surah_detail_screen.dart';
import '../services/favorite_service.dart';
import '../services/bookmark_service.dart';

class SurahListScreen extends StatefulWidget {
  final FavoriteService favoriteService;
  final BookmarkService? bookmarkService;

  const SurahListScreen({
    super.key,
    required this.favoriteService,
    this.bookmarkService,
  });

  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  late Future<List<Surah>> _surahsFuture;
  final TextEditingController _searchController = TextEditingController();
  _SearchMode _searchMode = _SearchMode.surahs;
  List<Surah> _surahResults = [];
  List<SearchResult> _ayahResults = [];
  String _query = '';
  bool _searching = false;
  int _searchGeneration = 0;

  @override
  void initState() {
    super.initState();
    _surahsFuture = QuranService().getSurahs();
  }

  Future<void> _search(String query) async {
    final generation = ++_searchGeneration;
    setState(() {
      _query = query;
      _searching = query.trim().isNotEmpty;
    });
    if (query.trim().isEmpty) {
      setState(() {
        _surahResults = [];
        _ayahResults = [];
      });
      return;
    }

    try {
      final service = QuranService();
      final surahs = _searchMode == _SearchMode.surahs
          ? await service.searchSurahs(query)
          : <Surah>[];
      final ayahs = _searchMode == _SearchMode.ayahsAndMeanings
          ? await service.search(query)
          : <SearchResult>[];
      if (!mounted || generation != _searchGeneration) return;
      setState(() {
        _surahResults = surahs;
        _ayahResults = ayahs;
      });
    } catch (error) {
      if (!mounted || generation != _searchGeneration) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('خطا در جستجو: $error', textDirection: TextDirection.rtl),
        ),
      );
    } finally {
      if (mounted && generation == _searchGeneration) {
        setState(() => _searching = false);
      }
    }
  }

  void _changeSearchMode(_SearchMode mode) {
    setState(() {
      _searchMode = mode;
      _query = '';
      _searchController.clear();
      _surahResults = [];
      _ayahResults = [];
      _searching = false;
      _searchGeneration++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.favoriteService,
      builder: (context, _) => _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    return FutureBuilder<List<Surah>>(
      future: _surahsFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'خطا در بارگذاری داده‌ها: ${snapshot.error}',
              textDirection: TextDirection.rtl,
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final surahs = snapshot.data!;

        if (surahs.isEmpty) {
          return const Center(
            child: Text(
              'هیچ سوره‌ای پیدا نشد.',
              textDirection: TextDirection.rtl,
            ),
          );
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
              child: SegmentedButton<_SearchMode>(
                segments: const [
                  ButtonSegment(
                    value: _SearchMode.ayahsAndMeanings,
                    label: Text('آیه‌ها و معانی'),
                    icon: Icon(Icons.manage_search),
                  ),
                  ButtonSegment(
                    value: _SearchMode.surahs,
                    label: Text('سوره‌ها'),
                    icon: Icon(Icons.menu_book),
                  ),
                ],
                selected: {_searchMode},
                onSelectionChanged: (selection) =>
                    _changeSearchMode(selection.first),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 12),
              child: TextField(
                key: const ValueKey('quran-search-field'),
                controller: _searchController,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                onChanged: _search,
                decoration: InputDecoration(
                  hintText: _searchMode == _SearchMode.surahs
                      ? 'نام سوره را جستجو کنید...'
                      : 'متن آیه یا معنی آن را جستجو کنید...',
                  hintTextDirection: TextDirection.rtl,
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.borderLight),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppColors.primaryDark,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4, bottom: 12),
              child: Column(
                children: [
                  Text(
                    _searchMode == _SearchMode.surahs
                        ? 'سوره‌ها'
                        : 'نتایج جستجو',
                    textDirection: TextDirection.rtl,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 156,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),

            /// لیست سوره‌ها
            Expanded(
              child: _buildResults(surahs),
            ),
          ],
        );
      },
    );
  }

  Widget _buildResults(List<Surah> allSurahs) {
    if (_searching) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_query.isEmpty && _searchMode == _SearchMode.ayahsAndMeanings) {
      return const Center(
        child: Text(
          'برای جستجوی آیه یا معنی، متن را وارد کنید',
          textDirection: TextDirection.rtl,
        ),
      );
    }
    if (_searchMode == _SearchMode.ayahsAndMeanings && _query.isNotEmpty) {
      if (_ayahResults.isEmpty) return _noResults();
      return ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        itemCount: _ayahResults.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (context, index) {
          final result = _ayahResults[index];
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            onTap: () => _openSurah(
              result.surah,
              initialAyahIndex: result.ayahIndex,
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${result.surah.name} — آیه ${result.ayah.number}',
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 6),
                Text(
                  result.ayah.textAr,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 6),
                Text(
                  result.ayah.textFa,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          );
        },
      );
    }

    final results = _query.isEmpty ? allSurahs : _surahResults;
    if (results.isEmpty) return _noResults();
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      itemCount: results.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final surah = results[index];
        return SurahListItem(
          surah: surah,
          index: surah.number,
          isFavorite:
              widget.favoriteService.favoriteNumbers.contains(surah.number),
          onFavoriteToggle: () => widget.favoriteService.toggle(surah.number),
          onTap: () => _openSurah(surah),
        );
      },
    );
  }

  Widget _noResults() => Center(
        child: Text(
          'نتیجه‌ای یافت نشد',
          textDirection: TextDirection.rtl,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );

  void _openSurah(Surah surah, {int? initialAyahIndex}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SurahDetailScreen(
          surah: surah,
          favoriteService: widget.favoriteService,
          bookmarkService: widget.bookmarkService,
          initialAyahIndex: initialAyahIndex,
        ),
      ),
    );
  }
}

enum _SearchMode { surahs, ayahsAndMeanings }
