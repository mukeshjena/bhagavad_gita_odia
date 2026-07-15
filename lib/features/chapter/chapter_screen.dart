/// Chapter detail screen showing chapter info and a list of all verses.
///
/// Displays the chapter number, name, and summary at the top,
/// followed by a scrollable list of verse previews.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/string_utils.dart';
import '../../data/datasource/gita_local_datasource.dart';
import '../../data/models/chapter_model.dart';
import '../../shared/widgets/verse_card.dart';

class ChapterScreen extends ConsumerWidget {
  /// The chapter number to display (1-18).
  final int chapterId;

  const ChapterScreen({super.key, required this.chapterId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapter = GitaLocalDatasource.instance.getChapter(chapterId);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;
    final horizontalPadding =
        isTablet ? size.width * 0.1 : AppConstants.screenPadding;

    if (chapter == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('ଅଧ୍ୟାୟ ମିଳିଲା ନାହିଁ')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(chapter.chapter)}',
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Chapter header with summary
          SliverToBoxAdapter(
            child: _buildChapterHeader(theme, chapter, horizontalPadding),
          ),

          // Verse list
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 8,
            ),
            sliver: SliverList.builder(
              itemCount: chapter.verses.length,
              itemBuilder: (context, index) {
                final verse = chapter.verses[index];
                return VerseCard(
                  verse: verse,
                  chapterNumber: chapter.chapter,
                  onTap: () => context.push(
                    AppRoutes.versePath(chapter.chapter, verse.verse),
                  ),
                );
              },
            ),
          ),

          // Bottom spacing
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildChapterHeader(
    ThemeData theme,
    ChapterModel chapter,
    double horizontalPadding,
  ) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        16,
        horizontalPadding,
        8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chapter name
          Text(
            chapter.chapterName,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${StringUtils.toOdiaNumeral(chapter.verseCount)} ଶ୍ଲୋକ',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 16),

          // Chapter summary
          Text(
            chapter.summary,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),

          Divider(color: theme.dividerTheme.color),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
