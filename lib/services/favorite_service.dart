import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService extends ChangeNotifier {
  static const _storageKey = 'favorite_surah_numbers';
  final Set<int> _favoriteNumbers = {};
  Future<void>? _loadFuture;

  Set<int> get favoriteNumbers => Set.unmodifiable(_favoriteNumbers);

  Future<void> load() async {
    _loadFuture ??= _loadStoredFavorites();
    await _loadFuture;
  }

  Future<void> _loadStoredFavorites() async {
    final preferences = await SharedPreferences.getInstance();
    _favoriteNumbers
      ..clear()
      ..addAll(preferences.getStringList(_storageKey)?.map(int.parse) ?? []);
    notifyListeners();
  }

  Future<void> toggle(int surahNumber) async {
    await load();
    if (_favoriteNumbers.contains(surahNumber)) {
      _favoriteNumbers.remove(surahNumber);
    } else {
      _favoriteNumbers.add(surahNumber);
    }
    notifyListeners();

    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(
      _storageKey,
      _favoriteNumbers.map((number) => number.toString()).toList(),
    );
  }
}
