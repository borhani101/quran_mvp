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