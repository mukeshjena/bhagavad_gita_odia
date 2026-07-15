/// String utility functions for Odia text handling.
///
/// Provides helpers for converting Arabic numerals to Odia numerals
/// and text manipulation for the Odia reading experience.
library;

class StringUtils {
  StringUtils._();

  /// Odia numeral characters corresponding to 0-9.
  static const List<String> _odiaDigits = [
    '୦', '୧', '୨', '୩', '୪', '୫', '୬', '୭', '୮', '୯',
  ];

  /// Converts an integer to its Odia numeral representation.
  ///
  /// Example: `toOdiaNumeral(47)` returns `'୪୭'`
  static String toOdiaNumeral(int number) {
    return number.toString().split('').map((digit) {
      final index = int.tryParse(digit);
      return index != null ? _odiaDigits[index] : digit;
    }).join();
  }

  /// Truncates text to [maxLength] characters and appends '...' if truncated.
  static String truncate(String text, {int maxLength = 60}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Extracts the first line of multi-line text.
  static String firstLine(String text) {
    final newlineIndex = text.indexOf('\n');
    if (newlineIndex == -1) return text;
    return text.substring(0, newlineIndex).trim();
  }
}
