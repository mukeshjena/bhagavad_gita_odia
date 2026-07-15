/// Reusable verse card widget for displaying a verse preview in lists.
///
/// Shows the verse number (in Odia numerals) and the first line of
/// the Sanskrit text as a compact, tappable list item.
library;

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/string_utils.dart';
import '../../data/models/verse_model.dart';

class VerseCard extends StatelessWidget {
  /// The verse data to display.
  final VerseModel verse;

  /// The chapter number this verse belongs to.
  final int chapterNumber;

  /// Callback when the card is tapped.
  final VoidCallback onTap;

  const VerseCard({
    super.key,
    required this.verse,
    required this.chapterNumber,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.cardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Verse number
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  StringUtils.toOdiaNumeral(verse.verse),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Verse preview
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ଶ୍ଲୋକ ${StringUtils.toOdiaNumeral(verse.verse)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      StringUtils.firstLine(verse.sanskritOdia),
                      style: theme.textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Arrow
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
