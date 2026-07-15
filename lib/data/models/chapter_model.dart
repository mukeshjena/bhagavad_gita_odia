/// Data model representing a chapter (adhyaya) of the Bhagavad Gita.
///
/// Each chapter has a number, name in Odia, a summary,
/// and a list of [VerseModel] verses.
library;

import 'verse_model.dart';

class ChapterModel {
  /// The chapter number (1-18).
  final int chapter;

  /// The chapter name in Odia.
  final String chapterName;

  /// A brief summary of the chapter in Odia.
  final String summary;

  /// All verses in this chapter.
  final List<VerseModel> verses;

  const ChapterModel({
    required this.chapter,
    required this.chapterName,
    required this.summary,
    required this.verses,
  });

  /// Creates a [ChapterModel] from a JSON map.
  factory ChapterModel.fromJson(Map<String, dynamic> json) {
    final versesList = (json['verses'] as List<dynamic>)
        .map((v) => VerseModel.fromJson(v as Map<String, dynamic>))
        .toList(growable: false);

    return ChapterModel(
      chapter: json['chapter'] as int,
      chapterName: json['chapter_name'] as String,
      summary: json['summary'] as String,
      verses: versesList,
    );
  }

  /// The total number of verses in this chapter.
  int get verseCount => verses.length;
}
