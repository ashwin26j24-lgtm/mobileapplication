import 'package:shared_preferences/shared_preferences.dart';

/// Offline service storing bookmarked Askora learning category IDs.
class BookmarkService {
  const BookmarkService();

  static const String _bookmarksKey = 'askora_bookmarked_categories_v1';

  Future<Set<String>> loadBookmarkedIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return (prefs.getStringList(_bookmarksKey) ?? const []).toSet();
    } catch (_) {
      return <String>{};
    }
  }

  Future<void> saveBookmarkedIds(Set<String> ids) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_bookmarksKey, ids.toList());
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }
}
