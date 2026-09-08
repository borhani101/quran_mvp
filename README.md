# Quran MVP

## Overview

Persian RTL Flutter application for browsing Quran surahs, reading Arabic
verses with Persian translations, searching the local Quran dataset, and
managing favorites and verse bookmarks.

## Completed features

- Cream, dark-green, and gold visual theme with RTL layout.
- Centered home title `قرآن طبق تنزیل` with mirrored SVG ornaments.
- Right-aligned Persian search input.
- Compact rounded surah cards with Persian numbers and the supplied
  `numberSvg.png` frame.
- Favorite heart on surah cards and beside the surah title.
- Persistent favorites using `shared_preferences`.
- Surah detail pages with Persian verse numbers and persistent verse bookmarks.
- Bookmark page listing saved verses; selecting a saved verse opens its surah
  and scrolls to the bookmarked verse.
- Custom bottom navigation in `lib/widgets/custom_bottom_nav.dart`:
  - left: `علاقه‌مندی‌ها`,
  - center: always-raised Quran `menu_book` FAB,
  - right: `نشان‌شده‌ها`,
  - cream raised bubble only for the active side item.
- The same navigation is available inside surah detail pages and routes directly
  to the selected destination.

## Project structure

The application is organized into small Flutter screens, reusable widgets, and
services:

- `lib/main.dart` initializes the application and loads the local Quran data.
- `lib/screens/home_screen.dart` owns the tab state, app header, center Quran
  FAB, and shared bottom navigation.
- `lib/screens/surah_list_screen.dart` displays search results and surah cards.
- `lib/screens/surah_detail_screen.dart` renders ayahs, scrolls to a requested
  ayah, and exposes surah-level favorite/bookmark actions.
- `lib/screens/favorites_screen.dart` lists favorited surahs.
- `lib/screens/bookmarks_screen.dart` lists saved ayahs, opens their original
  surah, and removes bookmarks directly from the list.
- `lib/widgets/surah_list_item.dart` is the reusable surah card with the
  decorative number frame and favorite toggle.
- `lib/widgets/ayah_tile.dart` is the reusable ayah row with Persian numbering
  and bookmark toggle.
- `lib/widgets/custom_bottom_nav.dart` contains the fixed three-position
  navigation: favorites, center Quran FAB notch, and bookmarks.
- `lib/services/quran_service.dart` loads the bundled Quran JSON data.
- `lib/services/favorite_service.dart` persists favorited surah numbers.
- `lib/services/bookmark_service.dart` persists `surahNumber:ayahNumber`
  bookmark keys.
- `lib/theme/app_colors.dart` defines the cream, dark-green, gold, and text
  color tokens used throughout the UI.
- `lib/assets/` contains the title ornament, surah number frame, and Quran
  data assets registered in `pubspec.yaml`.

## State and navigation flow

`HomeScreen` keeps one selected index: `0` for Quran, `1` for favorites, and
`2` for bookmarks. The center book button always returns to the Quran list.
Favorites and bookmarks are `ChangeNotifier` services shared by the relevant
screens, so toggles update both cards and detail pages immediately.

Selecting a saved ayah opens `SurahDetailScreen` with `initialAyahIndex`; the
detail screen uses a `GlobalKey` per ayah and `Scrollable.ensureVisible` to
position the requested verse. Bookmark removal from the saved-ayah page calls
the same `BookmarkService.toggle` method used by `AyahTile`.

## RTL and visual conventions

All Quran and Persian labels use RTL text direction. Persian digits are
generated at the presentation layer. The detail header keeps the back button at
the edge and centers a compact group containing the favorite heart, surah name,
and decorative number badge. The bottom navigation keeps side icon positions
fixed while only the cream active bubble animates.

## Running

```powershell
flutter pub get
flutter run -d windows
```

Build a release Windows executable with:

```powershell
flutter build windows
```

## Validation

Targeted Flutter analysis and Windows release builds were run after the
navigation, favorites, bookmarks, and detail-page UI changes. Existing
deprecation notices in legacy theme code do not prevent compilation.

Recommended checks after changes:

```powershell
flutter analyze
flutter build windows
```