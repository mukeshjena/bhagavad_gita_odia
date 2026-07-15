/// Bookmarks state management provider backed by Hive.
///
/// Stores bookmarks as "chapterId:verseId" strings in a Hive box.
/// Provides add, remove, toggle, and check operations.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/constants/app_constants.dart';

/// Provides the set of bookmarked verse keys and bookmark operations.
final bookmarksProvider =
    StateNotifierProvider<BookmarksNotifier, Set<String>>((ref) {
  return BookmarksNotifier();
});

/// Notifier that manages bookmark state and Hive persistence.
class BookmarksNotifier extends StateNotifier<Set<String>> {
  BookmarksNotifier() : super({}) {
    _loadBookmarks();
  }

  /// Loads all bookmarks from the Hive box.
  void _loadBookmarks() {
    final box = Hive.box<String>(AppConstants.bookmarksBox);
    state = box.values.toSet();
  }

  /// Adds a bookmark. Key format: "chapterId:verseId".
  Future<void> addBookmark(String key) async {
    final box = Hive.box<String>(AppConstants.bookmarksBox);
    await box.put(key, key);
    state = {...state, key};
  }

  /// Removes a bookmark by key.
  Future<void> removeBookmark(String key) async {
    final box = Hive.box<String>(AppConstants.bookmarksBox);
    await box.delete(key);
    state = state.where((k) => k != key).toSet();
  }

  /// Toggles a bookmark on or off.
  Future<void> toggleBookmark(String key) async {
    if (state.contains(key)) {
      await removeBookmark(key);
    } else {
      await addBookmark(key);
    }
  }

  /// Whether a verse is bookmarked.
  bool isBookmarked(String key) => state.contains(key);
}
