/// Local datasource for loading and caching Bhagavad Gita data.
///
/// Reads the JSON asset once and caches it in memory for the
/// lifetime of the application. All subsequent reads are instant.
library;

import 'dart:convert';

import 'package:flutter/services.dart';

import '../../core/constants/app_constants.dart';
import '../models/chapter_model.dart';
import '../models/verse_model.dart';

class GitaLocalDatasource {
  GitaLocalDatasource._();

  static final GitaLocalDatasource _instance = GitaLocalDatasource._();

  /// Singleton instance for app-wide access.
  static GitaLocalDatasource get instance => _instance;

  /// Cached list of chapters. Null until [loadData] is called.
  List<ChapterModel>? _chapters;

  /// Whether the data has been loaded and cached.
  bool get isLoaded => _chapters != null;

  /// Returns the cached chapters. Throws if [loadData] hasn't been called.
  List<ChapterModel> get chapters {
    if (_chapters == null) {
      throw StateError(
        'Gita data not loaded. Call loadData() before accessing chapters.',
      );
    }
    return _chapters!;
  }

  /// Loads and parses the Gita JSON from the asset bundle.
  ///
  /// This should be called exactly once during app startup (splash screen).
  /// Subsequent calls return immediately if data is already cached.
  Future<void> loadData() async {
    if (_chapters != null) return; // Already loaded

    try {
      final jsonString = await rootBundle.loadString(AppConstants.gitaJsonPath);
      final jsonData = json.decode(jsonString) as Map<String, dynamic>;
      final chaptersList = (jsonData['chapters'] as List<dynamic>)
          .map((c) => ChapterModel.fromJson(c as Map<String, dynamic>))
          .toList(growable: false);

      _chapters = chaptersList;
    } catch (e) {
      throw Exception('Failed to load Gita data: $e');
    }
  }

  /// Returns a specific chapter by its 1-based number.
  ///
  /// Returns null if the chapter number is out of range.
  ChapterModel? getChapter(int chapterNumber) {
    try {
      return chapters.firstWhere((c) => c.chapter == chapterNumber);
    } catch (_) {
      return null;
    }
  }

  /// Returns a specific verse from a chapter.
  ///
  /// Returns null if the chapter or verse number is out of range.
  VerseModel? getVerse(int chapterNumber, int verseNumber) {
    final chapter = getChapter(chapterNumber);
    if (chapter == null) return null;
    try {
      return chapter.verses.firstWhere((v) => v.verse == verseNumber);
    } catch (_) {
      return null;
    }
  }

  /// Searches all verses matching [query] across all searchable fields.
  ///
  /// Returns a list of (chapter, verse) pairs that match.
  List<SearchResult> search(String query) {
    if (query.trim().isEmpty) return [];

    final lowerQuery = query.toLowerCase().trim();
    final results = <SearchResult>[];

    for (final chapter in chapters) {
      for (final verse in chapter.verses) {
        if (_matchesQuery(chapter, verse, lowerQuery)) {
          results.add(SearchResult(chapter: chapter, verse: verse));
        }
      }
    }

    return results;
  }

  /// Checks if a verse matches the search query.
  bool _matchesQuery(
    ChapterModel chapter,
    VerseModel verse,
    String lowerQuery,
  ) {
    // Search by chapter number
    if (chapter.chapter.toString() == lowerQuery) return true;

    // Search by verse number
    if (verse.verse.toString() == lowerQuery) return true;

    // Search by content fields
    if (verse.sanskritOdia.toLowerCase().contains(lowerQuery)) return true;
    if (verse.meaning.toLowerCase().contains(lowerQuery)) return true;
    if (verse.explanation.toLowerCase().contains(lowerQuery)) return true;

    // Search by chapter name
    if (chapter.chapterName.toLowerCase().contains(lowerQuery)) return true;

    return false;
  }
}

/// A search result containing a matched chapter and verse.
class SearchResult {
  final ChapterModel chapter;
  final VerseModel verse;

  const SearchResult({required this.chapter, required this.verse});
}
