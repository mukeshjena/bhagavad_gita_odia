/// Data model representing a single verse (shloka) of the Bhagavad Gita.
///
/// Each verse contains the Sanskrit text in Odia script,
/// its Odia meaning, and a detailed Odia explanation.
library;

class VerseModel {
  /// The verse number within its chapter.
  final int verse;

  /// Sanskrit text written in Odia script.
  final String sanskritOdia;

  /// Odia meaning/translation of the verse.
  final String meaning;

  /// Detailed Odia explanation/commentary.
  final String explanation;

  const VerseModel({
    required this.verse,
    required this.sanskritOdia,
    required this.meaning,
    required this.explanation,
  });

  /// Creates a [VerseModel] from a JSON map.
  factory VerseModel.fromJson(Map<String, dynamic> json) {
    return VerseModel(
      verse: json['verse'] as int,
      sanskritOdia: json['sanskrit_odia'] as String,
      meaning: json['meaning'] as String,
      explanation: json['explanation'] as String,
    );
  }

  /// Converts this model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'verse': verse,
      'sanskrit_odia': sanskritOdia,
      'meaning': meaning,
      'explanation': explanation,
    };
  }
}
