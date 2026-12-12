import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'surah_list_screen.dart';
import 'favorites_screen.dart';
import 'bookmarks_screen.dart';
import '../services/favorite_service.dart';
import '../services/bookmark_service.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_bottom_nav.dart';

/// صفحه اصلی با نوار پایین (tab-like) دو تب: سوره‌ها و جستجو
class HomeScreen extends StatefulWidget {
  final int initialIndex;

  const HomeScreen({super.key, this.initialIndex = 0});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final FavoriteService _favoriteService = FavoriteService();
  final BookmarkService _bookmarkService = BookmarkService();

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _favoriteService.load();
    _bookmarkService.load();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> get _pages => [
        SurahListScreen(
          favoriteService: _favoriteService,
          bookmarkService: _bookmarkService,
        ),
        FavoritesScreen(
          favoriteService: _favoriteService,
          bookmarkService: _bookmarkService,
        ),
        BookmarksScreen(bookmarkService: _bookmarkService),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          width: double.infinity,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              textDirection: TextDirection.ltr,
              children: [
                SizedBox(
                  width: 24,
                  child: _titleOrnament(isLeft: true),
                ),
                const SizedBox(width: 12),
                const Text(
                  'قرآن طبق تنزیل',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 24,
                  child: _titleOrnament(isLeft: false),
                ),
              ],
            ),
          ),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: _pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onItemTapped(0),
        backgroundColor: AppColors.goldDark,
        foregroundColor: AppColors.bgCream,
        elevation: 6,
        child: const Icon(Icons.menu_book, size: 34),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _titleOrnament({required bool isLeft}) {
    final ornament = SvgPicture.asset(
      'lib/assets/title_ornament.svg',
      width: 24,
      height: 28,
      colorFilter: const ColorFilter.mode(
        AppColors.goldAccent,
        BlendMode.srcIn,
      ),
    );

    if (isLeft) {
      return Transform.rotate(
        angle: math.pi,
        child: ornament,
      );
    }

    return Transform.rotate(
      angle: math.pi,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.diagonal3Values(-1, 1, 1),
        child: ornament,
      ),
    );
  }
}
