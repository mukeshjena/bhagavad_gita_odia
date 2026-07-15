/// Reusable chapter card widget for displaying a chapter in lists.
///
/// Shows the chapter number (in Odia numerals), name, and verse count
/// in a clean, tappable card format.
library;

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/string_utils.dart';
import '../../data/models/chapter_model.dart';

class ChapterCard extends StatelessWidget {
  /// The chapter data to display.
  final ChapterModel chapter;

  /// Callback when the card is tapped.
  final VoidCallback onTap;

  const ChapterCard({
    super.key,
    required this.chapter,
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
            children: [
              // Chapter number badge
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                ),
                alignment: Alignment.center,
                child: Text(
                  StringUtils.toOdiaNumeral(chapter.chapter),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Chapter info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(chapter.chapter)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      chapter.chapterName,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${StringUtils.toOdiaNumeral(chapter.verseCount)} ଶ୍ଲୋକ',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),

              // Arrow icon
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
