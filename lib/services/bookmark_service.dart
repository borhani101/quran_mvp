import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService extends ChangeNotifier {
  static const _storageKey = 'bookmarked_ayah_keys';
  final Set<String> _bookmarkedKeys = {};

  bool contains(int surahNumber, int ayahNumber) =>
      _bookmarkedKeys.contains('$surahNumber:$ayahNumber');

  List<BookmarkEntry> get bookmarks {
    return _bookmarkedKeys.map((key) {
      final parts = key.split(':');
      return BookmarkEntry(
        surahNumber: int.parse(parts[0]),
        ayahNumber: int.parse(parts[1]),
      );
    }).toList();
  }

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    _bookmarkedKeys
      ..clear()
      ..addAll(preferences.getStringList(_storageKey) ?? []);
    notifyListeners();
  }

  Future<void> toggle(int surahNumber, int ayahNumber) async {
    final key = '$surahNumber:$ayahNumber';
    if (!_bookmarkedKeys.add(key)) {
      _bookmarkedKeys.remove(key);
    }
    notifyListeners();

    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(_storageKey, _bookmarkedKeys.toList());
  }
}

class BookmarkEntry {
  final int surahNumber;
  final int ayahNumber;

  const BookmarkEntry({
    required this.surahNumber,
    required this.ayahNumber,
  });
}
